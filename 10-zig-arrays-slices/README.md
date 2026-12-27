# Arrays and Slices in Zig

The code for the post [Arrays and Slices in Zig](https://blog.petehouston.com/posts/zig-arrays-slices). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Create, read, change, copy, sort and search arrays in Zig, take parts of them with slices, and see how nested and sentinel-terminated arrays work.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/10-zig-arrays-slices
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Create an array, example 1

File: [`01-create-an-array.zig`](01-create-an-array.zig)

```bash
zig run 01-create-an-array.zig
```

Output:

```text
{ 2, 3, 5, 7 }
aeiou has 5
{ 0, 0, 0, 0, 0, 0 }
{ 1, 2, 8, 9 }
```

### Create an array, example 2

File: [`02-create-an-array.zig`](02-create-an-array.zig)

```bash
zig run 02-create-an-array.zig
```

Output:

```text
{ 1, 4, 9, 16, 25 }
```

### Read and change items, example 1

File: [`03-read-and-change-items.zig`](03-read-and-change-items.zig)

```bash
zig run 03-read-and-change-items.zig
```

Output:

```text
first: Ana
last: Cho
Cho Bea Ana
```

### Read and change items, example 2

File: [`04-read-and-change-items-panic.zig`](04-read-and-change-items-panic.zig)

```bash
zig run 04-read-and-change-items-panic.zig
```

This one crashes on purpose:

```text
thread 4084 panic: index out of bounds: index 3, len 3
/home/petehouston/learn-zig-for-beginners/10-zig-arrays-slices/04-read-and-change-items-panic.zig:4:16: 0x11e98b7 in pick (04-read-and-change-items-panic.zig)
    return list[index];
               ^
```

### Take a slice, example 1

File: [`05-take-a-slice.zig`](05-take-a-slice.zig)

```bash
zig run 05-take-a-slice.zig
```

Output:

```text
5 work days, first Mon
2 weekend days, first Sat
7 days
Wed Thu Fri
```

### Take a slice, example 2

File: [`06-take-a-slice.zig`](06-take-a-slice.zig)

```bash
zig run 06-take-a-slice.zig
```

Output:

```text
{ 8, 8, 7, 0, 0 }
{ 1, 8, 7, 0, 0 }
{ 8, 8, 7, 0, 0 }
```

### Take a slice, example 3

File: [`07-take-a-slice-error.zig`](07-take-a-slice-error.zig)

```bash
zig run 07-take-a-slice-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
07-take-a-slice-error.zig:5:13: error: returning address of expired local variable 'buffer'
    return &buffer;
            ^~~~~~
07-take-a-slice-error.zig:4:9: note: declared runtime-known here
    var buffer = [_]u8{ 'h', 'i' };
        ^~~~~~
```

### Which type for a parameter

File: [`08-which-type-for-a-parameter.zig`](08-which-type-for-a-parameter.zig)

```bash
zig run 08-which-type-for-a-parameter.zig
```

Output:

```text
6
500
50
8
0
```

### Copy

File: [`09-copy.zig`](09-copy.zig)

```bash
zig run 09-copy.zig
```

Output:

```text
{ 0, 0, 1, 2, 3, 0 }
{ 9, 9, 9, 2, 3, 0 }
{ 7, 9, 9, 9, 2, 3 }
```

### Compare

File: [`10-compare.zig`](10-compare.zig)

```bash
zig run 10-compare.zig
```

Output:

```text
false
2
lt
true
```

### Search, example 1

File: [`11-search.zig`](11-search.zig)

```bash
zig run 11-search.zig
```

Output:

```text
1
3
null
2
2
7 40
```

### Search, example 2

File: [`12-search.zig`](12-search.zig)

```bash
zig run 12-search.zig
```

Output:

```text
2
```

### Search, example 3

File: [`13-search.zig`](13-search.zig)

```bash
zig run 13-search.zig
```

Output:

```text
4
```

### Sort

File: [`14-sort.zig`](14-sort.zig)

```bash
zig run 14-sort.zig
```

Output:

```text
{ 4, 9, 21, 30 }
Bergen Kyoto Porto 
Kyoto Bergen Porto
```

### Arrays of arrays

File: [`15-arrays-of-arrays.zig`](15-arrays-of-arrays.zig)

```bash
zig run 15-arrays-of-arrays.zig
```

Output:

```text
0 .o...
1 .....
2 ....x
15 cells
```

### Arrays that end with a marker

File: [`16-arrays-that-end-with-a-marker.zig`](16-arrays-that-end-with-a-marker.zig)

```bash
zig run 16-arrays-that-end-with-a-marker.zig
```

Output:

```text
length 5, after it 0
3 items, end mark 0
red
```

### Turn a slice into an array

File: [`17-turn-a-slice-into-an-array.zig`](17-turn-a-slice-into-an-array.zig)

```bash
zig run 17-turn-a-slice-into-an-array.zig
```

Output:

```text
7f454c46
true
```

## Read the post

[Arrays and Slices in Zig](https://blog.petehouston.com/posts/zig-arrays-slices) explains each example step by step.

- Previous: [Defer in Zig](../09-zig-defer)
- Next: [Strings in Zig](../11-zig-strings)
- All posts: [Learn Zig for Beginners](../README.md)
