# Loops in Zig

The code for the post [Loops in Zig](https://blog.petehouston.com/posts/zig-loops). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Repeat work in Zig with for and while, loop over ranges and several lists at once, change items in place, and leave a loop early with a value.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/07-zig-loops
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Go through a list with for

File: [`01-go-through-a-list-with-for.zig`](01-go-through-a-list-with-for.zig)

```bash
zig run 01-go-through-a-list-with-for.zig
```

Output:

```text
Oslo
Lima
Hanoi
```

### Count with a range

File: [`02-count-with-a-range.zig`](02-count-with-a-range.zig)

```bash
zig run 02-count-with-a-range.zig
```

Output:

```text
0 1 2 3 4 
3 4 5 6 
again again again
```

### Get the position too

File: [`03-get-the-position-too.zig`](03-get-the-position-too.zig)

```bash
zig run 03-get-the-position-too.zig
```

Output:

```text
1. Ana
2. Ben
3. Cho
Ana needed 42 minutes
Ben needed 45 minutes
Cho needed 51 minutes
0:Ana:42 1:Ben:45 2:Cho:51
```

### Change the items

File: [`04-change-the-items.zig`](04-change-the-items.zig)

```bash
zig run 04-change-the-items.zig
```

Output:

```text
{ 900, 225, 432 }
```

### Repeat with while, example 1

File: [`05-repeat-with-while.zig`](05-repeat-with-while.zig)

```bash
zig run 05-repeat-with-while.zig
```

Output:

```text
9 years, 1551.33
```

### Repeat with while, example 2

File: [`06-repeat-with-while.zig`](06-repeat-with-while.zig)

```bash
zig run 06-repeat-with-while.zig
```

Output:

```text
0 5 10 15 20 
5 4 3 2 1 liftoff
0-9 1-8 2-7 3-6 4-5
```

### Repeat with while, example 3

File: [`07-repeat-with-while.zig`](07-repeat-with-while.zig)

```bash
zig run 07-repeat-with-while.zig
```

Output:

```text
undo start
undo configure
undo unpack
```

### Skip and stop, example 1

File: [`08-skip-and-stop.zig`](08-skip-and-stop.zig)

```bash
zig run 08-skip-and-stop.zig
```

Output:

```text
12 15 18
```

### Skip and stop, example 2

File: [`09-skip-and-stop.zig`](09-skip-and-stop.zig)

```bash
zig run 09-skip-and-stop.zig
```

Output:

```text
reached 1 after 8 steps
```

### Leave an outer loop

File: [`10-leave-an-outer-loop.zig`](10-leave-an-outer-loop.zig)

```bash
zig run 10-leave-an-outer-loop.zig
```

Output:

```text
row 2, seat 3 is free
```

### A loop with a result

File: [`11-a-loop-with-a-result.zig`](11-a-loop-with-a-result.zig)

```bash
zig run 11-a-loop-with-a-result.zig
```

Output:

```text
2
null
2 3 5 7 11 13 17 19 23 29
```

### Loop until there is nothing left

File: [`12-loop-until-there-is-nothing-left.zig`](12-loop-until-there-is-nothing-left.zig)

```bash
zig run 12-loop-until-there-is-nothing-left.zig
```

Output:

```text
[one][two][three]
```

### Go through a part of a list, example 1

File: [`13-go-through-a-part-of-a-list.zig`](13-go-through-a-part-of-a-list.zig)

```bash
zig run 13-go-through-a-part-of-a-list.zig
```

Output:

```text
17 16 21 20 
14 17 16 
3 -1 5 -1
```

### Go through a part of a list, example 2

File: [`14-go-through-a-part-of-a-list.zig`](14-go-through-a-part-of-a-list.zig)

```bash
zig run 14-go-through-a-part-of-a-list.zig
```

Output:

```text
{ 3, 5, 4 } = 12
{ 8, 6, 1 } = 15
{ 2 } = 2
```

### Loops that run while compiling

File: [`15-loops-that-run-while-compiling.zig`](15-loops-that-run-while-compiling.zig)

```bash
zig run 15-loops-that-run-while-compiling.zig
```

Output:

```text
*const [3:0]u8 Mia
comptime_int   34
comptime_float 1.68
bool           true
```

### Change a list while looping

File: [`16-change-a-list-while-looping.zig`](16-change-a-list-while-looping.zig)

```bash
zig run 16-change-a-list-while-looping.zig
```

Output:

```text
{ 4, 7, 2 }
```

### A times table

File: [`17-table.zig`](17-table.zig)

```bash
zig run 17-table.zig
```

Output:

```text
       1   2   3   4   5   6
   1  1*  2   3   4   5   6 
   2  2   4*  6   8  10  12 
   3  3   6   9* 12  15  18 
   4  4   8  12  16* 20  24 
   5  5  10  15  20  25* 30 
   6  6  12  18  24  30  36*
```

## Read the post

[Loops in Zig](https://blog.petehouston.com/posts/zig-loops) explains each example step by step.

- Previous: [Conditionals in Zig](../06-zig-conditionals)
- Next: [Functions in Zig](../08-zig-functions)
- All posts: [Learn Zig for Beginners](../README.md)
