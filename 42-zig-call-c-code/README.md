# How to Call C Code in Zig

The code for the post [How to Call C Code in Zig](https://blog.petehouston.com/posts/zig-call-c-code). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Call C functions from Zig, translate a C header with the translate-c package, link a library such as SQLite, and export Zig functions to C.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/42-zig-call-c-code
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

Each block of commands below starts in this folder.

## Run the examples

### Declare a function by hand

File: [`01-declare-by-hand.zig`](01-declare-by-hand.zig)

```bash
zig run 01-declare-by-hand.zig -lc
```

Output:

```text
12
5
```

### Strings in both directions

File: [`02-strings.zig`](02-strings.zig)

```bash
zig run 02-strings.zig
```

Output:

```text
report 6
```

### Compile C files with your program

Files: [`03-c-files/stats.h`](03-c-files/stats.h), [`03-c-files/stats.c`](03-c-files/stats.c), [`03-c-files/use_stats.zig`](03-c-files/use_stats.zig)

```bash
cd 03-c-files
zig run use_stats.zig stats.c -lc
```

Output:

```text
average 7, largest 11
NoValues
```

### Translate a header on the command line

```bash
cd 03-c-files
zig translate-c stats.h | grep -A 4 -E "Stats = |fn stats"
```

Output:

```text
pub const Stats = extern struct {
    average: f64 = 0,
    largest: c_int = 0,
};
pub extern fn stats_calculate(values: [*c]const c_int, count: c_int, result: [*c]Stats) c_int;
```

### Translate a header in a project

Files: [`05-translate-a-header/build.zig`](05-translate-a-header/build.zig), [`05-translate-a-header/build.zig.zon`](05-translate-a-header/build.zig.zon), [`05-translate-a-header/src/main.zig`](05-translate-a-header/src/main.zig), [`05-translate-a-header/c/stats.h`](05-translate-a-header/c/stats.h), [`05-translate-a-header/c/stats.c`](05-translate-a-header/c/stats.c)

The first command downloads the package `translate-c` and adds it to `build.zig.zon`.

```bash
cd 05-translate-a-header
zig fetch --save git+https://codeberg.org/ziglang/translate-c#zig-0.17.x
zig build run
```

Output:

```text
average 7, largest 11
```

### Use an installed library

Files: [`06-sqlite/db.zig`](06-sqlite/db.zig), [`06-sqlite/db.h`](06-sqlite/db.h)

You need the SQLite library with its header: `libsqlite3-dev` on Debian and Ubuntu, `brew install sqlite` on macOS.

```bash
cd 06-sqlite
zig translate-c db.h -lc > sqlite.zig
zig run db.zig -lsqlite3 -lc
```

Output:

```text
Dracula (1897)
Ulysses (1922)
sqlite: near "nothing": syntax error
```

### Functions that call back

File: [`07-sort.zig`](07-sort.zig)

```bash
zig run 07-sort.zig -lc
```

Output:

```text
{ -3, 4, 9 }
```

### Call Zig from C

Files: [`08-call-zig-from-c/textlib.zig`](08-call-zig-from-c/textlib.zig), [`08-call-zig-from-c/main.c`](08-call-zig-from-c/main.c)

```bash
cd 08-call-zig-from-c
zig build-lib textlib.zig -O safe
zig cc main.c libtextlib.a -o words
./words
```

Output:

```text
3
-1
```

## Read the post

[How to Call C Code in Zig](https://blog.petehouston.com/posts/zig-call-c-code) explains each example step by step.

- Previous: [How to Work With Dates and Times in Zig](../41-zig-dates-times)
- Next: [How to Compile Zig to WebAssembly](../43-zig-webassembly)
- All posts: [Learn Zig for Beginners](../README.md)
