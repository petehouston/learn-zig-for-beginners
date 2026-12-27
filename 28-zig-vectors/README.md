# Vectors in Zig

The code for the post [Vectors in Zig](https://blog.petehouston.com/posts/zig-vectors). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Calculate with several numbers at once using @Vector in Zig, compare, select and reduce lanes, and speed up loops over large arrays with SIMD.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/28-zig-vectors
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Create a vector

File: [`01-create-a-vector.zig`](01-create-a-vector.zig)

```bash
zig run 01-create-a-vector.zig
```

Output:

```text
{ 10, 40, 0, 120 }
{ 11, 22, 30, 43 }
first 10
```

### One number for all lanes

File: [`02-one-number-for-all-lanes.zig`](02-one-number-for-all-lanes.zig)

```bash
zig run 02-one-number-for-all-lanes.zig
```

Output:

```text
{ -40, 32, 68, 212 }
```

### Combine the lanes, example 1

File: [`03-combine-the-lanes.zig`](03-combine-the-lanes.zig)

```bash
zig run 03-combine-the-lanes.zig
```

Output:

```text
sum 18
product -504
min -2, max 9
```

### Combine the lanes, example 2

File: [`04-combine-the-lanes.zig`](04-combine-the-lanes.zig)

```bash
zig run 04-combine-the-lanes.zig
```

Output:

```text
2 3
```

### Compare and choose

File: [`05-compare-and-choose.zig`](05-compare-and-choose.zig)

```bash
zig run 05-compare-and-choose.zig
```

Output:

```text
{ false, true, false, true }
any true, all false
{ 18, 30, 25, 30 }
{ 18, 30, 25, 30 }
2 of 4
```

### Change the order

File: [`06-change-the-order.zig`](06-change-the-order.zig)

```bash
zig run 06-change-the-order.zig
```

Output:

```text
{ 30, 20, 10, 255 }
{ 1, 8, 2, 9 }
```

### From arrays and back

File: [`07-from-arrays-and-back.zig`](07-from-arrays-and-back.zig)

```bash
zig run 07-from-arrays-and-back.zig
```

Output:

```text
{ 10, 20, 30, 40, 5, 6 }
100
```

### Go through a large array

File: [`08-go-through-a-large-array.zig`](08-go-through-a-large-array.zig)

```bash
zig run 08-go-through-a-large-array.zig
```

Output:

```text
2003
```

### Search for a byte

File: [`09-search-for-a-byte.zig`](09-search-for-a-byte.zig)

```bash
zig run 09-search-for-a-byte.zig
```

Output:

```text
26
null
```

### Mix with a weight

File: [`10-mix-with-a-weight.zig`](10-mix-with-a-weight.zig)

```bash
zig run 10-mix-with-a-weight.zig
```

Output:

```text
{ 105, 115, 125, 135, 145, 155, 255, 50 }
```

### Structs or vectors

File: [`11-structs-or-vectors.zig`](11-structs-or-vectors.zig)

```bash
zig run 11-structs-or-vectors.zig
```

Output:

```text
0.90 9.41
```

## Read the post

[Vectors in Zig](https://blog.petehouston.com/posts/zig-vectors) explains each example step by step.

- Previous: [Async Programming in Zig](../27-zig-async-programming)
- Next: [Runtime Safety in Zig](../29-zig-runtime-safety)
- All posts: [Learn Zig for Beginners](../README.md)
