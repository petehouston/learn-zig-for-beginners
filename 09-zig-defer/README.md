# Defer in Zig

The code for the post [Defer in Zig](https://blog.petehouston.com/posts/zig-defer). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Use defer in Zig to close files and free memory when a block ends, errdefer to undo work after an error, and see the order in which they run.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/09-zig-defer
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
open the shop
serve a customer
serve another one
close the shop
```

### It runs however the block ends

File: [`02-it-runs-however-the-block-ends.zig`](02-it-runs-however-the-block-ends.zig)

```bash
zig run 02-it-runs-however-the-block-ends.zig
```

Output:

```text
enter 1
look around in 1
leave 1
enter 2
leave 2
enter 3
leave 3
problem: Locked
```

### The order is backward

File: [`03-the-order-is-backward.zig`](03-the-order-is-backward.zig)

```bash
zig run 03-the-order-is-backward.zig
```

Output:

```text
socks on
shoes on
walk
shoes off
socks off
```

### Blocks, not functions, example 1

File: [`04-blocks-not-functions.zig`](04-blocks-not-functions.zig)

```bash
zig run 04-blocks-not-functions.zig
```

Output:

```text
work done 0
skip done 1
work done 2
inside
end of the block
after the block
```

### Blocks, not functions, example 2

File: [`05-blocks-not-functions.zig`](05-blocks-not-functions.zig)

```bash
zig run 05-blocks-not-functions.zig
```

Output:

```text
active now: 1
active now: 0
```

### Blocks, not functions, example 3

File: [`06-blocks-not-functions.zig`](06-blocks-not-functions.zig)

```bash
zig run 06-blocks-not-functions.zig
```

Output:

```text
deferred sees 100
```

### Free memory, example 1

File: [`07-free-memory.zig`](07-free-memory.zig)

```bash
zig run 07-free-memory.zig
```

Output:

```text
{ 0, 1, 4, 9, 16, 25 }
```

### Free memory, example 2

File: [`08-free-memory.zig`](08-free-memory.zig)

```bash
zig run 08-free-memory.zig
```

Output:

```text
2 names
```

### Close files, example 1

File: [`09-close-files.zig`](09-close-files.zig)

```bash
zig run 09-close-files.zig
```

Output:

```text
milk
bread
```

### Close files, example 2

File: [`10-close-files-error.zig`](10-close-files-error.zig)

```bash
zig run 10-close-files-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
10-close-files-error.zig:6:11: error: 'try' not allowed inside defer expression
    defer try save();
          ^~~~~~~~~~
10-close-files-error.zig:6:5: note: defer expression here
```

### errdefer, example 1

File: [`11-errdefer.zig`](11-errdefer.zig)

```bash
zig run 11-errdefer.zig
```

Output:

```text
reserve hotel
reserve flight
--
reserve hotel
cancel hotel
no trip: FlightFull
```

### errdefer, example 2

File: [`12-errdefer.zig`](12-errdefer.zig)

```bash
zig run 12-errdefer.zig
```

Output:

```text
Mia { 0, 0, 0 }
TooManyRounds
```

### defer and errdefer together

File: [`13-defer-and-errdefer-together.zig`](13-defer-and-errdefer-together.zig)

```bash
zig run 13-defer-and-errdefer-together.zig
```

Output:

```text
3 always
1 always
--
3 always
2 on error
1 always
```

### Hand something over halfway

File: [`14-hand-something-over-halfway.zig`](14-hand-something-over-halfway.zig)

```bash
zig run 14-hand-something-over-halfway.zig
```

Output:

```text
Ana
Ben
```

### Other pairs, example 1

File: [`15-other-pairs.zig`](15-other-pairs.zig)

```bash
zig run 15-other-pairs.zig
```

Output:

```text
car
  wheels
    tires
  engine
```

### Other pairs, example 2

File: [`16-other-pairs.zig`](16-other-pairs.zig)

```bash
zig run 16-other-pairs.zig
```

Output:

```text
checking every page
```

## Read the post

[Defer in Zig](https://blog.petehouston.com/posts/zig-defer) explains each example step by step.

- Previous: [Functions in Zig](../08-zig-functions)
- Next: [Arrays and Slices in Zig](../10-zig-arrays-slices)
- All posts: [Learn Zig for Beginners](../README.md)
