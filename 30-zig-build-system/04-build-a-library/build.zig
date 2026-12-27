const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const temperature = b.addModule("temperature", .{
        .root_source_file = b.path("src/temperature.zig"),
        .target = target,
        .optimize = optimize,
    });

    const lib = b.addLibrary(.{
        .name = "temperature",
        .linkage = .static,
        .root_module = temperature,
    });
    b.installArtifact(lib);

    const exe = b.addExecutable(.{
        .name = "convert",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{ .name = "temperature", .module = temperature }},
        }),
    });
    b.installArtifact(exe);

    const tests = b.addTest(.{ .root_module = temperature });
    b.step("test", "Run the tests").dependOn(&b.addRunArtifact(tests).step);
    b.step("run", "Run the program").dependOn(&b.addRunArtifact(exe).step);
}
