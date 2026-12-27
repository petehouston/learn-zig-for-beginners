# Interfaces in Zig

The code for the post [Interfaces in Zig](https://blog.petehouston.com/posts/zig-interfaces). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Zig has no interface keyword. Learn four ways to treat different types alike, from tagged unions and anytype to function pointer tables.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/22-zig-interfaces
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### A tagged union, example 1

File: [`01-a-tagged-union.zig`](01-a-tagged-union.zig)

```bash
zig run 01-a-tagged-union.zig
```

Output:

```text
mail to sam@example.com: backup done
#ops: backup done
```

### A tagged union, example 2

File: [`02-a-tagged-union.zig`](02-a-tagged-union.zig)

```bash
zig run 02-a-tagged-union.zig
```

Output:

```text
8 legs
```

### A type parameter

File: [`03-a-type-parameter.zig`](03-a-type-parameter.zig)

```bash
zig run 03-a-type-parameter.zig
```

Output:

```text
screen: backup started
screen: backup done
2 messages recorded
```

### A pointer and a function pointer

File: [`04-a-pointer-and-a-function-pointer.zig`](04-a-pointer-and-a-function-pointer.zig)

```bash
zig run 04-a-pointer-and-a-function-pointer.zig
```

Output:

```text
>> disk almost full
>> disk full
2 counted
```

### A table of functions

File: [`05-storage.zig`](05-storage.zig)

```bash
zig run 05-storage.zig
```

Output:

```text
page a: 1
page b: 1
page a: 2
page a: 1
page a: 1
```

### How the standard library does it, example 1

File: [`06-how-the-standard-library-does-it.zig`](06-how-the-standard-library-does-it.zig)

```bash
zig run 06-how-the-standard-library-does-it.zig
```

Output:

```text
1000 items, 7 allocations
```

### How the standard library does it, example 2

File: [`07-how-the-standard-library-does-it.zig`](07-how-the-standard-library-does-it.zig)

```bash
zig run 07-how-the-standard-library-does-it.zig
```

Output:

```text
press light
on: true
```

### Optional functions and defaults

File: [`08-optional-functions-and-defaults.zig`](08-optional-functions-and-defaults.zig)

```bash
zig run 08-optional-functions-and-defaults.zig
```

Output:

```text
log opened
log closed
hello
greeter: nothing to stop
```

## Read the post

[Interfaces in Zig](https://blog.petehouston.com/posts/zig-interfaces) explains each example step by step.

- Previous: [Generics in Zig](../21-zig-generics)
- Next: [Iterators in Zig](../23-zig-iterators)
- All posts: [Learn Zig for Beginners](../README.md)
