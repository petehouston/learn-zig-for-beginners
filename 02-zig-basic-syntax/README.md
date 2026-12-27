# Basic Syntax of Zig

The code for the post [Basic Syntax of Zig](https://blog.petehouston.com/posts/zig-basic-syntax). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Learn how a Zig program is put together, from main and imports to statements, blocks, comments, names, keywords and formatted printing.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/02-zig-basic-syntax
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
Corner Bakery: 12 dollars
```

### Declarations and their order

File: [`02-declarations-and-their-order.zig`](02-declarations-and-their-order.zig)

```bash
zig run 02-declarations-and-their-order.zig
```

Output:

```text
40 seats
```

### Statements, blocks and semicolons, example 1

File: [`03-statements-blocks-and-semicolons.zig`](03-statements-blocks-and-semicolons.zig)

```bash
zig run 03-statements-blocks-and-semicolons.zig
```

Output:

```text
order more, only 7 left
this name exists only in here
```

### Statements, blocks and semicolons, example 2

File: [`04-statements-blocks-and-semicolons.zig`](04-statements-blocks-and-semicolons.zig)

```bash
zig run 04-statements-blocks-and-semicolons.zig
```

Output:

```text
delivery costs 15
```

### Unused values are errors, example 1

File: [`05-unused-values-are-errors.zig`](05-unused-values-are-errors.zig)

```bash
zig run 05-unused-values-are-errors.zig
```

This one doesn't compile, on purpose. The error is:

```text
05-unused-values-are-errors.zig:6:11: error: value of type 'u32' ignored
    double(4);
    ~~~~~~^~~
05-unused-values-are-errors.zig:6:11: note: all non-void values must be used
05-unused-values-are-errors.zig:6:11: note: to discard the value, assign it to '_'
referenced by:
```

### Unused values are errors, example 2

File: [`06-unused-values-are-errors.zig`](06-unused-values-are-errors.zig)

```bash
zig run 06-unused-values-are-errors.zig
```

Output:

```text
hello Mia
```

### Comments in code

File: [`07-comments-in-code.zig`](07-comments-in-code.zig)

```bash
zig run 07-comments-in-code.zig
```

Output:

```text
2158
```

### Names

File: [`08-names.zig`](08-names.zig)

```bash
zig run 08-names.zig
```

Output:

```text
404 25
```

### Print with placeholders, example 1

File: [`09-print-with-placeholders.zig`](09-print-with-placeholders.zig)

```bash
zig run 09-print-with-placeholders.zig
```

Output:

```text
text      Oslo
decimal   255
hex       ff FF
binary    11111111
character Z
rounded   3.14
anything  { 1, 2, 3 }
a brace   {}
```

### Print with placeholders, example 2

File: [`10-print-with-placeholders.zig`](10-print-with-placeholders.zig)

```bash
zig run 10-print-with-placeholders.zig
```

Output:

```text
item           price
coffee          3.50
sandwich.......11.25
order 00042
tick tock tick
```

### Print with placeholders, example 3

File: [`11-print-with-placeholders-error.zig`](11-print-with-placeholders-error.zig)

```bash
zig run 11-print-with-placeholders-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
/usr/local/zig/lib/std/Io/Writer.zig:803:13: error: too few arguments
            @compileError("too few arguments");
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
referenced by:
    print__func_789: /usr/local/zig/lib/std/debug.zig:330:39
    main: 11-print-with-placeholders-error.zig:4:20
    5 reference(s) hidden; use '-freference-trace=7' to see all references
```

### Print to standard output

File: [`12-print-to-standard-output.zig`](12-print-to-standard-output.zig)

```bash
zig run 12-print-to-standard-output.zig
```

Output:

```text
apples,12
pears,7
```

### A program that uses all of it

File: [`13-receipt.zig`](13-receipt.zig)

```bash
zig run 13-receipt.zig
```

Output:

```text
bread        4.20
butter       3.89
jam          5.10
----------------
discount     1.31
total       11.88
```

## Read the post

[Basic Syntax of Zig](https://blog.petehouston.com/posts/zig-basic-syntax) explains each example step by step.

- Previous: [How to Install Zig and Run Your First Program](../01-install-zig-first-program)
- Next: [Variables and Data Types in Zig](../03-zig-variables-data-types)
- All posts: [Learn Zig for Beginners](../README.md)
