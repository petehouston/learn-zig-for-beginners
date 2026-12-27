const std = @import("std");
const print = std.debug.print;

const Storage = struct {
    ptr: *anyopaque,
    vtable: *const VTable,

    const VTable = struct {
        put: *const fn (*anyopaque, key: u8, value: u32) void,
        get: *const fn (*anyopaque, key: u8) ?u32,
    };

    fn put(self: Storage, key: u8, value: u32) void {
        self.vtable.put(self.ptr, key, value);
    }

    fn get(self: Storage, key: u8) ?u32 {
        return self.vtable.get(self.ptr, key);
    }
};

const MemoryStorage = struct {
    values: [256]?u32 = @splat(null),

    fn storage(self: *MemoryStorage) Storage {
        return .{ .ptr = self, .vtable = &.{ .put = put, .get = get } };
    }

    fn put(ptr: *anyopaque, key: u8, value: u32) void {
        const self: *MemoryStorage = @ptrCast(@alignCast(ptr));
        self.values[key] = value;
    }

    fn get(ptr: *anyopaque, key: u8) ?u32 {
        const self: *MemoryStorage = @ptrCast(@alignCast(ptr));
        return self.values[key];
    }
};

const NullStorage = struct {
    fn storage() Storage {
        return .{ .ptr = undefined, .vtable = &.{ .put = put, .get = get } };
    }

    fn put(_: *anyopaque, _: u8, _: u32) void {}

    fn get(_: *anyopaque, _: u8) ?u32 {
        return null;
    }
};

fn visit(storage: Storage, page: u8) void {
    const visits = (storage.get(page) orelse 0) + 1;
    storage.put(page, visits);
    print("page {c}: {d}\n", .{ page, visits });
}

pub fn main() void {
    var memory: MemoryStorage = .{};
    for ("aba") |page| visit(memory.storage(), page);
    for ("aa") |page| visit(NullStorage.storage(), page);
}
