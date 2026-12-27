# How to Build a Calculator in Zig

The code for the post [How to Build a Calculator in Zig](https://blog.petehouston.com/posts/zig-calculator). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Write a calculator in Zig that understands 2 + 3 * (4 - 1), with a tokenizer, a small parser, variables, clear errors and tests.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/46-zig-calculator
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Cut the text into tokens

File: [`tokenizer.zig`](tokenizer.zig)

```bash
zig test tokenizer.zig
```

Output:

```text
1/2 tokenizer.test.numbers, names and symbols...OK
2/2 tokenizer.test.errors...OK
All 2 tests passed.
```

### The parser

File: [`calc.zig`](calc.zig)

```bash
zig test calc.zig
```

Output:

```text
1/4 calc.test.order of operations...OK
2/4 calc.test.mistakes...OK
3/4 tokenizer.test.numbers, names and symbols...OK
4/4 tokenizer.test.errors...OK
All 4 tests passed.
```

### Talk to the user

File: [`main.zig`](main.zig)

```bash
zig run main.zig
```

A session looks like this:

```text
> 2 + 3 * (4 - 1)
  11
> price = 12.5
  12.5
> price * 3 + shipping
              ^ there's no value with this name
> (price + 2) * 2
  29
> quit
```

## Read the post

[How to Build a Calculator in Zig](https://blog.petehouston.com/posts/zig-calculator) explains each example step by step.

- Previous: [How to Build a Number Guessing Game in Zig](../45-zig-number-guessing-game)
- Next: [How to Build a Todo App in Zig](../47-zig-todo-app)
- All posts: [Learn Zig for Beginners](../README.md)
