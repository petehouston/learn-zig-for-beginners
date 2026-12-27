# Optionals in Zig

The code for the post [Optionals in Zig](https://blog.petehouston.com/posts/zig-optionals). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Say that a value may be missing with a Zig optional, unwrap it safely with if, while and orelse, and know when .? and optional pointers make sense.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/14-zig-optionals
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
null
Rose
34
```

### You can't forget the check

File: [`02-you-cant-forget-the-check-error.zig`](02-you-cant-forget-the-check-error.zig)

```bash
zig run 02-you-cant-forget-the-check-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-you-cant-forget-the-check-error.zig:3:27: error: invalid operands to binary expression: 'optional' and 'comptime_int'
    const next_year = age + 1;
                      ~~~~^~~
```

### Unwrap with if, example 1

File: [`03-unwrap-with-if.zig`](03-unwrap-with-if.zig)

```bash
zig run 03-unwrap-with-if.zig
```

Output:

```text
Mia: 5550142, 7 digits
Tom: no phone
```

### Unwrap with if, example 2

File: [`04-unwrap-with-if.zig`](04-unwrap-with-if.zig)

```bash
zig run 04-unwrap-with-if.zig
```

Output:

```text
no winner yet
```

### Supply a default with orelse, example 1

File: [`05-supply-a-default-with-orelse.zig`](05-supply-a-default-with-orelse.zig)

```bash
zig run 05-supply-a-default-with-orelse.zig
```

Output:

```text
25
8080
443
```

### Supply a default with orelse, example 2

File: [`06-supply-a-default-with-orelse.zig`](06-supply-a-default-with-orelse.zig)

```bash
zig run 06-supply-a-default-with-orelse.zig
```

Output:

```text
open
null
nobody there
hi Ana
```

### Insist on a value

File: [`07-insist-on-a-value-panic.zig`](07-insist-on-a-value-panic.zig)

```bash
zig run 07-insist-on-a-value-panic.zig
```

This one crashes on purpose:

```text
1
thread 4542 panic: attempt to use null value
/home/petehouston/learn-zig-for-beginners/14-zig-optionals/07-insist-on-a-value-panic.zig:8:59: 0x11e962e in main (07-insist-on-a-value-panic.zig)
    const missing = std.mem.findScalar(u8, colors[0], 'x').?;
                                                          ^
```

### Change the value inside

File: [`08-change-the-value-inside.zig`](08-change-the-value-inside.zig)

```bash
zig run 08-change-the-value-inside.zig
```

Output:

```text
2
null
```

### Loop until null

File: [`09-loop-until-null.zig`](09-loop-until-null.zig)

```bash
zig run 09-loop-until-null.zig
```

Output:

```text
4 3 2 1
```

### Optional fields and parameters

File: [`10-optional-fields-and-parameters.zig`](10-optional-fields-and-parameters.zig)

```bash
zig run 10-optional-fields-and-parameters.zig
```

Output:

```text
5 20 
5 20 90
```

### Optional pointers

File: [`11-optional-pointers.zig`](11-optional-pointers.zig)

```bash
zig run 11-optional-pointers.zig
```

Output:

```text
Airport
Market
Harbor
8 and 8 bytes
4 and 8 bytes
```

### Optionals and errors

File: [`12-optionals-and-errors.zig`](12-optionals-and-errors.zig)

```bash
zig run 12-optionals-and-errors.zig
```

Output:

```text
80
null
bad volume: InvalidCharacter
```

### Two optionals at once

File: [`13-two-optionals-at-once.zig`](13-two-optionals-at-once.zig)

```bash
zig run 13-two-optionals-at-once.zig
```

Output:

```text
80 wide, 24 high
'80' is not a size
'80xtall' is not a size
```

### Optional booleans and nested optionals

File: [`14-optional-booleans-and-nested-optionals.zig`](14-optional-booleans-and-nested-optionals.zig)

```bash
zig run 14-optional-booleans-and-nested-optionals.zig
```

Output:

```text
subscribed
declined
not asked yet
false
```

## Read the post

[Optionals in Zig](https://blog.petehouston.com/posts/zig-optionals) explains each example step by step.

- Previous: [Enums and Unions in Zig](../13-zig-enums-unions)
- Next: [Error Handling in Zig](../15-zig-error-handling)
- All posts: [Learn Zig for Beginners](../README.md)
