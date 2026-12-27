# Async Programming in Zig

The code for the post [Async Programming in Zig](https://blog.petehouston.com/posts/zig-async-programming). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Run several tasks at once in Zig with std.Io, wait for results, cancel what you no longer need, set timeouts and pass data through a queue.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/27-zig-async-programming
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
rested
```

### Start a task and wait for it

File: [`02-start-a-task-and-wait-for-it.zig`](02-start-a-task-and-wait-for-it.zig)

```bash
zig run 02-start-a-task-and-wait-for-it.zig
```

Output:

```text
both started
article is here
header is here
13 letters
```

### Clean up with cancel

File: [`03-clean-up-with-cancel.zig`](03-clean-up-with-cancel.zig)

```bash
zig run 03-clean-up-with-cancel.zig
```

Output:

```text
title 7
```

### What cancel really does

File: [`04-what-cancel-really-does.zig`](04-what-cancel-really-does.zig)

```bash
zig run 04-what-cancel-really-does.zig
```

Output:

```text
open connection
close connection
Canceled
```

### Many tasks

File: [`05-many-tasks.zig`](05-many-tasks.zig)

```bash
zig run 05-many-tasks.zig
```

Output:

```text
web01 up
web02 up
web03 down
db01 up
```

### Whoever comes first

File: [`06-whoever-comes-first.zig`](06-whoever-comes-first.zig)

```bash
zig run 06-whoever-comes-first.zig
```

Output:

```text
an answer
too slow
```

### Pass data between tasks

File: [`07-pass-data-between-tasks.zig`](07-pass-data-between-tasks.zig)

```bash
zig run 07-pass-data-between-tasks.zig
```

Output:

```text
got 1
got 4
got 9
got 16
got 25
no more
```

### Where the work happens

File: [`08-where-the-work-happens.zig`](08-where-the-work-happens.zig)

```bash
zig run 08-where-the-work-happens.zig
```

Output:

```text
my own io
```

## Read the post

[Async Programming in Zig](https://blog.petehouston.com/posts/zig-async-programming) explains each example step by step.

- Previous: [Threads in Zig](../26-zig-threads)
- Next: [Vectors in Zig](../28-zig-vectors)
- All posts: [Learn Zig for Beginners](../README.md)
