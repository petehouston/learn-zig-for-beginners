# How to Build a Zig Program for Another Platform

The code for the post [How to Build a Zig Program for Another Platform](https://blog.petehouston.com/posts/zig-cross-compile). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Cross compile a Zig program for Windows, macOS, Linux or ARM with one option, pick the right target name, and handle platform differences in code.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/32-zig-cross-compile
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

Each block of commands below starts in this folder.

## Run the examples

### Build for Windows

File: [`01-where.zig`](01-where.zig)

```bash
zig run 01-where.zig
zig build-exe 01-where.zig -target x86_64-windows
file 01-where.exe
```

Output:

```text
linux on x86_64
01-where.exe: PE32+ executable (console) x86-64, for MS Windows, 7 sections
```

### With the build system: one platform

Files: [`02-build-for-one-platform/main.zig`](02-build-for-one-platform/main.zig), [`02-build-for-one-platform/build.zig`](02-build-for-one-platform/build.zig)

```bash
cd 02-build-for-one-platform
zig build -Dtarget=aarch64-linux --release=safe
file zig-out/bin/where
```

Output:

```text
zig-out/bin/where: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked
```

### With the build system: every platform at once

Files: [`03-build-for-every-platform/main.zig`](03-build-for-every-platform/main.zig), [`03-build-for-every-platform/build.zig`](03-build-for-every-platform/build.zig)

```bash
cd 03-build-for-every-platform
zig build
find zig-out -type f
```

Output:

```text
zig-out/aarch64-linux-musl/where
zig-out/aarch64-macos/where
zig-out/x86_64-linux-musl/where
zig-out/x86_64-windows/where.exe
```

### Check the platform in your code

File: [`04-check-the-platform.zig`](04-check-the-platform.zig)

```bash
zig run 04-check-the-platform.zig
```

Output:

```text
HOME clear
paths use '/'
64 bits
```

### Programs that use C

File: [`05-cprint.zig`](05-cprint.zig)

```bash
zig build-exe 05-cprint.zig -lc -target aarch64-linux-musl
file 05-cprint
```

Output:

```text
05-cprint: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked
```

## Read the post

[How to Build a Zig Program for Another Platform](https://blog.petehouston.com/posts/zig-cross-compile) explains each example step by step.

- Previous: [How to Manage Packages in Zig](../31-zig-packages)
- Next: [How to Write Unit Tests in Zig](../33-zig-unit-tests)
- All posts: [Learn Zig for Beginners](../README.md)
