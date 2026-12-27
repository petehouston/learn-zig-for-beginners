# Structs in Zig

The code for the post [Structs in Zig](https://blog.petehouston.com/posts/zig-structs). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Group values in a Zig struct, give fields defaults, add methods and constants, and use anonymous, packed and extern structs where they fit.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/12-zig-structs
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### First example, example 1

File: [`01-first-example.zig`](01-first-example.zig)

```bash
zig run 01-first-example.zig
```

Output:

```text
The Sea, 264 pages, lent: true
```

### First example, example 2

File: [`02-first-example-error.zig`](02-first-example-error.zig)

```bash
zig run 02-first-example-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-first-example-error.zig:4:25: error: missing struct field: pages
    const book: Book = .{ .title = "The Sea" };
                       ~^~~~~~~~~~~~~~~~~~~~~~
```

### Default values, example 1

File: [`03-default-values.zig`](03-default-values.zig)

```bash
zig run 03-default-values.zig
```

Output:

```text
localhost:8080
web01:443
```

### Default values, example 2

File: [`04-default-values.zig`](04-default-values.zig)

```bash
zig run 04-default-values.zig
```

Output:

```text
.{ .capacity = 0, .used = 0 }
```

### Methods

File: [`05-methods.zig`](05-methods.zig)

```bash
zig run 05-methods.zig
```

Output:

```text
Mia has 68
NotEnough
Mia has 68
```

### Name the type from inside

File: [`06-name-the-type-from-inside.zig`](06-name-the-type-from-inside.zig)

```bash
zig run 06-name-the-type-from-inside.zig
```

Output:

```text
5
```

### Change one field of a copy

File: [`07-change-one-field-of-a-copy.zig`](07-change-one-field-of-a-copy.zig)

```bash
zig run 07-change-one-field-of-a-copy.zig
```

Output:

```text
12 20
```

### Structs inside of structs

File: [`08-structs-inside-of-structs.zig`](08-structs-inside-of-structs.zig)

```bash
zig run 08-structs-inside-of-structs.zig
```

Output:

```text
Mia, Oslo, 2 orders
Tom, Bergen, 0 orders
```

### Copy and compare, example 1

File: [`09-copy-and-compare.zig`](09-copy-and-compare.zig)

```bash
zig run 09-copy-and-compare.zig
```

Output:

```text
10 90
false
.{ .width = 90, .height = 5 }
```

### Copy and compare, example 2

File: [`10-copy-and-compare.zig`](10-copy-and-compare.zig)

```bash
zig run 10-copy-and-compare.zig
```

Output:

```text
$19.05
```

### Structs without a name

File: [`11-structs-without-a-name.zig`](11-structs-without-a-name.zig)

```bash
zig run 11-structs-without-a-name.zig
```

Output:

```text
2h 15m
start
age 34, 2 fields
```

### How a struct lies in memory

File: [`12-how-a-struct-lies-in-memory.zig`](12-how-a-struct-lies-in-memory.zig)

```bash
zig run 12-how-a-struct-lies-in-memory.zig
```

Output:

```text
normal 8
extern 12
b is at byte 4
```

### Packed structs

File: [`13-packed-structs.zig`](13-packed-structs.zig)

```bash
zig run 13-packed-structs.zig
```

Output:

```text
00101011 in 1 byte
read true, write false, delete true
same: false
```

### Shared variables in a struct

File: [`14-shared-variables-in-a-struct.zig`](14-shared-variables-in-a-struct.zig)

```bash
zig run 14-shared-variables-in-a-struct.zig
```

Output:

```text
1 2
```

### Take a struct apart

File: [`15-take-a-struct-apart.zig`](15-take-a-struct-apart.zig)

```bash
zig run 15-take-a-struct-apart.zig
```

Output:

```text
true false
```

## Read the post

[Structs in Zig](https://blog.petehouston.com/posts/zig-structs) explains each example step by step.

- Previous: [Strings in Zig](../11-zig-strings)
- Next: [Enums and Unions in Zig](../13-zig-enums-unions)
- All posts: [Learn Zig for Beginners](../README.md)
