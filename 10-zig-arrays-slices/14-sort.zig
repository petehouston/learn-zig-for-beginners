const std = @import("std");
const print = std.debug.print;

const City = struct { name: []const u8, people: u32 };

fn byName(_: void, a: City, b: City) bool {
    return std.mem.lessThan(u8, a.name, b.name);
}

fn byPeople(_: void, a: City, b: City) bool {
    return a.people > b.people;
}

pub fn main() void {
    var numbers = [_]u32{ 30, 4, 21, 9 };
    std.mem.sort(u32, &numbers, {}, std.sort.asc(u32));
    print("{any}\n", .{numbers});

    var cities = [_]City{
        .{ .name = "Porto", .people = 250_000 },
        .{ .name = "Bergen", .people = 290_000 },
        .{ .name = "Kyoto", .people = 1_440_000 },
    };
    std.mem.sort(City, &cities, {}, byName);
    for (cities) |city| print("{s} ", .{city.name});
    print("\n", .{});

    std.mem.sort(City, &cities, {}, byPeople);
    for (cities) |city| print("{s} ", .{city.name});
    print("\n", .{});
}
