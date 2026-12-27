# How to Build a Todo App in Zig

The code for the post [How to Build a Todo App in Zig](https://blog.petehouston.com/posts/zig-todo-app). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Build a todo list for the terminal in Zig with add, list, done and remove commands, a JSON file for the tasks, safe saving and tests.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/47-zig-todo-app
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### The list

Files: [`build.zig`](build.zig), [`build.zig.zon`](build.zig.zon), [`src/list.zig`](src/list.zig), [`src/storage.zig`](src/storage.zig), [`src/main.zig`](src/main.zig)

```bash
zig test src/list.zig
```

Output:

```text
1/3 list.test.add, find and remove...OK
2/3 list.test.bad input...OK
3/3 list.test.order...OK
All 3 tests passed.
```

### Try it

```bash
zig build
zig-out/bin/todo add buy milk
zig-out/bin/todo add --due 2027-01-15 pay the rent
zig-out/bin/todo add call grandma
zig-out/bin/todo done 1
zig-out/bin/todo list
```

Output:

```text
Added task 1.
Added task 2.
Added task 3.
Done: buy milk
  2 [ ] pay the rent (due 2027-01-15)
  3 [ ] call grandma
  1 [x] buy milk
```

### Run all the tests

```bash
zig build test --summary all
```

Output:

```text
Build Summary: 3/3 steps succeeded; 5/5 tests passed
test success
+- run test 5 pass (5 total) 5ms MaxRSS:5M
   +- compile test debug native success 634ms MaxRSS:145M
```

## Read the post

[How to Build a Todo App in Zig](https://blog.petehouston.com/posts/zig-todo-app) explains each example step by step.

- Previous: [How to Build a Calculator in Zig](../46-zig-calculator)
- Next: [How to Build a File Search Tool in Zig](../48-zig-file-search-tool)
- All posts: [Learn Zig for Beginners](../README.md)
