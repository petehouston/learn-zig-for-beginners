# Conditionals in Zig

The code for the post [Conditionals in Zig](https://blog.petehouston.com/posts/zig-conditionals). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Make decisions in Zig with if, else and switch, use them as expressions, match ranges and lists, and jump between cases with a labeled switch.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/06-zig-conditionals
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### if and else, example 1

File: [`01-if-and-else.zig`](01-if-and-else.zig)

```bash
zig run 01-if-and-else.zig
```

Output:

```text
-5: freezing
12: cool
25: warm
```

### if and else, example 2

File: [`02-if-and-else-error.zig`](02-if-and-else-error.zig)

```bash
zig run 02-if-and-else-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-if-and-else-error.zig:3:9: error: expected type 'bool', found 'u32'
    if (items) {}
        ^~~~~
referenced by:
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
    callMainWithArgs [inlined]: /usr/local/zig/lib/std/start.zig:729:20
    posixCallMainAndExit: /usr/local/zig/lib/std/start.zig:681:38
    2 reference(s) hidden; use '-freference-trace=5' to see all references
```

### if as an expression

File: [`03-if-as-an-expression.zig`](03-if-as-an-expression.zig)

```bash
zig run 03-if-as-an-expression.zig
```

Output:

```text
1 file
fine: 60
```

### if with an optional or an error

File: [`04-if-with-an-optional-or-an-error.zig`](04-if-with-an-optional-or-an-error.zig)

```bash
zig run 04-if-with-an-optional-or-an-error.zig
```

Output:

```text
Mia is 34
no Tom here
failed: InvalidCharacter
```

### Choose with switch

File: [`05-choose-with-switch.zig`](05-choose-with-switch.zig)

```bash
zig run 05-choose-with-switch.zig
```

Output:

```text
Wednesday
weekend
no such day
```

### Ranges

File: [`06-ranges.zig`](06-ranges.zig)

```bash
zig run 06-ranges.zig
```

Output:

```text
A B F
letter digit space other
```

### Every value must be covered

File: [`07-every-value-must-be-covered-error.zig`](07-every-value-must-be-covered-error.zig)

```bash
zig run 07-every-value-must-be-covered-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
07-every-value-must-be-covered-error.zig:4:12: error: switch must handle all possibilities
    return switch (status) {
           ^~~~~~
07-every-value-must-be-covered-error.zig:1:43: note: unhandled enumeration value: 'returned'
const Status = enum { new, paid, shipped, returned };
                                          ^~~~~~~~
07-every-value-must-be-covered-error.zig:1:16: note: enum '07-every-value-must-be-covered-error.Status' declared here
const Status = enum { new, paid, shipped, returned };
               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

### Capture the value

File: [`08-capture-the-value.zig`](08-capture-the-value.zig)

```bash
zig run 08-capture-the-value.zig
```

Output:

```text
fine
moved (302)
your mistake, number 4
server trouble
what is 700?
```

### Return a value from a longer case

File: [`09-return-a-value-from-a-longer-case.zig`](09-return-a-value-from-a-longer-case.zig)

```bash
zig run 09-return-a-value-from-a-longer-case.zig
```

Output:

```text
0
96
350
```

### Jump to another case, example 1

File: [`10-jump-to-another-case.zig`](10-jump-to-another-case.zig)

```bash
zig run 10-jump-to-another-case.zig
```

Output:

```text
brew coffee
pour it
add sugar
enjoy
```

### Jump to another case, example 2

File: [`11-words.zig`](11-words.zig)

```bash
zig run 11-words.zig
```

Output:

```text
4
```

### Switch on text

File: [`12-switch-on-text.zig`](12-switch-on-text.zig)

```bash
zig run 12-switch-on-text.zig
```

Output:

```text
starting
running
unknown command 'dance'
```

### Decide at compile time

File: [`13-decide-at-compile-time.zig`](13-decide-at-compile-time.zig)

```bash
zig run 13-decide-at-compile-time.zig
```

Output:

```text
.config/demo.conf
```

### if or switch

File: [`14-if-or-switch.zig`](14-if-or-switch.zig)

```bash
zig run 14-if-or-switch.zig
```

Output:

```text
nothing to do
only multiples of 10
not enough money
here is 60, 40 left
```

## Read the post

[Conditionals in Zig](https://blog.petehouston.com/posts/zig-conditionals) explains each example step by step.

- Previous: [Operators in Zig](../05-zig-operators)
- Next: [Loops in Zig](../07-zig-loops)
- All posts: [Learn Zig for Beginners](../README.md)
