# How to Build a Web Server in Zig

The code for the post [How to Build a Web Server in Zig](https://blog.petehouston.com/posts/zig-web-server). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Build a web server in Zig with the standard library. Answer requests, serve pages and files, read forms, return JSON and handle many clients.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/49-zig-web-server
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### The smallest server

File: [`hello.zig`](hello.zig)

Start the server in one terminal and stop it with Ctrl+C:

```bash
zig run hello.zig
```

Call it from a second terminal:

```bash
curl -i http://127.0.0.1:8080/
```

The answer:

```text
HTTP/1.1 200 OK
connection: close
content-length: 16

Hello from Zig!
```

### Never trust text from a visitor

File: [`text.zig`](text.zig)

```bash
zig test text.zig
```

Output:

```text
1/3 text.decltest.writeEscaped...OK
2/3 text.decltest.isSafeName...OK
3/3 text.decltest.formField...OK
All 3 tests passed.
```

### The complete server

Files: [`static/style.css`](static/style.css), [`main.zig`](main.zig)

Start the server in one terminal and stop it with Ctrl+C:

```bash
zig run main.zig
```

Open <http://127.0.0.1:8080> in a browser and leave a message. Then ask for the entries as JSON:

```bash
curl http://127.0.0.1:8080/api/entries
```

With one message from Mia, the answer is:

```text
[{"name":"Mia","text":"Hi <b>there</b>"}]
```

## Read the post

[How to Build a Web Server in Zig](https://blog.petehouston.com/posts/zig-web-server) explains each example step by step.

- Previous: [How to Build a File Search Tool in Zig](../48-zig-file-search-tool)
- All posts: [Learn Zig for Beginners](../README.md)
