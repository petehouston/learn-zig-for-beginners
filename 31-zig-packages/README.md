# How to Manage Packages in Zig

The code for the post [How to Manage Packages in Zig](https://blog.petehouston.com/posts/zig-packages). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Add a package to a Zig project with zig fetch, use it in build.zig, pin and update its version, and publish a package of your own.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/31-zig-packages
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

Each block of commands below starts in this folder.

## Run the examples

### What a package looks like

Files: [`textkit/src/root.zig`](textkit/src/root.zig), [`textkit/build.zig`](textkit/build.zig), [`textkit/build.zig.zon`](textkit/build.zig.zon)

```bash
cd textkit
zig build test --summary all
```

Output:

```text
Build Summary: 3/3 steps succeeded; 1/1 tests passed
test success
+- run test 1 pass (1 total) 9ms MaxRSS:4M
   +- compile test debug native success 882ms MaxRSS:137M
```

### Use a package from a folder

Files: [`app/src/main.zig`](app/src/main.zig), [`app/build.zig`](app/build.zig), [`app/build.zig.zon`](app/build.zig.zon)

```bash
cd app
zig build run
```

Output:

```text
4 words
```

## Read the post

[How to Manage Packages in Zig](https://blog.petehouston.com/posts/zig-packages) explains each example step by step.

- Previous: [How to Use the Zig Build System](../30-zig-build-system)
- Next: [How to Build a Zig Program for Another Platform](../32-zig-cross-compile)
- All posts: [Learn Zig for Beginners](../README.md)
