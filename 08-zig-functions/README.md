# Functions in Zig

The code for the post [Functions in Zig](https://blog.petehouston.com/posts/zig-functions). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Write functions in Zig with parameters and return values, make them public or inline, use recursion, and pass one function to another as a pointer.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/08-zig-functions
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
kitchen: 12
hall: 12
```

### Return values, example 1

File: [`02-return-values.zig`](02-return-values.zig)

```bash
zig run 02-return-values.zig
```

Output:

```text
*****
```

### Return values, example 2

File: [`03-return-values-error.zig`](03-return-values-error.zig)

```bash
zig run 03-return-values-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
03-return-values-error.zig:1:17: error: function with non-void return type 'i32' implicitly returns
fn sign(n: i32) i32 {
                ^~~
03-return-values-error.zig:4:1: note: control flow reaches end of body here
}
^
```

### Return several values

File: [`04-return-several-values.zig`](04-return-several-values.zig)

```bash
zig run 04-return-several-values.zig
```

Output:

```text
from 9 to 22
4 rest 3
```

### Functions that can fail

File: [`05-functions-that-can-fail.zig`](05-functions-that-can-fail.zig)

```bash
zig run 05-functions-that-can-fail.zig
```

Output:

```text
average 2
negative -1
failed: EmptyList
```

### When a call doesn't fit

File: [`06-when-a-call-doesnt-fit-error.zig`](06-when-a-call-doesnt-fit-error.zig)

```bash
zig run 06-when-a-call-doesnt-fit-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
06-when-a-call-doesnt-fit-error.zig:7:25: error: expected type 'u32', found '[]const u8'
    _ = ticketPrice(30, zone);
                        ^~~~
06-when-a-call-doesnt-fit-error.zig:1:32: note: parameter type declared here
fn ticketPrice(age: u32, zone: u32) u32 {
                               ^~~
referenced by:
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
    callMainWithArgs [inlined]: /usr/local/zig/lib/std/start.zig:729:20
    posixCallMainAndExit: /usr/local/zig/lib/std/start.zig:681:38
    2 reference(s) hidden; use '-freference-trace=5' to see all references
```

### Parameters are constants, example 1

File: [`07-parameters-are-constants-error.zig`](07-parameters-are-constants-error.zig)

```bash
zig run 07-parameters-are-constants-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
07-parameters-are-constants-error.zig:2:5: error: cannot assign to constant
    n *= 2;
    ^
```

### Parameters are constants, example 2

File: [`08-parameters-are-constants.zig`](08-parameters-are-constants.zig)

```bash
zig run 08-parameters-are-constants.zig
```

Output:

```text
3 2 1 go
70 15
```

### No default values

File: [`09-no-default-values.zig`](09-no-default-values.zig)

```bash
zig run 09-no-default-values.zig
```

Output:

```text
########## 
########## Menu
---- Small
```

### Make a function public

Files: [`10-make-a-function-public/math.zig`](10-make-a-function-public/math.zig), [`10-make-a-function-public/main.zig`](10-make-a-function-public/main.zig)

```bash
zig run 10-make-a-function-public/main.zig
```

Output:

```text
144
```

### Recursion

File: [`11-recursion.zig`](11-recursion.zig)

```bash
zig run 11-recursion.zig
```

Output:

```text
3628800
largest disc: A to C
7 moves
```

### Pass a function to a function, example 1

File: [`12-pass-a-function-to-a-function.zig`](12-pass-a-function-to-a-function.zig)

```bash
zig run 12-pass-a-function-to-a-function.zig
```

Output:

```text
even 3
large 2
```

### Pass a function to a function, example 2

File: [`13-pass-a-function-to-a-function.zig`](13-pass-a-function-to-a-function.zig)

```bash
zig run 13-pass-a-function-to-a-function.zig
```

Output:

```text
add: 13
subtract: 5
```

### Pass a function to a function, example 3

File: [`14-pass-a-function-to-a-function.zig`](14-pass-a-function-to-a-function.zig)

```bash
zig run 14-pass-a-function-to-a-function.zig
```

Output:

```text
fig apple banana
```

### Parameters of any type

File: [`15-parameters-of-any-type.zig`](15-parameters-of-any-type.zig)

```bash
zig run 15-parameters-of-any-type.zig
```

Output:

```text
42
2.5
```

### Inline functions

File: [`16-inline-functions.zig`](16-inline-functions.zig)

```bash
zig run 16-inline-functions.zig
```

Output:

```text
2048 bytes
```

### Values that must be known early

File: [`17-values-that-must-be-known-early.zig`](17-values-that-must-be-known-early.zig)

```bash
zig run 17-values-that-must-be-known-early.zig
```

Output:

```text
====================
!!!
```

## Read the post

[Functions in Zig](https://blog.petehouston.com/posts/zig-functions) explains each example step by step.

- Previous: [Loops in Zig](../07-zig-loops)
- Next: [Defer in Zig](../09-zig-defer)
- All posts: [Learn Zig for Beginners](../README.md)
