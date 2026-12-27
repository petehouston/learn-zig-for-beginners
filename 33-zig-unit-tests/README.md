# How to Write Unit Tests in Zig

The code for the post [How to Write Unit Tests in Zig](https://blog.petehouston.com/posts/zig-unit-tests). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Write test blocks next to your Zig code, compare values with std.testing, find leaks, skip and filter tests, and let the fuzzer try random input.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/33-zig-unit-tests
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Your first test

File: [`01-price.zig`](01-price.zig)

```bash
zig test 01-price.zig
```

Output:

```text
1/2 01-price.test.ten percent off...OK
2/2 01-price.test.no discount...OK
All 2 tests passed.
```

### When a test fails

File: [`02-price.zig`](02-price.zig)

```bash
zig test 02-price.zig
```

This test fails on purpose:

```text
1/1 02-price.test.ten percent off...expected 180, found 190
FAIL (TestExpectedEqual)
/usr/local/zig/lib/std/testing.zig:93:17: 0x1254a84 in expectEqualInner__func_962 (std.zig)
                return error.TestExpectedEqual;
                ^
/usr/local/zig/lib/std/testing.zig:57:5: 0x1254b0b in expectEqual (02-price.zig)
    return expectEqualInner(T, expected, actual);
    ^
/home/petehouston/learn-zig-for-beginners/33-zig-unit-tests/02-price.zig:8:5: 0x1254b52 in test.ten percent off (02-price.zig)
    try std.testing.expectEqual(180, withDiscount(200, 10));
```

### The tools in std.testing, example 1

File: [`03-text.zig`](03-text.zig)

```bash
zig test 03-text.zig
```

Output:

```text
1/4 03-text.test.first letter...OK
2/4 03-text.test.slices...OK
3/4 03-text.test.structs...OK
4/4 03-text.test.floats...OK
All 4 tests passed.
```

### The tools in std.testing, example 2

File: [`04-text.zig`](04-text.zig)

```bash
zig test 04-text.zig
```

This test fails on purpose:

```text
1/1 04-text.test.greeting...
====== expected this output: =========
Good morning, Mia␃

======== instead found this: =========
Good evening, Mia␃

======================================
First difference occurs on line 1:
expected:
Good morning, Mia
     ^ ('\x6d')
found:
Good evening, Mia
     ^ ('\x65')
FAIL (TestExpectedEqual)
```

### Name tests after functions

File: [`05-clock.zig`](05-clock.zig)

```bash
zig test 05-clock.zig
```

Output:

```text
1/1 05-clock.decltest.clock...OK
All 1 tests passed.
```

### Find memory leaks

File: [`06-join.zig`](06-join.zig)

```bash
zig test 06-join.zig
```

Output:

```text
1/1 06-join.decltest.fullName...OK
All 1 tests passed.
```

### Many cases in one test

File: [`07-year.zig`](07-year.zig)

```bash
zig test 07-year.zig
```

Output:

```text
1/1 07-year.decltest.isLeapYear...OK
All 1 tests passed.
```

### Skip a test

File: [`08-skip.zig`](08-skip.zig)

```bash
zig test 08-skip.zig
```

Output:

```text
1/2 08-skip.test.drive letters...SKIP
2/2 08-skip.test.always...OK
1 passed; 1 skipped; 0 failed.
```

### Files and tasks in tests

File: [`09-notes.zig`](09-notes.zig)

```bash
zig test 09-notes.zig
```

Output:

```text
1/1 09-notes.decltest.saveNote...OK
All 1 tests passed.
```

### Let the computer invent the input

File: [`10-rle.zig`](10-rle.zig)

```bash
zig test 10-rle.zig
```

Output:

```text
1/1 10-rle.test.compress and expand...OK
All 1 tests passed.
1 fuzz tests found.
```

## Read the post

[How to Write Unit Tests in Zig](https://blog.petehouston.com/posts/zig-unit-tests) explains each example step by step.

- Previous: [How to Build a Zig Program for Another Platform](../32-zig-cross-compile)
- Next: [How to Debug a Zig Program](../34-debug-zig-program)
- All posts: [Learn Zig for Beginners](../README.md)
