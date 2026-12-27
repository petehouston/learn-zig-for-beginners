# How to Install Zig and Run Your First Program

The code for the post [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Install Zig on Linux, macOS or Windows, set up your editor, then write a first program and learn how to run it, build it and start a project.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/01-install-zig-first-program
```

You need Zig 0.17.1. The post shows how to install it on Linux, macOS and Windows.

## Run the examples

### Write the first program, example 1

File: [`hello.zig`](hello.zig)

```bash
zig run hello.zig
```

Output:

```text
Hello, World!
```

### Write the first program, example 2

File: [`greet.zig`](greet.zig)

```bash
zig run greet.zig
```

Output:

```text
Hi Sam, you have 3 new messages.
```

### Read an error message

File: [`broken.zig`](broken.zig)

```bash
zig run broken.zig
```

This one doesn't compile, on purpose. The error is:

```text
broken.zig:4:11: error: unused local constant
    const name = "Sam";
          ^~~~
```

## Read the post

[How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program) explains each example step by step.

- Next: [Basic Syntax of Zig](../02-zig-basic-syntax)
- All posts: [Learn Zig for Beginners](../README.md)
