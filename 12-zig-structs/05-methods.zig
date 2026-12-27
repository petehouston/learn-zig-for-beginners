const std = @import("std");
const print = std.debug.print;

const Account = struct {
    owner: []const u8,
    balance: u32 = 0,

    const fee: u32 = 2;

    fn open(owner: []const u8) Account {
        return .{ .owner = owner };
    }

    fn deposit(self: *Account, amount: u32) void {
        self.balance += amount;
    }

    fn withdraw(self: *Account, amount: u32) !void {
        if (amount + fee > self.balance) return error.NotEnough;
        self.balance -= amount + fee;
    }

    fn show(self: Account) void {
        print("{s} has {d}\n", .{ self.owner, self.balance });
    }
};

pub fn main() !void {
    var account = Account.open("Mia");
    account.deposit(100);
    try account.withdraw(30);
    account.show();

    account.withdraw(500) catch |err| print("{t}\n", .{err});
    Account.show(account);
}
