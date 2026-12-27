const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const greeting = b.option([]const u8, "greeting", "The word to greet with") orelse "hello";
    const loud = b.option(bool, "loud", "Print in capital letters") orelse false;

    const config = b.addOptions();
    config.addOption([]const u8, "greeting", greeting);
    config.addOption(bool, "loud", loud);

    const exe = b.addExecutable(.{
        .name = "hello",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    exe.root_module.addOptions("config", config);
    b.installArtifact(exe);

    b.step("run", "Run the program").dependOn(&b.addRunArtifact(exe).step);
}
