# Type Conversion in Zig

The code for the post [Type Conversion in Zig](https://blog.petehouston.com/posts/zig-type-conversion). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Convert between types in Zig with safe coercion and explicit casts, narrow numbers without surprises, and turn text into numbers and back again.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/16-zig-type-conversion
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Coercion, example 1

File: [`01-coercion.zig`](01-coercion.zig)

```bash
zig run 01-coercion.zig
```

Output:

```text
200
200
200
0.5
1000 1000
```

### Coercion, example 2

File: [`02-coercion.zig`](02-coercion.zig)

```bash
zig run 02-coercion.zig
```

Output:

```text
3
7 42
blue red
2
```

### When two types meet

File: [`03-when-two-types-meet.zig`](03-when-two-types-meet.zig)

```bash
zig run 03-when-two-types-meet.zig
```

Output:

```text
u32 5010
?u32
i32
```

### State a type with @as

File: [`04-state-a-type-with-as.zig`](04-state-a-type-with-as.zig)

```bash
zig run 04-state-a-type-with-as.zig
```

Output:

```text
1048576 0.3333
```

### Between integers, example 1

File: [`05-between-integers.zig`](05-between-integers.zig)

```bash
zig run 05-between-integers.zig
```

Output:

```text
180
25
```

### Between integers, example 2

File: [`06-between-integers-panic.zig`](06-between-integers-panic.zig)

```bash
zig run 06-between-integers-panic.zig
```

This one crashes on purpose:

```text
thread 4907 panic: integer does not fit in destination type
/home/petehouston/learn-zig-for-beginners/16-zig-type-conversion/06-between-integers-panic.zig:6:25: 0x11e960e in main (06-between-integers-panic.zig)
    const percent: u8 = @intCast(total);
                        ^
```

### Between integers, example 3

File: [`07-between-integers.zig`](07-between-integers.zig)

```bash
zig run 07-between-integers.zig
```

Output:

```text
80 fits
-5 does not fit
900 does not fit
255
```

### Between integers, example 4

File: [`08-between-integers.zig`](08-between-integers.zig)

```bash
zig run 08-between-integers.zig
```

Output:

```text
58 123 213
3a7bd5
```

### Between integers, example 5

File: [`09-between-integers.zig`](09-between-integers.zig)

```bash
zig run 09-between-integers.zig
```

Output:

```text
150
```

### Between integers and floats

File: [`10-between-integers-and-floats.zig`](10-between-integers-and-floats.zig)

```bash
zig run 10-between-integers-and-floats.zig
```

Output:

```text
3.5
3 4 4
0.10000000149011612
```

### Same bits, other type

File: [`11-same-bits-other-type.zig`](11-same-bits-other-type.zig)

```bash
zig run 11-same-bits-other-type.zig
```

Output:

```text
255
0x3f800000
1020304 4030201
```

### Booleans, characters and enums

File: [`12-booleans-characters-and-enums.zig`](12-booleans-characters-and-enums.zig)

```bash
zig run 12-booleans-characters-and-enums.zig
```

Output:

```text
3 votes
55 7
5
high
```

### From text to numbers

File: [`13-from-text-to-numbers.zig`](13-from-text-to-numbers.zig)

```bash
zig run 13-from-text-to-numbers.zig
```

Output:

```text
-250
1000
255
5
3.25
1500
'12kg': InvalidCharacter
'': InvalidCharacter
' 5': InvalidCharacter
'300': Overflow
```

### From numbers to text

File: [`14-from-numbers-to-text.zig`](14-from-numbers-to-text.zig)

```bash
zig run 14-from-numbers-to-text.zig
```

Output:

```text
1984 has 4 digits
1984 0000beef
room-12
v2.5
```

### Convert your own types

File: [`15-convert-your-own-types.zig`](15-convert-your-own-types.zig)

```bash
zig run 15-convert-your-own-types.zig
```

Output:

```text
765 minutes, 12.75 hours
NoSuchTime
```

## Read the post

[Type Conversion in Zig](https://blog.petehouston.com/posts/zig-type-conversion) explains each example step by step.

- Previous: [Error Handling in Zig](../15-zig-error-handling)
- Next: [Pointers in Zig](../17-zig-pointers)
- All posts: [Learn Zig for Beginners](../README.md)
