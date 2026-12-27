# Comptime in Zig

The code for the post [Comptime in Zig](https://blog.petehouston.com/posts/zig-comptime). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Run Zig code while the program compiles, write functions with comptime parameters, loop over struct fields and print your own compile errors.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/20-zig-comptime
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Calculate in advance

File: [`01-calculate-in-advance.zig`](01-calculate-in-advance.zig)

```bash
zig run 01-calculate-in-advance.zig
```

Output:

```text
12586269025
144
55
```

### Tables

File: [`02-tables.zig`](02-tables.zig)

```bash
zig run 02-tables.zig
```

Output:

```text
{ 0, 1, 4, 9, 16, 25, 36, 49, 64, 81 }
11 vowels
```

### Comptime variables

File: [`03-comptime-variables.zig`](03-comptime-variables.zig)

```bash
zig run 03-comptime-variables.zig
```

Output:

```text
1
10
[1][2][3][4]
```

### Comptime parameters, example 1

File: [`04-comptime-parameters.zig`](04-comptime-parameters.zig)

```bash
zig run 04-comptime-parameters.zig
```

Output:

```text
125
2 rows, 3 columns
```

### Comptime parameters, example 2

File: [`05-comptime-parameters-error.zig`](05-comptime-parameters-error.zig)

```bash
zig run 05-comptime-parameters-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
05-comptime-parameters-error.zig:8:16: error: unable to resolve comptime value
    _ = buffer(size);
               ^~~~
05-comptime-parameters-error.zig:8:16: note: argument to comptime parameter must be comptime-known
05-comptime-parameters-error.zig:1:11: note: parameter declared comptime here
fn buffer(comptime size: usize) [size]u8 {
```

### Types are values

File: [`06-types-are-values.zig`](06-types-are-values.zig)

```bash
zig run 06-types-are-values.zig
```

Output:

```text
90
-0.5
```

### Branches that disappear

File: [`07-branches-that-disappear.zig`](07-branches-that-disappear.zig)

```bash
zig run 07-branches-that-disappear.zig
```

Output:

```text
a switch that is on
a whole number with 16 bits: 99
something else: f32
```

### Build a type

File: [`08-build-a-type.zig`](08-build-a-type.zig)

```bash
zig run 08-build-a-type.zig
```

Output:

```text
{ 58, 52, 61 }, newest 58
```

### Look inside of a type, example 1

File: [`09-look-inside-of-a-type.zig`](09-look-inside-of-a-type.zig)

```bash
zig run 09-look-inside-of-a-type.zig
```

Output:

```text
window
  title = Editor
  width = 900
  resizable = true
font
  family = Inter
  size = 13.5
```

### Look inside of a type, example 2

File: [`10-look-inside-of-a-type.zig`](10-look-inside-of-a-type.zig)

```bash
zig run 10-look-inside-of-a-type.zig
```

Output:

```text
meow
(silence)
```

### Your own compile errors, example 1

File: [`11-your-own-compile-errors.zig`](11-your-own-compile-errors.zig)

```bash
zig run 11-your-own-compile-errors.zig
```

This one doesn't compile, on purpose. The error is:

```text
11-your-own-compile-errors.zig:5:9: error: average needs a float type, got u32
        @compileError("average needs a float type, got " ++ @typeName(T));
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
referenced by:
    main: 11-your-own-compile-errors.zig:12:39
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
```

### Your own compile errors, example 2

File: [`12-your-own-compile-errors.zig`](12-your-own-compile-errors.zig)

```bash
zig run 12-your-own-compile-errors.zig
```

Output:

```text
the header has 8 bytes
```

### Read a file into the program

Files: [`13-read-a-file-into-the-program/motd.txt`](13-read-a-file-into-the-program/motd.txt), [`13-read-a-file-into-the-program/main.zig`](13-read-a-file-into-the-program/main.zig)

```bash
zig run 13-read-a-file-into-the-program/main.zig
```

Output:

```text
Be kind, and take a break now and then.
(9 words)
```

### Check a text while compiling

File: [`14-color.zig`](14-color.zig)

```bash
zig run 14-color.zig
```

This one doesn't compile, on purpose. The error is:

```text
14-color.zig:10:9: error: bad digits in #ff88zz
        @compileError("bad digits in " ++ text);
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
14-color.zig:15:21: note: called at comptime here
const border = color("#ff88zz");
               ~~~~~^~~~~~~~~~~
```

## Read the post

[Comptime in Zig](https://blog.petehouston.com/posts/zig-comptime) explains each example step by step.

- Previous: [Lists and Hash Maps in Zig](../19-zig-lists-hash-maps)
- Next: [Generics in Zig](../21-zig-generics)
- All posts: [Learn Zig for Beginners](../README.md)
