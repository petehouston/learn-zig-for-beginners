const std = @import("std");

const targets = [_]std.Target.Query{
    .{ .cpu_arch = .x86_64, .os_tag = .linux, .abi = .musl },
    .{ .cpu_arch = .aarch64, .os_tag = .linux, .abi = .musl },
    .{ .cpu_arch = .aarch64, .os_tag = .macos },
    .{ .cpu_arch = .x86_64, .os_tag = .windows },
};

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});

    for (targets) |query| {
        const exe = b.addExecutable(.{
            .name = "where",
            .root_module = b.createModule(.{
                .root_source_file = b.path("main.zig"),
                .target = b.resolveTargetQuery(query),
                .optimize = optimize,
            }),
        });
        const folder = query.zigTriple(b.graph.arena) catch @panic("out of memory");
        const install = b.addInstallArtifact(exe, .{
            .dest_dir = .{ .override = .{ .custom = folder } },
        });
        b.getInstallStep().dependOn(&install.step);
    }
}
