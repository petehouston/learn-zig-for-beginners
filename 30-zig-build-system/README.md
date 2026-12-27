# How to Use the Zig Build System

The code for the post [How to Use the Zig Build System](https://blog.petehouston.com/posts/zig-build-system). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Write a build.zig file, add steps, options and tests, choose an optimization mode, and build a library together with a program that uses it.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/30-zig-build-system
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

Each block of commands below starts in this folder.

## Run the examples

### The smallest build file

Files: [`01-the-smallest-build-file/src/main.zig`](01-the-smallest-build-file/src/main.zig), [`01-the-smallest-build-file/build.zig`](01-the-smallest-build-file/build.zig)

```bash
cd 01-the-smallest-build-file
zig build
./zig-out/bin/hello
```

Output:

```text
hello from the build
```

### A build file for daily use

Files: [`02-a-build-file-for-daily-use/src/main.zig`](02-a-build-file-for-daily-use/src/main.zig), [`02-a-build-file-for-daily-use/build.zig`](02-a-build-file-for-daily-use/build.zig)

```bash
cd 02-a-build-file-for-daily-use
zig build
zig build run -- Mia
zig build test --summary all
```

Output:

```text
hello Mia
Build Summary: 3/3 steps succeeded; 1/1 tests passed
test success
+- run test 1 pass (1 total) 9ms MaxRSS:4M
   +- compile test debug native success 705ms MaxRSS:137M
```

### Your own options

Files: [`03-your-own-options/src/main.zig`](03-your-own-options/src/main.zig), [`03-your-own-options/build.zig`](03-your-own-options/build.zig)

```bash
cd 03-your-own-options
zig build run
zig build run -Dgreeting=hi -Dloud
```

Output:

```text
hello world
HI world
```

### Build a library

Files: [`04-build-a-library/src/temperature.zig`](04-build-a-library/src/temperature.zig), [`04-build-a-library/src/main.zig`](04-build-a-library/src/main.zig), [`04-build-a-library/build.zig`](04-build-a-library/build.zig)

```bash
cd 04-build-a-library
zig build
zig build run
find zig-out -type f
```

Output:

```text
68
zig-out/bin/convert
zig-out/lib/libtemperature.a
```

## Read the post

[How to Use the Zig Build System](https://blog.petehouston.com/posts/zig-build-system) explains each example step by step.

- Previous: [Runtime Safety in Zig](../29-zig-runtime-safety)
- Next: [How to Manage Packages in Zig](../31-zig-packages)
- All posts: [Learn Zig for Beginners](../README.md)
