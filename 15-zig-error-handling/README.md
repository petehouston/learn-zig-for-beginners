# Error Handling in Zig

The code for the post [Error Handling in Zig](https://blog.petehouston.com/posts/zig-error-handling). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Return errors from Zig functions, pass them on with try, handle them one by one with catch and switch, and read an error return trace.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/15-zig-error-handling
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
result 5
safe 0
```

### Error sets, example 1

File: [`02-error-sets.zig`](02-error-sets.zig)

```bash
zig run 02-error-sets.zig
```

Output:

```text
8
error.OutOfStock
error.CardDeclined
```

### Error sets, example 2

File: [`03-error-sets.zig`](03-error-sets.zig)

```bash
zig run 03-error-sets.zig
```

Output:

```text
NotFound
BadFormat
```

### Pass it on with try

File: [`04-pass-it-on-with-try.zig`](04-pass-it-on-with-try.zig)

```bash
zig run 04-pass-it-on-with-try.zig
```

Output:

```text
35
error.InvalidCharacter
error.Overflow
error.TooOld
```

### Handle it with catch, example 1

File: [`05-handle-it-with-catch.zig`](05-handle-it-with-catch.zig)

```bash
zig run 05-handle-it-with-catch.zig
```

Output:

```text
1 copy
sum 12
using the default size, Overflow
size 64
```

### Handle it with catch, example 2

File: [`06-handle-it-with-catch-error.zig`](06-handle-it-with-catch-error.zig)

```bash
zig run 06-handle-it-with-catch-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
06-handle-it-with-catch-error.zig:8:9: error: error union of type '@typeInfo(@typeInfo(@TypeOf(06-handle-it-with-catch-error.save)).@"fn".return_type.?).error_union.error_set!void' is ignored
    save();
    ~~~~^~
06-handle-it-with-catch-error.zig:8:9: note: consider using 'try', 'catch', or 'if'
```

### React to each error, example 1

File: [`07-react-to-each-error.zig`](07-react-to-each-error.zig)

```bash
zig run 07-react-to-each-error.zig
```

Output:

```text
12 is fine
'1o0' is not a number
4000 is too large, the limit is 255
```

### React to each error, example 2

File: [`08-react-to-each-error.zig`](08-react-to-each-error.zig)

```bash
zig run 08-react-to-each-error.zig
```

Output:

```text
color = auto
```

### Errors in if and while

File: [`09-errors-in-if-and-while.zig`](09-errors-in-if-and-while.zig)

```bash
zig run 09-errors-in-if-and-while.zig
```

Output:

```text
15% left
5% left
BatteryEmpty
```

### Clean up after an error

File: [`10-clean-up-after-an-error.zig`](10-clean-up-after-an-error.zig)

```bash
zig run 10-clean-up-after-an-error.zig
```

Output:

```text
connect
create draft
publish
disconnect
--
connect
create draft
delete draft
disconnect
FileDamaged
```

### Where did the error come from

File: [`11-where-did-the-error-come-from.zig`](11-where-did-the-error-come-from.zig)

```bash
zig run 11-where-did-the-error-come-from.zig
```

Output:

```text
21 degrees
error: SensorSilent
/home/petehouston/learn-zig-for-beginners/15-zig-error-handling/11-where-did-the-error-come-from.zig:4:24: 0x11e994e in readTemperature (11-where-did-the-error-come-from.zig)
    if (text.len == 0) return error.SensorSilent;
                       ^
/home/petehouston/learn-zig-for-beginners/15-zig-error-handling/11-where-did-the-error-come-from.zig:9:21: 0x11e9a44 in checkRoom (11-where-did-the-error-come-from.zig)
    const degrees = try readTemperature(text);
                    ^
/home/petehouston/learn-zig-for-beginners/15-zig-error-handling/11-where-did-the-error-come-from.zig:15:5: 0x11e9b64 in main (11-where-did-the-error-come-from.zig)
    try checkRoom("");
    ^
```

### Give more details

File: [`12-give-more-details.zig`](12-give-more-details.zig)

```bash
zig run 12-give-more-details.zig
```

Output:

```text
line 3: '3O' (InvalidCharacter)
```

### Test the errors too

File: [`13-test-the-errors-too.zig`](13-test-the-errors-too.zig)

```bash
zig test 13-test-the-errors-too.zig
```

Output:

```text
1/2 13-test-the-errors-too.test.a valid port...OK
2/2 13-test-the-errors-too.test.bad ports are refused...OK
All 2 tests passed.
```

## Read the post

[Error Handling in Zig](https://blog.petehouston.com/posts/zig-error-handling) explains each example step by step.

- Previous: [Optionals in Zig](../14-zig-optionals)
- Next: [Type Conversion in Zig](../16-zig-type-conversion)
- All posts: [Learn Zig for Beginners](../README.md)
