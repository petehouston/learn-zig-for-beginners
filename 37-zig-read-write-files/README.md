# How to Read and Write Files in Zig

The code for the post [How to Read and Write Files in Zig](https://blog.petehouston.com/posts/zig-read-write-files). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Read files whole or line by line in Zig, write, append and copy them, work with folders and paths, and handle files that are missing.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/37-zig-read-write-files
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Write and read a whole file

File: [`main.zig`](main.zig)

```bash
zig run main.zig
```

Output:

```text
milk
bread
apples
```

### Missing files and other errors

File: [`missing.zig`](missing.zig)

```bash
zig run missing.zig
```

Output:

```text
No settings yet, using the defaults.
```

### Read line by line

File: [`lines.zig`](lines.zig)

```bash
zig run lines.zig
```

Output:

```text
3 values, average 21.25
```

### Write in pieces

File: [`report.zig`](report.zig)

```bash
zig run report.zig
```

Output:

```text
tea       4.50
honey     7.99
```

### Append to a file

File: [`append.zig`](append.zig)

```bash
zig run append.zig
```

Output:

```text
first visit
second visit
```

### Replace a file safely

File: [`atomic.zig`](atomic.zig)

```bash
zig run atomic.zig
```

Output:

```text
version 2
```

### Folders, example 1

File: [`folders.zig`](folders.zig)

```bash
zig run folders.zig
```

Output:

```text
file: index.txt
directory: 2026
found index.txt
found 2026/may/cat.txt
```

### Folders, example 2

File: [`move.zig`](move.zig)

```bash
zig run move.zig
```

Output:

```text
file with 11 bytes
```

### Paths

File: [`paths.zig`](paths.zig)

```bash
zig run paths.zig
```

Output:

```text
home/sam/report.final.pdf
report.final.pdf
home/sam
.pdf
report.final
```

### Test with a temporary folder

File: [`files_test.zig`](files_test.zig)

```bash
zig test files_test.zig
```

Output:

```text
1/1 files_test.test.write and read again...OK
All 1 tests passed.
```

## Read the post

[How to Read and Write Files in Zig](https://blog.petehouston.com/posts/zig-read-write-files) explains each example step by step.

- Previous: [How to Read User Input in Zig](../36-zig-read-user-input)
- Next: [How to Read Command Line Arguments in Zig](../38-zig-command-line-arguments)
- All posts: [Learn Zig for Beginners](../README.md)
