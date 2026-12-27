# How to Fix Common Zig Errors

The code for the post [How to Fix Common Zig Errors](https://blog.petehouston.com/posts/common-zig-errors). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

The compiler errors and crashes that beginners meet most often in Zig, with the code that causes each one, what it means and how to repair it.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/44-common-zig-errors
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Unused variables

File: [`unused.zig`](unused.zig)

```bash
zig run unused.zig
```

This one doesn't compile, on purpose. The error is:

```text
unused.zig:5:11: error: unused local constant
    const height = 25;
          ^~~~~~
```

### A var that never changes

File: [`never.zig`](never.zig)

```bash
zig run never.zig
```

This one doesn't compile, on purpose. The error is:

```text
never.zig:4:9: error: local variable is never mutated
    var name = "Mia";
        ^~~~
never.zig:4:9: note: consider using 'const'
```

### Expected type, found another one

File: [`types.zig`](types.zig)

```bash
zig run types.zig
```

This one doesn't compile, on purpose. The error is:

```text
types.zig:10:37: error: expected type 'u8', found 'u32'
    std.debug.print("{d}\n", .{half(total)});
                                    ^~~~~
types.zig:10:37: note: unsigned 8-bit int cannot represent all possible unsigned 32-bit values
types.zig:3:16: note: parameter type declared here
fn half(value: u8) u8 {
               ^~
referenced by:
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
    callMainWithArgs [inlined]: /usr/local/zig/lib/std/start.zig:729:20
    posixCallMainAndExit: /usr/local/zig/lib/std/start.zig:681:38
    2 reference(s) hidden; use '-freference-trace=5' to see all references
```

### An ignored error

File: [`ignored.zig`](ignored.zig)

```bash
zig run ignored.zig
```

This one doesn't compile, on purpose. The error is:

```text
ignored.zig:4:32: error: error union of type 'error{AccessDenied,BadPathName,Canceled,FileBusy,FileNotFound,FileSystem,IsDir,NameTooLong,NetworkNotFound,NotDir,PermissionDenied,ReadOnlyFileSystem,SymLinkLoop,SystemResources,Unexpected}!void' is ignored
    std.Io.Dir.cwd().deleteFile(init.io, "old.txt");
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
ignored.zig:4:32: note: consider using 'try', 'catch', or 'if'
```

### A field or function that doesn't exist

File: [`member.zig`](member.zig)

```bash
zig run member.zig
```

This one doesn't compile, on purpose. The error is:

```text
member.zig:13:11: error: no field or member function named 'great' in 'member.Player'
    player.great();
    ~~~~~~^~~~~~
member.zig:3:16: note: struct declared here
const Player = struct {
               ^~~~~~
```

### Private functions, example 1

File: [`tools.zig`](tools.zig)

The next example imports this file.

### Private functions, example 2

File: [`private.zig`](private.zig)

```bash
zig run private.zig
```

This one doesn't compile, on purpose. The error is:

```text
private.zig:4:14: error: 'double' is not marked 'pub'
    _ = tools.double(4);
        ~~~~~^~~~~~~
tools.zig:1:1: note: declared here
fn double(value: i32) i32 {
^~~~~~~~~~~~~~~~~~~~~~~~~
```

### A switch with a gap

File: [`gap.zig`](gap.zig)

```bash
zig run gap.zig
```

This one doesn't compile, on purpose. The error is:

```text
gap.zig:4:12: error: switch must handle all possibilities
    return switch (light) {
           ^~~~~~
gap.zig:1:27: note: unhandled enumeration value: 'yellow'
const Light = enum { red, yellow, green };
                          ^~~~~~
gap.zig:1:15: note: enum 'gap.Light' declared here
const Light = enum { red, yellow, green };
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~
```

### Printing with the wrong placeholder

File: [`format.zig`](format.zig)

```bash
zig run format.zig
```

This one doesn't compile, on purpose. The error is:

```text
/usr/local/zig/lib/std/Io/Writer.zig:1503:21: error: cannot format slice without a specifier (i.e. {s}, {x}, {b64}, or {any})
                    @compileError("cannot format slice without a specifier (i.e. {s}, {x}, {b64}, or {any})");
                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

### Values that must be known early

File: [`early.zig`](early.zig)

```bash
zig run early.zig
```

This one doesn't compile, on purpose. The error is:

```text
early.zig:5:22: error: unable to evaluate comptime expression
    var scores: [args.len]u32 = undefined;
                 ~~~~^~~~
early.zig:5:22: note: types must be comptime-known
```

### A missing semicolon

File: [`semicolon.zig`](semicolon.zig)

```bash
zig run semicolon.zig
```

This one doesn't compile, on purpose. The error is:

```text
semicolon.zig:2:16: error: expected ';' after statement
    const a = 1
               ^
```

### Crashes while running

File: [`index.zig`](index.zig)

```bash
zig run index.zig
```

This one crashes on purpose:

```text
Mon
Tue
Wed
thread 10794 panic: index out of bounds: index 3, len 3
/home/petehouston/learn-zig-for-beginners/44-common-zig-errors/index.zig:7:40: 0x11e9606 in main (index.zig)
        std.debug.print("{s}\n", .{days[i]});
                                       ^
```

### Memory that isn't freed

File: [`leak.zig`](leak.zig)

```bash
zig run leak.zig
```

Output:

```text
1
error(SafeAllocator): leaked [addr: 7fe2aebbb670, len: 16 (0x10) align: 4] allocated at: 
/home/petehouston/learn-zig-for-beginners/44-common-zig-errors/leak.zig:4:36: 0x11e89a4 in main (leak.zig)
    const list = try init.gpa.alloc(u32, 4);
                                   ^
/usr/local/zig/lib/std/start.zig:827:30: 0x11e94d8 in callMain (std.zig)
```

## Read the post

[How to Fix Common Zig Errors](https://blog.petehouston.com/posts/common-zig-errors) explains each example step by step.

- Previous: [How to Compile Zig to WebAssembly](../43-zig-webassembly)
- Next: [How to Build a Number Guessing Game in Zig](../45-zig-number-guessing-game)
- All posts: [Learn Zig for Beginners](../README.md)
