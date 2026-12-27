const std=@import("std");
pub fn main() void{
const prices=[_]u32{120,80,  45};
    var total:u32=0;
      for(prices)|p|{total+=p;}
    if(total>200){std.debug.print("{d}\n",.{total});}
}
