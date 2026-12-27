const Teacher = @import("teacher.zig").Teacher;

pub const Student = struct {
    name: []const u8,
    teacher: *const Teacher,
};
