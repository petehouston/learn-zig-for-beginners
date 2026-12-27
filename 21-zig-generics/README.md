# Generics in Zig

The code for the post [Generics in Zig](https://blog.petehouston.com/posts/zig-generics). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Write Zig functions and types that work with any type, use anytype and type parameters, set limits on them, and build a generic stack step by step.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/21-zig-generics
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### A type as a parameter, example 1

File: [`01-a-type-as-a-parameter.zig`](01-a-type-as-a-parameter.zig)

```bash
zig run 01-a-type-as-a-parameter.zig
```

Output:

```text
0
0.75
200
```

### A type as a parameter, example 2

File: [`02-a-type-as-a-parameter-error.zig`](02-a-type-as-a-parameter-error.zig)

```bash
zig run 02-a-type-as-a-parameter-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-a-type-as-a-parameter-error.zig:2:15: error: operator < not allowed for type '[]const u8'
    if (value < low) return low;
        ~~~~~~^~~~~
referenced by:
    main: 02-a-type-as-a-parameter-error.zig:8:14
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
```

### Let the compiler find the type, example 1

File: [`03-let-the-compiler-find-the-type.zig`](03-let-the-compiler-find-the-type.zig)

```bash
zig run 03-let-the-compiler-find-the-type.zig
```

Output:

```text
7 7
true true
5
3
4
```

### Let the compiler find the type, example 2

File: [`04-let-the-compiler-find-the-type.zig`](04-let-the-compiler-find-the-type.zig)

```bash
zig run 04-let-the-compiler-find-the-type.zig
```

Output:

```text
4 2.5
350
0.75
```

### A slice of anything

File: [`05-a-slice-of-anything.zig`](05-a-slice-of-anything.zig)

```bash
zig run 05-a-slice-of-anything.zig
```

Output:

```text
2 long words
{ 3, 6, 5, 4 }
true
```

### A generic type

Files: [`06-a-generic-type/stack.zig`](06-a-generic-type/stack.zig), [`06-a-generic-type/main.zig`](06-a-generic-type/main.zig)

```bash
zig run 06-a-generic-type/main.zig
```

Output:

```text
back to search
undo 1 to 3
```

### Values as parameters

File: [`07-values-as-parameters.zig`](07-values-as-parameters.zig)

```bash
zig run 07-values-as-parameters.zig
```

Output:

```text
no room for D
ABC
16 bytes
```

### Give good errors

File: [`08-give-good-errors.zig`](08-give-good-errors.zig)

```bash
zig run 08-give-good-errors.zig
```

This one doesn't compile, on purpose. The error is:

```text
08-give-good-errors.zig:6:17: error: mean needs numbers, not bool
        else => @compileError("mean needs numbers, not " ++ @typeName(T)),
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
referenced by:
    main: 08-give-good-errors.zig:17:36
```

### Ask for functions

File: [`09-ask-for-functions.zig`](09-ask-for-functions.zig)

```bash
zig run 09-ask-for-functions.zig
```

Output:

```text
15.7
10.0
```

### Pass behavior along

File: [`10-pass-behavior-along.zig`](10-pass-behavior-along.zig)

```bash
zig run 10-pass-behavior-along.zig
```

Output:

```text
South
banana
```

## Read the post

[Generics in Zig](https://blog.petehouston.com/posts/zig-generics) explains each example step by step.

- Previous: [Comptime in Zig](../20-zig-comptime)
- Next: [Interfaces in Zig](../22-zig-interfaces)
- All posts: [Learn Zig for Beginners](../README.md)
