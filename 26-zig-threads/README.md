# Threads in Zig

The code for the post [Threads in Zig](https://blog.petehouston.com/posts/zig-threads). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Start and join threads in Zig, split work between processor cores, protect shared data with a mutex or atomics, and run tasks in a group.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/26-zig-threads
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Start a thread

File: [`01-start-a-thread.zig`](01-start-a-thread.zig)

```bash
zig run 01-start-a-thread.zig
```

Output:

```text
helper counted to 499500
helper is done
4 cores
```

### Divide the work

File: [`02-divide-the-work.zig`](02-divide-the-work.zig)

```bash
zig run 02-divide-the-work.zig
```

Output:

```text
4500000
```

### When two threads change the same value

File: [`03-when-two-threads-change-the-same-value.zig`](03-when-two-threads-change-the-same-value.zig)

```bash
zig run 03-when-two-threads-change-the-same-value.zig
```

Output:

```text
245296
```

### Protect it with a mutex

File: [`04-protect-it-with-a-mutex.zig`](04-protect-it-with-a-mutex.zig)

```bash
zig run 04-protect-it-with-a-mutex.zig
```

Output:

```text
40000
```

### Atomics for single numbers, example 1

File: [`05-atomics-for-single-numbers.zig`](05-atomics-for-single-numbers.zig)

```bash
zig run 05-atomics-for-single-numbers.zig
```

Output:

```text
400000
```

### Atomics for single numbers, example 2

File: [`06-atomics-for-single-numbers.zig`](06-atomics-for-single-numbers.zig)

```bash
zig run 06-atomics-for-single-numbers.zig
```

Output:

```text
42
```

### Wait for a signal

File: [`07-wait-for-a-signal.zig`](07-wait-for-a-signal.zig)

```bash
zig run 07-wait-for-a-signal.zig
```

Output:

```text
cooked
eat soup
```

### A variable for each thread

File: [`08-a-variable-for-each-thread.zig`](08-a-variable-for-each-thread.zig)

```bash
zig run 08-a-variable-for-each-thread.zig
```

Output:

```text
5 8 0
```

### Many tasks on few threads

File: [`09-many-tasks-on-few-threads.zig`](09-many-tasks-on-few-threads.zig)

```bash
zig run 09-many-tasks-on-few-threads.zig
```

Output:

```text
9592 primes below 100000
```

## Read the post

[Threads in Zig](https://blog.petehouston.com/posts/zig-threads) explains each example step by step.

- Previous: [Modules in Zig](../25-zig-modules)
- Next: [Async Programming in Zig](../27-zig-async-programming)
- All posts: [Learn Zig for Beginners](../README.md)
