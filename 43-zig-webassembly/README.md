# How to Compile Zig to WebAssembly

The code for the post [How to Compile Zig to WebAssembly](https://blog.petehouston.com/posts/zig-webassembly). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Build a small .wasm file from Zig, call it from JavaScript, exchange text through memory, draw on a canvas, and run programs with WASI.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/43-zig-webassembly
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

Each block of commands below starts in this folder.

## Run the examples

### Call it from JavaScript

Files: [`01-add/add.zig`](01-add/add.zig), [`01-add/add.mjs`](01-add/add.mjs)

```bash
cd 01-add
zig build-exe add.zig -target wasm32-freestanding -fno-entry -rdynamic -O small
node add.mjs
```

Output:

```text
42
```

### Call JavaScript from Zig

Files: [`02-countdown/countdown.zig`](02-countdown/countdown.zig), [`02-countdown/countdown.mjs`](02-countdown/countdown.mjs)

```bash
cd 02-countdown
zig build-exe countdown.zig -target wasm32-freestanding -fno-entry -rdynamic -O small
node countdown.mjs
```

Output:

```text
Zig says 3
Zig says 2
Zig says 1
```

### Exchange text

Files: [`03-text/text.zig`](03-text/text.zig), [`03-text/text.mjs`](03-text/text.mjs)

```bash
cd 03-text
zig build-exe text.zig -target wasm32-freestanding -fno-entry -rdynamic -O small
node text.mjs
```

Output:

```text
A Walk Along The River
```

### Draw in a web page

Files: [`04-waves/waves.zig`](04-waves/waves.zig), [`04-waves/index.html`](04-waves/index.html), [`04-waves/build.zig`](04-waves/build.zig)

```bash
cd 04-waves
zig build-exe waves.zig -target wasm32-freestanding -fno-entry -rdynamic -O fast -fstrip
python3 -m http.server 8000
```

Then open <http://localhost:8000> and watch the waves.

### In a build file

```bash
cd 04-waves
zig build
ls zig-out/bin
```

Output:

```text
index.html
waves.wasm
```

### Panics and messages

Files: [`05-log/log.zig`](05-log/log.zig), [`05-log/log.mjs`](05-log/log.mjs)

```bash
cd 05-log
zig build-exe log.zig -target wasm32-freestanding -fno-entry -rdynamic -O safe
node log.mjs
```

Output:

```text
reading 2
9
reading 5
panic: index out of bounds: index 5, len 3
RuntimeError
```

### Programs with WASI

Files: [`06-wasi/lines.zig`](06-wasi/lines.zig), [`06-wasi/notes.txt`](06-wasi/notes.txt)

You need [Wasmtime](https://wasmtime.dev/) for this one.

```bash
cd 06-wasi
zig build-exe lines.zig -target wasm32-wasi -O small
wasmtime --dir=. lines.wasm notes.txt
```

Output:

```text
3 lines
```

## Read the post

[How to Compile Zig to WebAssembly](https://blog.petehouston.com/posts/zig-webassembly) explains each example step by step.

- Previous: [How to Call C Code in Zig](../42-zig-call-c-code)
- Next: [How to Fix Common Zig Errors](../44-common-zig-errors)
- All posts: [Learn Zig for Beginners](../README.md)
