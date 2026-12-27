# Iterators in Zig

The code for the post [Iterators in Zig](https://blog.petehouston.com/posts/zig-iterators). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Use a Zig iterator with while and next, write your own for ranges, trees and text, wrap one iterator in another, and see how the standard library does it.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/23-zig-iterators
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Use an iterator, example 1

File: [`01-use-an-iterator.zig`](01-use-an-iterator.zig)

```bash
zig run 01-use-an-iterator.zig
```

Output:

```text
the (3)
rain (4)
in (2)
spain (5)
```

### Use an iterator, example 2

File: [`02-use-an-iterator.zig`](02-use-an-iterator.zig)

```bash
zig run 02-use-an-iterator.zig
```

Output:

```text
command: add
sum: 49
```

### More than next

File: [`03-more-than-next.zig`](03-more-than-next.zig)

```bash
zig run 03-more-than-next.zig
```

Output:

```text
one
one
rest: two three
one
3 2 1
```

### Write your own

File: [`04-write-your-own.zig`](04-write-your-own.zig)

```bash
zig run 04-write-your-own.zig
```

Output:

```text
0 25 50 75 100
```

### An iterator that never ends

File: [`05-an-iterator-that-never-ends.zig`](05-an-iterator-that-never-ends.zig)

```bash
zig run 05-an-iterator-that-never-ends.zig
```

Output:

```text
0 1 1 2 3 5 8 13 21 34 55 89
```

### Give your type an iterator, example 1

File: [`06-give-your-type-an-iterator.zig`](06-give-your-type-an-iterator.zig)

```bash
zig run 06-give-your-type-an-iterator.zig
```

Output:

```text
1: Maps
4: Trees
```

### Give your type an iterator, example 2

File: [`07-give-your-type-an-iterator.zig`](07-give-your-type-an-iterator.zig)

```bash
zig run 07-give-your-type-an-iterator.zig
```

Output:

```text
tea 320
cake 470
```

### Iterators that can fail

File: [`08-iterators-that-can-fail.zig`](08-iterators-that-can-fail.zig)

```bash
zig run 08-iterators-that-can-fail.zig
```

Output:

```text
10
error.InvalidCharacter
```

### Wrap one iterator in another

File: [`09-wrap-one-iterator-in-another.zig`](09-wrap-one-iterator-in-another.zig)

```bash
zig run 09-wrap-one-iterator-in-another.zig
```

Output:

```text
text = black
width = 80
```

### Go through a tree

File: [`10-tree.zig`](10-tree.zig)

```bash
zig run 10-tree.zig
```

Output:

```text
home
  music
    jazz
    folk
  work
```

### Collect the items

File: [`11-collect-the-items.zig`](11-collect-the-items.zig)

```bash
zig run 11-collect-the-items.zig
```

Output:

```text
apple fig pear
```

### Several iterators side by side

File: [`12-several-iterators-side-by-side.zig`](12-several-iterators-side-by-side.zig)

```bash
zig run 12-several-iterators-side-by-side.zig
```

Output:

```text
Ana: 12
Ben: 15
Cho: missing
1. Ana
2. Ben
3. Cho
```

## Read the post

[Iterators in Zig](https://blog.petehouston.com/posts/zig-iterators) explains each example step by step.

- Previous: [Interfaces in Zig](../22-zig-interfaces)
- Next: [Builtin Functions in Zig](../24-zig-builtin-functions)
- All posts: [Learn Zig for Beginners](../README.md)
