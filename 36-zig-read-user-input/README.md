# How to Read User Input in Zig

The code for the post [How to Read User Input in Zig](https://blog.petehouston.com/posts/zig-read-user-input). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Read lines, numbers, choices and whole pipes from standard input in Zig, trim them, check them, and ask again when the input makes no sense.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/36-zig-read-user-input
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Read a line

File: [`main.zig`](main.zig)

```bash
zig run main.zig
```

Type your answers. A session looks like this:

```text
What's your name? Mia
Hello, Mia!
```

### Where the text lives

File: [`copy.zig`](copy.zig)

```bash
printf 'Mia\nLisbon\n' | zig run copy.zig
```

Output:

```text
Mia lives in Lisbon
```

### Remove spaces and carriage returns

File: [`trim.zig`](trim.zig)

```bash
printf '  Mia \r\n' | zig run trim.zig
```

Output:

```text
[Mia] has 3 bytes
```

### Read a number

File: [`age.zig`](age.zig)

```bash
echo 42 | zig run age.zig
```

Output:

```text
Next year you'll be 43.
```

### Ask again

File: [`ask.zig`](ask.zig)

```bash
zig run ask.zig
```

Type your answers. A session looks like this:

```text
How many tickets? (1 to 20): twelve
Please type a whole number.
How many tickets? (1 to 20): 500
That's out of range.
How many tickets? (1 to 20): 12
12 tickets cost 180 euros.
```

### Yes, no and other choices

File: [`choice.zig`](choice.zig)

```bash
echo Large | zig run choice.zig
```

Output:

```text
A large coffee is 5 euros.
```

### Several values in one line

File: [`sum.zig`](sum.zig)

```bash
echo '3 4.5 seven 7' | zig run sum.zig
```

Output:

```text
skipped seven
sum: 14.5
```

### Input from a pipe, example 1

File: [`count.zig`](count.zig)

```bash
zig build-exe count.zig
printf 'red\ngreen\n\nblue' | ./count
./count < colors.txt
```

Output:

```text
4 lines, 1 empty
```

### Input from a pipe, example 2

File: [`all.zig`](all.zig)

```bash
printf 'red\ngreen\nblue' | zig run all.zig
```

Output:

```text
14 bytes
```

### Lines that are too long

File: [`long.zig`](long.zig)

```bash
printf 'this line is longer than sixteen bytes\nshort\n' | zig run long.zig
```

Output:

```text
38: this line is longer than sixteen bytes
5: short
```

### Test it without a keyboard

File: [`reader_test.zig`](reader_test.zig)

```bash
zig test reader_test.zig
```

Output:

```text
1/2 reader_test.test.wrong lines are skipped...OK
2/2 reader_test.test.the input may end early...OK
All 2 tests passed.
```

## Read the post

[How to Read User Input in Zig](https://blog.petehouston.com/posts/zig-read-user-input) explains each example step by step.

- Previous: [How to Format and Document Zig Code](../35-format-document-zig-code)
- Next: [How to Read and Write Files in Zig](../37-zig-read-write-files)
- All posts: [Learn Zig for Beginners](../README.md)
