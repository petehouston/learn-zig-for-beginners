# How to Debug a Zig Program

The code for the post [How to Debug a Zig Program](https://blog.petehouston.com/posts/debug-zig-program). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Read Zig compiler errors and stack traces, print values, write log messages with std.log, and step through a program with GDB or LLDB.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/34-debug-zig-program
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Read a compiler error

File: [`01-read-a-compiler-error.zig`](01-read-a-compiler-error.zig)

```bash
zig run 01-read-a-compiler-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
01-read-a-compiler-error.zig:8:37: error: expected type 'u32', found 'f32'
    std.debug.print("{d}\n", .{area(width, 4)});
                                    ^~~~~
01-read-a-compiler-error.zig:3:16: note: parameter type declared here
fn area(width: u32, height: u32) u32 {
               ^~~
referenced by:
    main: 01-read-a-compiler-error.zig:12:13
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
    callMainWithArgs [inlined]: /usr/local/zig/lib/std/start.zig:729:20
    posixCallMainAndExit: /usr/local/zig/lib/std/start.zig:681:38
    2 reference(s) hidden; use '-freference-trace=6' to see all references
```

### Read a stack trace

File: [`02-read-a-stack-trace-panic.zig`](02-read-a-stack-trace-panic.zig)

```bash
zig run 02-read-a-stack-trace-panic.zig
```

This one crashes on purpose:

```text
North: 1
thread 7320 panic: integer overflow
/home/petehouston/learn-zig-for-beginners/34-debug-zig-program/02-read-a-stack-trace-panic.zig:6:40: 0x11eafae in lastPoints (02-read-a-stack-trace-panic.zig)
    return team.points[team.points.len - 1];
                                       ^
/home/petehouston/learn-zig-for-beginners/34-debug-zig-program/02-read-a-stack-trace-panic.zig:11:63: 0x11ea6e3 in report (02-read-a-stack-trace-panic.zig)
        std.debug.print("{s}: {d}\n", .{ team.name, lastPoints(team) });
                                                              ^
/home/petehouston/learn-zig-for-beginners/34-debug-zig-program/02-read-a-stack-trace-panic.zig:16:11: 0x11ea5ba in main (02-read-a-stack-trace-panic.zig)
    report(&.{
          ^
/usr/local/zig/lib/std/start.zig:788:64: 0x11e9edb in callMain (std.zig)
    if (fn_info.param_types.len == 0) return wrapMain(root.main());
                                                               ^
/usr/local/zig/lib/std/start.zig:248:5: 0x11e9911 in _start (std.zig)
    asm volatile (switch (native_arch) {
    ^
```

### Print something

File: [`03-print-something.zig`](03-print-something.zig)

```bash
zig run 03-print-something.zig
```

Output:

```text
false
id=7 paid=false
items[0]='tea'
items[1]='milk'
[]const []const u8
0000000001282130  74 65 61 0A 00                                    tea␊.
```

### Log messages, example 1

File: [`04-log-messages.zig`](04-log-messages.zig)

```bash
zig run 04-log-messages.zig
```

Output:

```text
info: program started
info(backup): copied 118 files
warning(backup): 2 files were locked
error(backup): no space left on /dev/sdb1
```

### Log messages, example 2

File: [`05-log-messages.zig`](05-log-messages.zig)

```bash
zig run 05-log-messages.zig
```

Output:

```text
[warning] mail: queue has 40 messages
```

### Use a debugger

File: [`06-average.zig`](06-average.zig)

```bash
zig build-exe 06-average.zig -fllvm
lldb ./06-average
```

Set a breakpoint with `b 06-average.zig:6`, start with `run`, and look at the variables with `frame variable`. The post goes through a whole session.

## Read the post

[How to Debug a Zig Program](https://blog.petehouston.com/posts/debug-zig-program) explains each example step by step.

- Previous: [How to Write Unit Tests in Zig](../33-zig-unit-tests)
- Next: [How to Format and Document Zig Code](../35-format-document-zig-code)
- All posts: [Learn Zig for Beginners](../README.md)
