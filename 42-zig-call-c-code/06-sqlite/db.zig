const std = @import("std");
const c = @import("sqlite.zig");

fn check(db: ?*c.sqlite3, code: c_int) !void {
    if (code == c.SQLITE_OK or code == c.SQLITE_DONE or code == c.SQLITE_ROW) return;
    std.debug.print("sqlite: {s}\n", .{c.sqlite3_errmsg(db)});
    return error.Database;
}

pub fn main() !void {
    var db: ?*c.sqlite3 = null;
    try check(db, c.sqlite3_open(":memory:", &db));
    defer _ = c.sqlite3_close(db);

    try check(db, c.sqlite3_exec(db,
        \\CREATE TABLE books (title TEXT, year INTEGER);
        \\INSERT INTO books VALUES ('Emma', 1815), ('Dracula', 1897), ('Ulysses', 1922);
    , null, null, null));

    var query: ?*c.sqlite3_stmt = null;
    try check(db, c.sqlite3_prepare_v2(db, "SELECT title, year FROM books WHERE year > ?", -1, &query, null));
    defer _ = c.sqlite3_finalize(query);
    try check(db, c.sqlite3_bind_int(query, 1, 1850));

    while (c.sqlite3_step(query) == c.SQLITE_ROW) {
        const title = std.mem.span(c.sqlite3_column_text(query, 0));
        std.debug.print("{s} ({d})\n", .{ title, c.sqlite3_column_int(query, 1) });
    }

    check(db, c.sqlite3_exec(db, "SELECT nothing", null, null, null)) catch {};
}
