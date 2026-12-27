const Student = @import("student.zig").Student;

pub const Teacher = struct {
    name: []const u8,
    best: ?*const Student = null,
};
