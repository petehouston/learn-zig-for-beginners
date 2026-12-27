# Operators in Zig

The code for the post [Operators in Zig](https://blog.petehouston.com/posts/zig-operators). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

See every operator in Zig with examples, including arithmetic, comparison, logic, bitwise, wrapping and saturating math, and which one goes first.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/05-zig-operators
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Arithmetic, example 1

File: [`01-arithmetic.zig`](01-arithmetic.zig)

```bash
zig run 01-arithmetic.zig
```

Output:

```text
sum        35
difference 23
product    174
quotient   4
remainder  5
negated    -8
float      14.5
```

### Arithmetic, example 2

File: [`02-arithmetic-error.zig`](02-arithmetic-error.zig)

```bash
zig run 02-arithmetic-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-arithmetic-error.zig:2:21: error: incompatible types: 'u32' and 'i32'
    return position + step;
           ~~~~~~~~~^~~~~~
02-arithmetic-error.zig:2:12: note: type 'u32' here
```

### Assign and change

File: [`03-assign-and-change.zig`](03-assign-and-change.zig)

```bash
zig run 03-assign-and-change.zig
```

Output:

```text
3
```

### Compare values

File: [`04-compare-values.zig`](04-compare-values.zig)

```bash
zig run 04-compare-values.zig
```

Output:

```text
true false false
-1 is smaller: true
green: true
same text: true
```

### Combine conditions

File: [`05-combine-conditions.zig`](05-combine-conditions.zig)

```bash
zig run 05-combine-conditions.zig
```

Output:

```text
checking door
checking key
open
true
```

### Bits and shifts, example 1

File: [`06-bits-and-shifts.zig`](06-bits-and-shifts.zig)

```bash
zig run 06-bits-and-shifts.zig
```

Output:

```text
and  00001010
or   11001111
xor  11000101
not  00110101
left 01111000
right000001100
```

### Bits and shifts, example 2

File: [`07-bits-and-shifts.zig`](07-bits-and-shifts.zig)

```bash
zig run 07-bits-and-shifts.zig
```

Output:

```text
start   011
add     111
remove  101
toggle  100
delete allowed: true
```

### Bits and shifts, example 3

File: [`08-bits-and-shifts.zig`](08-bits-and-shifts.zig)

```bash
zig run 08-bits-and-shifts.zig
```

Output:

```text
1 1024
```

### Wrap around or stay at the limit

File: [`09-wrap-around-or-stay-at-the-limit.zig`](09-wrap-around-or-stay-at-the-limit.zig)

```bash
zig run 09-wrap-around-or-stay-at-the-limit.zig
```

Output:

```text
volume 255
stock 0
clock 0
hash 4161697315
```

### Join arrays with ++

File: [`10-join-arrays-with-plus-plus.zig`](10-join-arrays-with-plus-plus.zig)

```bash
zig run 10-join-arrays-with-plus-plus.zig
```

Output:

```text
/home/sam/.config
{ 1, 2, 3, 4, 5, 6, 7 } has 7 days
------------
```

### Check whether math fits

File: [`11-check-whether-math-fits.zig`](11-check-whether-math-fits.zig)

```bash
zig run 11-check-whether-math-fits.zig
```

Output:

```text
1000
error.Overflow
value 4, overflow 1
```

### Operators for optionals, errors and pointers

File: [`12-operators-for-optionals-errors-and-pointers.zig`](12-operators-for-optionals-errors-and-pointers.zig)

```bash
zig run 12-operators-for-optionals-errors-and-pointers.zig
```

Output:

```text
no nickname
0
41
7
```

### Which operator goes first

File: [`13-which-operator-goes-first.zig`](13-which-operator-goes-first.zig)

```bash
zig run 13-which-operator-goes-first.zig
```

Output:

```text
14
20
16
true
10
```

## Read the post

[Operators in Zig](https://blog.petehouston.com/posts/zig-operators) explains each example step by step.

- Previous: [Numbers in Zig](../04-zig-numbers)
- Next: [Conditionals in Zig](../06-zig-conditionals)
- All posts: [Learn Zig for Beginners](../README.md)
