# How to Build a File Search Tool in Zig

The code for the post [How to Build a File Search Tool in Zig](https://blog.petehouston.com/posts/zig-file-search-tool). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Build a small grep in Zig that walks through folders, skips binary files, prints file, line and column, and uses all processor cores.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/48-zig-file-search-tool
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Find a word in a text

File: [`search.zig`](search.zig)

```bash
zig test search.zig
```

Output:

```text
1/3 search.test.matches with line and column...OK
2/3 search.test.ignore case...OK
3/3 search.decltest.isBinary...OK
All 3 tests passed.
```

### Walk through the folders

File: [`walk.zig`](walk.zig)

```bash
zig run walk.zig
```

Output:

```text
src/a.txt
```

### The options

File: [`options.zig`](options.zig)

```bash
zig test options.zig
```

Output:

```text
1/1 options.test.options...OK
All 1 tests passed.
```

### The complete tool

File: [`main.zig`](main.zig)

```bash
zig build-exe main.zig -O safe -femit-bin=find-text
./find-text error src
./find-text -i -c error src
```

Output:

```text
notes/todo.txt:1:9: fix the error in the log
server.txt:2:1: error: disk full
notes/todo.txt: 1
server.txt: 2
```

### Use all cores

File: [`parallel.zig`](parallel.zig)

```bash
zig run parallel.zig -- error src
```

Output:

```text
2 matches
```

## Read the post

[How to Build a File Search Tool in Zig](https://blog.petehouston.com/posts/zig-file-search-tool) explains each example step by step.

- Previous: [How to Build a Todo App in Zig](../47-zig-todo-app)
- Next: [How to Build a Web Server in Zig](../49-zig-web-server)
- All posts: [Learn Zig for Beginners](../README.md)
