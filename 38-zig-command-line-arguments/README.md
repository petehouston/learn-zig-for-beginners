# How to Read Command Line Arguments in Zig

The code for the post [How to Read Command Line Arguments in Zig](https://blog.petehouston.com/posts/zig-command-line-arguments). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Read arguments, flags and options in Zig, set defaults, print a usage text, return exit codes and read environment variables.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/38-zig-command-line-arguments
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Print the arguments

File: [`main.zig`](main.zig)

```bash
zig build-exe main.zig
./main red "dark blue" 7
```

Output:

```text
0: ./main
1: red
2: dark blue
3: 7
```

### Check how many there are

File: [`greet.zig`](greet.zig)

```bash
zig run greet.zig -- Mia 3
```

Output:

```text
Hello, Mia!
Hello, Mia!
Hello, Mia!
```

### Exit codes

File: [`check.zig`](check.zig)

```bash
zig build-exe check.zig
./check notes.txt
echo $?
```

Output:

```text
notes.txt: can't open it
1
```

### Flags and options

File: [`resize.zig`](resize.zig)

```bash
zig run resize.zig -- -v --width 800 cat.png dog.png
```

Output:

```text
cat.png becomes 800 pixels wide
dog.png becomes 800 pixels wide
```

### Test the parser

```bash
zig test resize.zig
```

Output:

```text
1/1 resize.test.width needs a value...OK
All 1 tests passed.
```

### Values with an equals sign

File: [`equals.zig`](equals.zig)

```bash
zig run equals.zig -- --width=800 --title=a=b --dry-run
```

Output:

```text
name --width, value "800"
name --title, value "a=b"
name --dry-run, value ""
```

### Subcommands

File: [`notes.zig`](notes.zig)

```bash
zig run notes.zig -- add "buy milk"
```

Output:

```text
added "buy milk"
```

### Go through the arguments one by one

File: [`iterate.zig`](iterate.zig)

```bash
zig run iterate.zig -- 5 10 12
```

Output:

```text
27
```

### Environment variables

File: [`env.zig`](env.zig)

```bash
zig build-exe env.zig
APP_PORT=3000 APP_DEBUG=1 ./env
```

Output:

```text
en 3000 true
```

## Read the post

[How to Read Command Line Arguments in Zig](https://blog.petehouston.com/posts/zig-command-line-arguments) explains each example step by step.

- Previous: [How to Read and Write Files in Zig](../37-zig-read-write-files)
- Next: [How to Work With JSON in Zig](../39-zig-json)
- All posts: [Learn Zig for Beginners](../README.md)
