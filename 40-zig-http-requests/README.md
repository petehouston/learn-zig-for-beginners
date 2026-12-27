# How to Send HTTP Requests in Zig

The code for the post [How to Send HTTP Requests in Zig](https://blog.petehouston.com/posts/zig-http-requests). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Send GET and POST requests in Zig, set headers, read the status and body, parse JSON answers, and deal with errors, redirects and timeouts.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/40-zig-http-requests
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### A server to practice with

File: [`server.zig`](server.zig)

Start the server in one terminal and stop it with Ctrl+C:

```bash
zig run server.zig
```

Leave it running. The examples below talk to it.

### Your first GET request

File: [`get.zig`](get.zig)

```bash
zig run get.zig
```

Output:

```text
200 ok
[{"id":1,"title":"Emma","year":1815},{"id":2,"title":"Dracula","year":1897}]
```

### The status

File: [`status.zig`](status.zig)

```bash
zig run status.zig
```

Output:

```text
/old: 76 bytes
http://127.0.0.1:8080/nowhere: Not Found
RequestRefused
```

### Send headers

File: [`headers.zig`](headers.zig)

```bash
zig run headers.zig
```

Output:

```text
ok: Welcome back
```

### Read a JSON answer

File: [`json.zig`](json.zig)

```bash
zig run json.zig
```

Output:

```text
1815  Emma
1897  Dracula
```

### Send data with POST, example 1

File: [`post.zig`](post.zig)

```bash
zig run post.zig
```

Output:

```text
created: {"id":3}
```

### Send data with POST, example 2

File: [`query.zig`](query.zig)

```bash
zig run query.zig
```

Output:

```text
http://127.0.0.1:8080/search?q=tea%20%26%20honey
```

### More control over a request, example 1

File: [`steps.zig`](steps.zig)

```bash
zig run steps.zig
```

Output:

```text
connection = close
content-length = 76
content-type = application/json
[{"id":1,"title":"Em...
```

### More control over a request, example 2

File: [`download.zig`](download.zig)

```bash
zig run download.zig
```

Output:

```text
ok, 76 bytes saved
```

### Errors and timeouts, example 1

File: [`down.zig`](down.zig)

```bash
zig run down.zig
```

Output:

```text
Nobody is listening there.
```

### Errors and timeouts, example 2

File: [`timeout.zig`](timeout.zig)

```bash
zig run timeout.zig
```

Output:

```text
No answer within a second.
```

## Read the post

[How to Send HTTP Requests in Zig](https://blog.petehouston.com/posts/zig-http-requests) explains each example step by step.

- Previous: [How to Work With JSON in Zig](../39-zig-json)
- Next: [How to Work With Dates and Times in Zig](../41-zig-dates-times)
- All posts: [Learn Zig for Beginners](../README.md)
