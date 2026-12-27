const std = @import("std");
const text = @import("text.zig");
const Io = std.Io;
const Request = std.http.Server.Request;

const Entry = struct { name: []const u8, text: []const u8 };

const html: std.http.Header = .{ .name = "content-type", .value = "text/html; charset=utf-8" };
const json: std.http.Header = .{ .name = "content-type", .value = "application/json" };

const App = struct {
    io: Io,
    gpa: std.mem.Allocator,
    files: Io.Dir,
    mutex: Io.Mutex = .init,
    entries: std.ArrayList(Entry) = .empty,

    fn handle(app: *App, request: *Request) !void {
        const path, _ = std.mem.cutScalar(u8, request.head.target, '?') orelse
            .{ request.head.target, "" };
        const method = request.head.method;

        if (method == .GET and std.mem.eql(u8, path, "/")) {
            try app.showPage(request);
        } else if (method == .POST and std.mem.eql(u8, path, "/")) {
            try app.addEntry(request);
        } else if (method == .GET and std.mem.eql(u8, path, "/api/entries")) {
            try app.sendJson(request);
        } else if (method == .GET and std.mem.startsWith(u8, path, "/static/")) {
            try app.sendFile(request, path["/static/".len..]);
        } else {
            try request.respond("Not found\n", .{ .status = .not_found });
        }
    }

    fn showPage(app: *App, request: *Request) !void {
        var page: Io.Writer.Allocating = .init(app.gpa);
        defer page.deinit();
        const out = &page.writer;

        try out.writeAll(
            \\<!doctype html>
            \\<title>Guest book</title>
            \\<link rel="stylesheet" href="/static/style.css">
            \\<h1>Guest book</h1>
            \\<form method="post">
            \\  <input name="name" placeholder="Your name" required>
            \\  <input name="text" placeholder="Your message" required>
            \\  <button>Send</button>
            \\</form>
            \\
        );
        {
            try app.mutex.lock(app.io);
            defer app.mutex.unlock(app.io);
            for (app.entries.items) |entry| {
                try out.writeAll("<p><b>");
                try text.writeEscaped(out, entry.name);
                try out.writeAll("</b> ");
                try text.writeEscaped(out, entry.text);
                try out.writeAll("</p>\n");
            }
        }
        try request.respond(page.written(), .{ .extra_headers = &.{html} });
    }

    fn addEntry(app: *App, request: *Request) !void {
        var buffer: [1024]u8 = undefined;
        const body = request.readerExpectNone(&buffer).allocRemaining(app.gpa, .limited(4096)) catch {
            return request.respond("Too long\n", .{ .status = .payload_too_large, .keep_alive = false });
        };
        defer app.gpa.free(body);

        const name = text.formField(body, "name") orelse "";
        const message = text.formField(body, "text") orelse "";
        if (name.len == 0 or message.len == 0) {
            return request.respond("Name and text, please\n", .{ .status = .bad_request });
        }

        {
            const entry: Entry = .{
                .name = try app.gpa.dupe(u8, name),
                .text = try app.gpa.dupe(u8, message),
            };
            try app.mutex.lock(app.io);
            defer app.mutex.unlock(app.io);
            try app.entries.append(app.gpa, entry);
        }
        try request.respond("", .{
            .status = .see_other,
            .extra_headers = &.{.{ .name = "location", .value = "/" }},
        });
    }

    fn sendJson(app: *App, request: *Request) !void {
        const body = blk: {
            try app.mutex.lock(app.io);
            defer app.mutex.unlock(app.io);
            break :blk try std.json.Stringify.valueAlloc(app.gpa, app.entries.items, .{});
        };
        defer app.gpa.free(body);
        try request.respond(body, .{ .extra_headers = &.{json} });
    }

    fn sendFile(app: *App, request: *Request, name: []const u8) !void {
        if (!text.isSafeName(name)) return request.respond("No\n", .{ .status = .bad_request });

        const content = app.files.readFileAlloc(app.io, name, app.gpa, .limited(8 * 1024 * 1024)) catch {
            return request.respond("Not found\n", .{ .status = .not_found });
        };
        defer app.gpa.free(content);
        try request.respond(content, .{
            .extra_headers = &.{.{ .name = "content-type", .value = contentType(name) }},
        });
    }
};

fn contentType(name: []const u8) []const u8 {
    const types = std.StaticStringMap([]const u8).initComptime(.{
        .{ ".html", "text/html; charset=utf-8" },
        .{ ".css", "text/css" },
        .{ ".js", "text/javascript" },
        .{ ".png", "image/png" },
        .{ ".wasm", "application/wasm" },
    });
    return types.get(std.fs.path.extension(name)) orelse "application/octet-stream";
}

fn serve(app: *App, stream: Io.net.Stream) void {
    const io = app.io;
    defer stream.close(io);

    var in_buffer: [8 * 1024]u8 = undefined;
    var out_buffer: [8 * 1024]u8 = undefined;
    var reader = stream.reader(io, &in_buffer);
    var writer = stream.writer(io, &out_buffer);
    var http: std.http.Server = .init(&reader.interface, &writer.interface);

    while (http.reader.state == .ready) {
        var request = http.receiveHead() catch return;
        std.log.info("{t} {s}", .{ request.head.method, request.head.target });
        app.handle(&request) catch |err| {
            std.log.err("{s}: {t}", .{ request.head.target, err });
            return;
        };
    }
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var files = try Io.Dir.cwd().openDir(io, "static", .{});
    defer files.close(io);
    var app: App = .{ .io = io, .gpa = init.gpa, .files = files };

    const address: Io.net.IpAddress = .{ .ip4 = .loopback(8080) };
    var server = try address.listen(io, .{ .reuse_address = true });
    defer server.deinit(io);
    std.log.info("open http://127.0.0.1:8080", .{});

    var group: Io.Group = .init;
    defer group.cancel(io);
    while (true) {
        const stream = try server.accept(io);
        group.concurrent(io, serve, .{ &app, stream }) catch {
            stream.close(io);
        };
    }
}
