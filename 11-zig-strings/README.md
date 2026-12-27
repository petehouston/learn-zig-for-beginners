# Strings in Zig

The code for the post [Strings in Zig](https://blog.petehouston.com/posts/zig-strings). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Work with text in Zig, including escapes, multiline text, comparing, searching, splitting, joining and formatting, and handle UTF-8 letters correctly.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/11-zig-strings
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
Good morning
12 bytes
G
morning
{ 71, 111, 111, 100 }
```

### Quotes and escapes

File: [`02-quotes-and-escapes.zig`](02-quotes-and-escapes.zig)

```bash
zig run 02-quotes-and-escapes.zig
```

Output:

```text
name	age
Mia	34
a "quoted" word and a \
Zig costs 0 €
```

### Text over several lines

File: [`03-text-over-several-lines.zig`](03-text-over-several-lines.zig)

```bash
zig run 03-text-over-several-lines.zig
```

Output:

```text
Usage: backup [folder]

  -v   show each file
  -n   only print "what would happen"
```

### Constant text and changeable text

File: [`04-constant-text-and-changeable-text.zig`](04-constant-text-and-changeable-text.zig)

```bash
zig run 04-constant-text-and-changeable-text.zig
```

Output:

```text
bold
Sam
```

### Compare

File: [`05-compare.zig`](05-compare.zig)

```bash
zig run 05-compare.zig
```

Output:

```text
false
true
true
true
lt
```

### Search

File: [`06-search.zig`](06-search.zig)

```bash
zig run 06-search.zig
```

Output:

```text
7
31
5
29
2
no warning
```

### Cut and trim

File: [`07-cut-and-trim.zig`](07-cut-and-trim.zig)

```bash
zig run 07-cut-and-trim.zig
```

Output:

```text
[color] [dark blue]
2026/beach.jpg
photos/2026/beach
beach.jpg
```

### Split

File: [`08-split.zig`](08-split.zig)

```bash
zig run 08-split.zig
```

Output:

```text
[Mia][][34][Oslo]
[two][words]
[a][b][c]
[build][test][ship]
```

### Join and build text, example 1

File: [`09-join-and-build-text.zig`](09-join-and-build-text.zig)

```bash
zig run 09-join-and-build-text.zig
```

Output:

```text
invoice-0027 (12 bytes)
NoSpaceLeft
```

### Join and build text, example 2

File: [`10-join-and-build-text.zig`](10-join-and-build-text.zig)

```bash
zig run 10-join-and-build-text.zig
```

Output:

```text
Mia Berg
tea, milk, rice
Mia Berg bought 3 things
```

### Join and build text, example 3

File: [`11-join-and-build-text.zig`](11-join-and-build-text.zig)

```bash
zig run 11-join-and-build-text.zig
```

Output:

```text
scores: 12 7 30
```

### Replace and change case

File: [`12-replace-and-change-case.zig`](12-replace-and-change-case.zig)

```bash
zig run 12-replace-and-change-case.zig
```

Output:

```text
blue car, blue bike
ZIG 101
shout
a/b/c
```

### Format numbers and columns

File: [`13-format-numbers-and-columns.zig`](13-format-numbers-and-columns.zig)

```bash
zig run 13-format-numbers-and-columns.zig
```

Output:

```text
coffee........    3.50
sandwich......   11.25
      thank you       
00042 ff 101 Z
```

### Letters beyond A to Z

File: [`14-letters-beyond-a-to-z.zig`](14-letters-beyond-a-to-z.zig)

```bash
zig run 14-letters-beyond-a-to-z.zig
```

Output:

```text
4 bytes
3 characters
Z is 1 long
o is 1 long
ë is 2 long
true
false
```

### Who owns the text

File: [`15-who-owns-the-text.zig`](15-who-owns-the-text.zig)

```bash
zig run 15-who-owns-the-text.zig
```

Output:

```text
first: room 2
kept: room 1
```

### A small example

File: [`16-slug.zig`](16-slug.zig)

```bash
zig run 16-slug.zig
```

Output:

```text
hello-world
10-tips-tricks
zig
```

## Read the post

[Strings in Zig](https://blog.petehouston.com/posts/zig-strings) explains each example step by step.

- Previous: [Arrays and Slices in Zig](../10-zig-arrays-slices)
- Next: [Structs in Zig](../12-zig-structs)
- All posts: [Learn Zig for Beginners](../README.md)
