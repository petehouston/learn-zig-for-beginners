# Variables and Data Types in Zig

The code for the post [Variables and Data Types in Zig](https://blog.petehouston.com/posts/zig-variables-data-types). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Learn const and var in Zig, how types are inferred, which basic types exist, and how scope, shadowing, undefined, tuples and destructuring work.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/03-zig-variables-data-types
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### First example

File: [`01-first-example.zig`](01-first-example.zig)

```bash
zig run 01-first-example.zig
```

Output:

```text
17 of 48 sold
```

### Use const until you need var, example 1

File: [`02-use-const-until-you-need-var-error.zig`](02-use-const-until-you-need-var-error.zig)

```bash
zig run 02-use-const-until-you-need-var-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-use-const-until-you-need-var-error.zig:4:9: error: local variable is never mutated
    var seats: u32 = 48;
        ^~~~~
02-use-const-until-you-need-var-error.zig:4:9: note: consider using 'const'
```

### Use const until you need var, example 2

File: [`03-use-const-until-you-need-var-error.zig`](03-use-const-until-you-need-var-error.zig)

```bash
zig run 03-use-const-until-you-need-var-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
03-use-const-until-you-need-var-error.zig:3:5: error: cannot assign to constant
    seats = 50;
    ^~~~~
```

### Let Zig work out the type, example 1

File: [`04-let-zig-work-out-the-type.zig`](04-let-zig-work-out-the-type.zig)

```bash
zig run 04-let-zig-work-out-the-type.zig
```

Output:

```text
true bool
24 u32
3 f64
```

### Let Zig work out the type, example 2

File: [`05-let-zig-work-out-the-type-error.zig`](05-let-zig-work-out-the-type-error.zig)

```bash
zig run 05-let-zig-work-out-the-type-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
05-let-zig-work-out-the-type-error.zig:2:9: error: variable of type 'comptime_int' must be const or comptime
    var count = 0;
        ^~~~~
05-let-zig-work-out-the-type-error.zig:2:9: note: to modify this variable at runtime, it must be given an explicit fixed-size number type
```

### The basic types

File: [`06-the-basic-types.zig`](06-the-basic-types.zig)

```bash
zig run 06-the-basic-types.zig
```

Output:

```text
A 65 B
7001 is a u32
void takes 0 bytes
```

### Booleans

File: [`07-booleans.zig`](07-booleans.zig)

```bash
zig run 07-booleans.zig
```

Output:

```text
adult: false
may enter: false
not adult: true
as a number: 1
```

### Scope and shadowing, example 1

File: [`08-scope-and-shadowing.zig`](08-scope-and-shadowing.zig)

```bash
zig run 08-scope-and-shadowing.zig
```

Output:

```text
visits 2
ticket 101
ticket 102
```

### Scope and shadowing, example 2

File: [`09-scope-and-shadowing-error.zig`](09-scope-and-shadowing-error.zig)

```bash
zig run 09-scope-and-shadowing-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
09-scope-and-shadowing-error.zig:6:15: error: local constant 'total' shadows local constant from outer scope
        const total: u32 = 20;
              ^~~~~
09-scope-and-shadowing-error.zig:4:11: note: previous declaration here
    const total: u32 = 10;
          ^~~~~
```

### Start without a value, example 1

File: [`10-start-without-a-value.zig`](10-start-without-a-value.zig)

```bash
zig run 10-start-without-a-value.zig
```

Output:

```text
grade B
```

### Start without a value, example 2

File: [`11-start-without-a-value.zig`](11-start-without-a-value.zig)

```bash
zig run 11-start-without-a-value.zig
```

Output:

```text
grade B
```

### Group values in a tuple

File: [`12-group-values-in-a-tuple.zig`](12-group-values-in-a-tuple.zig)

```bash
zig run 12-group-values-in-a-tuple.zig
```

Output:

```text
Oslo 59.9 true
3 values
-2 to 9
```

### Take a tuple apart

File: [`13-take-a-tuple-apart.zig`](13-take-a-tuple-apart.zig)

```bash
zig run 13-take-a-tuple-apart.zig
```

Output:

```text
3 rest 2
rest 2
x 2, y 2
200 120 40
```

### Constants that are computed by the compiler

File: [`14-constants-that-are-computed-by-the-compiler.zig`](14-constants-that-are-computed-by-the-compiler.zig)

```bash
zig run 14-constants-that-are-computed-by-the-compiler.zig
```

Output:

```text
86400
{ 1, 10, 100, 1000, 10000, 100000 }
```

### A small program with every kind of value

File: [`15-tank.zig`](15-tank.zig)

```bash
zig run 15-tank.zig
```

Output:

```text
day 1: level 410, spilled 0, full: false
day 2: level 470, spilled 0, full: false
day 3: level 500, spilled 45, full: true
```

## Read the post

[Variables and Data Types in Zig](https://blog.petehouston.com/posts/zig-variables-data-types) explains each example step by step.

- Previous: [Basic Syntax of Zig](../02-zig-basic-syntax)
- Next: [Numbers in Zig](../04-zig-numbers)
- All posts: [Learn Zig for Beginners](../README.md)
