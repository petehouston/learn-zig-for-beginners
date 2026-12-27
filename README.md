# Learn Zig for Beginners

All the code from [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig), a series on [my blog](https://blog.petehouston.com). It starts with installing Zig and goes on to complete projects, such as a calculator and a web server. There is one folder for each post, and every program in it is complete and ready to run.

## What you will learn

- **The language:** syntax, variables, numbers, operators, conditionals, loops, functions, strings, structs, enums and unions
- **What makes Zig different:** optionals, error handling, pointers, memory allocators, comptime and generics
- **The tools:** the build system, packages, unit tests, debugging, formatting and building for another platform
- **Everyday tasks:** user input, files, command line arguments, JSON, HTTP requests, dates and times
- **Working with other code:** calling C from Zig and compiling Zig to WebAssembly

## Run the code

The code is written for Zig 0.17.1. Install it first. The post [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program) shows how to do that on Linux, macOS and Windows. Then get the repository and run your first program:

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/01-install-zig-first-program
zig run hello.zig
```

Each folder has a README with the command and the output of every example. A few things to know:

- Most examples are single files. `zig run <file>` starts a program and `zig test <file>` runs tests.
- In the posts, many of these files are called `main.zig`. Here they have a number and a name, in the order of the post.
- Some examples fail on purpose, to show what an error looks like. The README says so.
- Times, memory addresses and thread numbers in the output are different on every computer.
- On Windows, write `.\name.exe` where a command says `./name`.

## All posts

| # | Post | Code | Summary |
|---|---|---|---|
| 1 | [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program) | [`01-install-zig-first-program`](01-install-zig-first-program) | Install Zig on Linux, macOS or Windows and run a first program |

## Having a question?

If you have any question, open an issue on this repo or send me a message through the [contact page](https://blog.petehouston.com/contact) on my blog.
