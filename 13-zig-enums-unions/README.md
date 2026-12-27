# Enums and Unions in Zig

The code for the post [Enums and Unions in Zig](https://blog.petehouston.com/posts/zig-enums-unions). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Give names to a fixed set of choices with a Zig enum, attach data to each choice with a tagged union, and handle every case with switch.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/13-zig-enums-unions
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Define an enum

File: [`01-define-an-enum.zig`](01-define-an-enum.zig)

```bash
zig run 01-define-an-enum.zig
```

Output:

```text
red: false
true
```

### Switch on an enum

File: [`02-switch-on-an-enum.zig`](02-switch-on-an-enum.zig)

```bash
zig run 02-switch-on-an-enum.zig
```

Output:

```text
red green yellow red
```

### Numbers behind the names, example 1

File: [`03-numbers-behind-the-names.zig`](03-numbers-behind-the-names.zig)

```bash
zig run 03-numbers-behind-the-names.zig
```

Output:

```text
404
201
server_error
200 is ok
299 is unknown
```

### Numbers behind the names, example 2

File: [`04-numbers-behind-the-names.zig`](04-numbers-behind-the-names.zig)

```bash
zig run 04-numbers-behind-the-names.zig
```

Output:

```text
image
kind 77, never seen
```

### From names to values and back

File: [`05-from-names-to-values-and-back.zig`](05-from-names-to-values-and-back.zig)

```bash
zig run 05-from-names-to-values-and-back.zig
```

Output:

```text
medium, 6 letters
large
null
small medium large
```

### Methods and constants

File: [`06-methods-and-constants.zig`](06-methods-and-constants.zig)

```bash
zig run 06-methods-and-constants.zig
```

Output:

```text
saturday: true
monday
monday
```

### Sets and tables with enum keys

File: [`07-sets-and-tables-with-enum-keys.zig`](07-sets-and-tables-with-enum-keys.zig)

```bash
zig run 07-sets-and-tables-with-enum-keys.zig
```

Output:

```text
olives: false
cheese basil 
80
```

### Unions

File: [`08-unions-panic.zig`](08-unions-panic.zig)

```bash
zig run 08-unions-panic.zig
```

This one crashes on purpose:

```text
12
0.5
thread 4570 panic: access of union field 'whole' while field 'fraction' is active
/home/petehouston/learn-zig-for-beginners/13-zig-enums-unions/08-unions-panic.zig:14:33: 0x11e9670 in main (08-unions-panic.zig)
    std.debug.print("{d}\n", .{n.whole});
                                ^
```

### Tagged unions

File: [`09-tagged-unions.zig`](09-tagged-unions.zig)

```bash
zig run 09-tagged-unions.zig
```

Output:

```text
circle: 12.57
rectangle: 4.50
point: 0.00
```

### Change the data inside

File: [`10-change-the-data-inside.zig`](10-change-the-data-inside.zig)

```bash
zig run 10-change-the-data-inside.zig
```

Output:

```text
.{ .packed_boxes = 3 }
track NO-4471
shipped
```

### A message with different content

File: [`11-robot.zig`](11-robot.zig)

```bash
zig run 11-robot.zig
```

Output:

```text
at 2,0
"hello"
at 2,-3
wait 5s
stopped
```

### Opaque types

File: [`12-opaque-types.zig`](12-opaque-types.zig)

```bash
zig run 12-opaque-types.zig
```

Output:

```text
42
```

## Read the post

[Enums and Unions in Zig](https://blog.petehouston.com/posts/zig-enums-unions) explains each example step by step.

- Previous: [Structs in Zig](../12-zig-structs)
- Next: [Optionals in Zig](../14-zig-optionals)
- All posts: [Learn Zig for Beginners](../README.md)
