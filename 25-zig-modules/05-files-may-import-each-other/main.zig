const std = @import("std");
const Teacher = @import("teacher.zig").Teacher;
const Student = @import("student.zig").Student;

pub fn main() void {
    var teacher: Teacher = .{ .name = "Ms. Lind" };
    const student: Student = .{ .name = "Ben", .teacher = &teacher };
    teacher.best = &student;
    std.debug.print("{s} {s}\n", .{ student.teacher.name, teacher.best.?.name });
}
