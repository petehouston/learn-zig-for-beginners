# Numbers in Zig

The code for the post [Numbers in Zig](https://blog.petehouston.com/posts/zig-numbers). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Work with integers and floats in Zig, from sizes and literals to overflow, division, rounding, math functions and printing numbers.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/04-zig-numbers
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Integer types

File: [`01-integer-types.zig`](01-integer-types.zig)

```bash
zig run 01-integer-types.zig
```

Output:

```text
u8   0 to 255
i8   -128 to 127
u16  0 to 65535
i32  -2147483648 to 2147483647
u32  0 to 4294967295
i64  -9223372036854775808 to 9223372036854775807
u64  0 to 18446744073709551615
u3   0 to 7
```

### Write numbers in the source, example 1

File: [`02-write-numbers-in-the-source.zig`](02-write-numbers-in-the-source.zig)

```bash
zig run 02-write-numbers-in-the-source.zig
```

Output:

```text
8100000000
16746496
493
161
122
6.022e23
0.0015
```

### Write numbers in the source, example 2

File: [`03-write-numbers-in-the-source-error.zig`](03-write-numbers-in-the-source-error.zig)

```bash
zig run 03-write-numbers-in-the-source-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
03-write-numbers-in-the-source-error.zig:2:23: error: type 'u8' cannot represent integer value '300'
    const level: u8 = 300;
                      ^~~
```

### What happens on overflow, example 1

File: [`04-what-happens-on-overflow-panic.zig`](04-what-happens-on-overflow-panic.zig)

```bash
zig run 04-what-happens-on-overflow-panic.zig
```

This one crashes on purpose:

```text
thread 1883 panic: integer overflow
/home/petehouston/learn-zig-for-beginners/04-zig-numbers/04-what-happens-on-overflow-panic.zig:6:15: 0x11e95f0 in main (04-what-happens-on-overflow-panic.zig)
        level += 1;
              ^
```

### What happens on overflow, example 2

File: [`05-what-happens-on-overflow.zig`](05-what-happens-on-overflow.zig)

```bash
zig run 05-what-happens-on-overflow.zig
```

Output:

```text
wrap around   4
stay at max   255
sum 4, overflow bit 1
failed with Overflow
in a wider type 260
```

### Divide integers, example 1

File: [`06-divide-integers.zig`](06-divide-integers.zig)

```bash
zig run 06-divide-integers.zig
```

Output:

```text
3 each, 2 left
trunc -3, rem -1
floor -4, mod 1
ceil  -3
exact 4
```

### Divide integers, example 2

File: [`07-divide-integers-error.zig`](07-divide-integers-error.zig)

```bash
zig run 07-divide-integers-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
07-divide-integers-error.zig:2:14: error: division with 'i32' and 'comptime_int': signed integers must use @divTrunc, @divFloor, @divCeil, or @divExact
    return n / 2;
           ~~^~~
```

### Floats, example 1

File: [`08-floats.zig`](08-floats.zig)

```bash
zig run 08-floats.zig
```

Output:

```text
0.30000000000000004
equal to 0.3: false
close to 0.3: true
0.33333334
0.3333333333333333
```

### Floats, example 2

File: [`09-floats.zig`](09-floats.zig)

```bash
zig run 09-floats.zig
```

Output:

```text
inf -inf -nan
nan equals itself: false
isNan: true
isInf: true
```

### Round a float

File: [`10-round-a-float.zig`](10-round-a-float.zig)

```bash
zig run 10-round-a-float.zig
```

Output:

```text
 value  round  floor   ceil  trunc
   2.4      2      2      3      2
   2.5      3      2      3      2
  -2.5     -3     -3     -2     -2
  -2.6     -3     -3     -2     -2
19.99
1999
```

### Math functions

File: [`11-math-functions.zig`](11-math-functions.zig)

```bash
zig run 11-math-functions.zig
```

Output:

```text
abs    12
min    2
max    9
clamp  100
sqrt   1.4142135623730951
isqrt  5
pow    1.6288946267774416
powi   243
sin    0.5000
ln     2.3026
log10  3
gcd    12
degree 3.1416
```

### Bits

File: [`12-bits.zig`](12-bits.zig)

```bash
zig run 12-bits.zig
```

Output:

```text
ones            3
leading zeros   2
trailing zeros  2
reversed        00110100
power of two    true
bytes swapped   44332211
```

### Print numbers

File: [`13-print-numbers.zig`](13-print-numbers.zig)

```bash
zig run 13-print-numbers.zig
```

Output:

```text
[42] [   42] [00042] [42   ]
[2a] [002a] [52] [00101010]
[1234.5678] [1234.6] [1235] [1.2345678e3]
[1.57MB] [1.50MiB]
[7] [   +7] [   -7]
```

### A loan calculator

File: [`14-loan.zig`](14-loan.zig)

```bash
zig run 14-loan.zig
```

Output:

```text
loan       12000.00
payment      531.85
interest     764.40
```

## Read the post

[Numbers in Zig](https://blog.petehouston.com/posts/zig-numbers) explains each example step by step.

- Previous: [Variables and Data Types in Zig](../03-zig-variables-data-types)
- Next: [Operators in Zig](../05-zig-operators)
- All posts: [Learn Zig for Beginners](../README.md)
