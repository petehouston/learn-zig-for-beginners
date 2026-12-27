# Modules in Zig

The code for the post [Modules in Zig](https://blog.petehouston.com/posts/zig-modules). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Split a Zig program into files with @import and pub, use a file as a struct, share a module between programs and find your way in the standard library.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/25-zig-modules
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

Each block of commands below starts in this folder.

## Run the examples

### Import another file

Files: [`01-import-another-file/greeting.zig`](01-import-another-file/greeting.zig), [`01-import-another-file/main.zig`](01-import-another-file/main.zig)

```bash
zig run 01-import-another-file/main.zig
```

Output:

```text
------------
Hello, Mia!
------------
------------
Hello, friend!
------------
```

### Public and private

Files: [`02-public-and-private-error/greeting.zig`](02-public-and-private-error/greeting.zig), [`02-public-and-private-error/main.zig`](02-public-and-private-error/main.zig)

```bash
zig run 02-public-and-private-error/main.zig
```

This one doesn't compile, on purpose. The error is:

```text
02-public-and-private-error/main.zig:4:13: error: 'line' is not marked 'pub'
    greeting.line();
    ~~~~~~~~^~~~~
02-public-and-private-error/greeting.zig:11:1: note: declared here
fn line() void {
^~~~~~~~~~~~~~
referenced by:
    callMain [inlined]: /usr/local/zig/lib/std/start.zig:788:64
    callMainWithArgs [inlined]: /usr/local/zig/lib/std/start.zig:729:20
    posixCallMainAndExit: /usr/local/zig/lib/std/start.zig:681:38
    2 reference(s) hidden; use '-freference-trace=5' to see all references
```

### Files in folders

Files: [`03-files-in-folders/shapes/circle.zig`](03-files-in-folders/shapes/circle.zig), [`03-files-in-folders/shapes/rectangle.zig`](03-files-in-folders/shapes/rectangle.zig), [`03-files-in-folders/math.zig`](03-files-in-folders/math.zig), [`03-files-in-folders/shapes.zig`](03-files-in-folders/shapes.zig), [`03-files-in-folders/main.zig`](03-files-in-folders/main.zig)

```bash
zig run 03-files-in-folders/main.zig
```

Output:

```text
12.57
6.00
```

### A file is a struct

Files: [`04-a-file-is-a-struct/Counter.zig`](04-a-file-is-a-struct/Counter.zig), [`04-a-file-is-a-struct/main.zig`](04-a-file-is-a-struct/main.zig)

```bash
zig run 04-a-file-is-a-struct/main.zig
```

Output:

```text
20
```

### Files may import each other

Files: [`05-files-may-import-each-other/teacher.zig`](05-files-may-import-each-other/teacher.zig), [`05-files-may-import-each-other/student.zig`](05-files-may-import-each-other/student.zig), [`05-files-may-import-each-other/main.zig`](05-files-may-import-each-other/main.zig)

```bash
zig run 05-files-may-import-each-other/main.zig
```

Output:

```text
Ms. Lind Ben
```

### Modules

Files: [`06-modules/geometry/root.zig`](06-modules/geometry/root.zig), [`06-modules/src/main.zig`](06-modules/src/main.zig), [`06-modules/build.zig`](06-modules/build.zig)

```bash
cd 06-modules
zig build run
zig run --dep geometry -Mroot=src/main.zig -Mgeometry=geometry/root.zig
```

Output:

```text
20
20
```

### The root file

File: [`07-the-root-file.zig`](07-the-root-file.zig)

```bash
zig run 07-the-root-file.zig
```

Output:

```text
warning: low battery
```

### Tests in several files

Files: [`08-tests-in-several-files/shapes/circle.zig`](08-tests-in-several-files/shapes/circle.zig), [`08-tests-in-several-files/shapes/rectangle.zig`](08-tests-in-several-files/shapes/rectangle.zig), [`08-tests-in-several-files/math.zig`](08-tests-in-several-files/math.zig), [`08-tests-in-several-files/shapes.zig`](08-tests-in-several-files/shapes.zig), [`08-tests-in-several-files/main.zig`](08-tests-in-several-files/main.zig)

```bash
zig test 08-tests-in-several-files/main.zig
```

Output:

```text
1/2 main.test_0...OK
2/2 main.test.square...OK
All 2 tests passed.
```

## Read the post

[Modules in Zig](https://blog.petehouston.com/posts/zig-modules) explains each example step by step.

- Previous: [Builtin Functions in Zig](../24-zig-builtin-functions)
- Next: [Threads in Zig](../26-zig-threads)
- All posts: [Learn Zig for Beginners](../README.md)
