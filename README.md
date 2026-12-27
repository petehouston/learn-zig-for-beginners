# Learn Zig for Beginners

All the code from [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners), a series on [my blog](https://blog.petehouston.com). It starts with installing Zig and goes on to complete projects, such as a calculator and a web server. There is one folder for each post, and every program in it is complete and ready to run.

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
| 2 | [Basic Syntax of Zig](https://blog.petehouston.com/posts/zig-basic-syntax) | [`02-zig-basic-syntax`](02-zig-basic-syntax) | Declarations, statements, comments, names and printing |
| 3 | [Variables and Data Types in Zig](https://blog.petehouston.com/posts/zig-variables-data-types) | [`03-zig-variables-data-types`](03-zig-variables-data-types) | `const` and `var`, basic types, scope and tuples |
| 4 | [Numbers in Zig](https://blog.petehouston.com/posts/zig-numbers) | [`04-zig-numbers`](04-zig-numbers) | Integers, floats, overflow, rounding and bits |
| 5 | [Operators in Zig](https://blog.petehouston.com/posts/zig-operators) | [`05-zig-operators`](05-zig-operators) | Arithmetic, comparisons, `and`, `or`, shifts and precedence |
| 6 | [Conditionals in Zig](https://blog.petehouston.com/posts/zig-conditionals) | [`06-zig-conditionals`](06-zig-conditionals) | `if`, `switch`, ranges and choices made at compile time |
| 7 | [Loops in Zig](https://blog.petehouston.com/posts/zig-loops) | [`07-zig-loops`](07-zig-loops) | `for`, `while`, labels, and loops that return a value |
| 8 | [Functions in Zig](https://blog.petehouston.com/posts/zig-functions) | [`08-zig-functions`](08-zig-functions) | Parameters, return values, recursion and function pointers |
| 9 | [Defer in Zig](https://blog.petehouston.com/posts/zig-defer) | [`09-zig-defer`](09-zig-defer) | Clean up with `defer` and `errdefer` |
| 10 | [Arrays and Slices in Zig](https://blog.petehouston.com/posts/zig-arrays-slices) | [`10-zig-arrays-slices`](10-zig-arrays-slices) | Fixed arrays, slices, copying, searching and sorting |
| 11 | [Strings in Zig](https://blog.petehouston.com/posts/zig-strings) | [`11-zig-strings`](11-zig-strings) | Text, UTF-8, splitting, joining and formatting |
| 12 | [Structs in Zig](https://blog.petehouston.com/posts/zig-structs) | [`12-zig-structs`](12-zig-structs) | Fields, default values, methods and memory layout |
| 13 | [Enums and Unions in Zig](https://blog.petehouston.com/posts/zig-enums-unions) | [`13-zig-enums-unions`](13-zig-enums-unions) | Lists of named values, and values that carry data |
| 14 | [Optionals in Zig](https://blog.petehouston.com/posts/zig-optionals) | [`14-zig-optionals`](14-zig-optionals) | Values that may be missing: `?T`, `orelse` and `.?` |
| 15 | [Error Handling in Zig](https://blog.petehouston.com/posts/zig-error-handling) | [`15-zig-error-handling`](15-zig-error-handling) | Error sets, `try`, `catch` and error traces |
| 16 | [Type Conversion in Zig](https://blog.petehouston.com/posts/zig-type-conversion) | [`16-zig-type-conversion`](16-zig-type-conversion) | Coercion, casts, and text to numbers and back |
| 17 | [Pointers in Zig](https://blog.petehouston.com/posts/zig-pointers) | [`17-zig-pointers`](17-zig-pointers) | Addresses, pointers to many items, and alignment |
| 18 | [Memory Allocators in Zig](https://blog.petehouston.com/posts/zig-memory-allocators) | [`18-zig-memory-allocators`](18-zig-memory-allocators) | Request and free memory, find leaks, use arenas |
| 19 | [Lists and Hash Maps in Zig](https://blog.petehouston.com/posts/zig-lists-hash-maps) | [`19-zig-lists-hash-maps`](19-zig-lists-hash-maps) | `ArrayList`, hash maps, sets, queues and linked lists |
| 20 | [Comptime in Zig](https://blog.petehouston.com/posts/zig-comptime) | [`20-zig-comptime`](20-zig-comptime) | Code that runs while the program is being compiled |
| 21 | [Generics in Zig](https://blog.petehouston.com/posts/zig-generics) | [`21-zig-generics`](21-zig-generics) | Functions and types that work with any type |
| 22 | [Interfaces in Zig](https://blog.petehouston.com/posts/zig-interfaces) | [`22-zig-interfaces`](22-zig-interfaces) | Tagged unions, function pointers and tables of functions |
| 23 | [Iterators in Zig](https://blog.petehouston.com/posts/zig-iterators) | [`23-zig-iterators`](23-zig-iterators) | Use iterators and write your own |
| 24 | [Builtin Functions in Zig](https://blog.petehouston.com/posts/zig-builtin-functions) | [`24-zig-builtin-functions`](24-zig-builtin-functions) | The functions that start with `@`, sorted by purpose |
| 25 | [Modules in Zig](https://blog.petehouston.com/posts/zig-modules) | [`25-zig-modules`](25-zig-modules) | Imports, `pub`, folders and modules |
| 26 | [Threads in Zig](https://blog.petehouston.com/posts/zig-threads) | [`26-zig-threads`](26-zig-threads) | Start threads and share data with mutexes and atomics |
| 27 | [Async Programming in Zig](https://blog.petehouston.com/posts/zig-async-programming) | [`27-zig-async-programming`](27-zig-async-programming) | Tasks, groups, cancellation and queues with `std.Io` |
| 28 | [Vectors in Zig](https://blog.petehouston.com/posts/zig-vectors) | [`28-zig-vectors`](28-zig-vectors) | Calculate with several numbers at once |
| 29 | [Runtime Safety in Zig](https://blog.petehouston.com/posts/zig-runtime-safety) | [`29-zig-runtime-safety`](29-zig-runtime-safety) | What Zig checks at run time, and the four build modes |
| 30 | [How to Use the Zig Build System](https://blog.petehouston.com/posts/zig-build-system) | [`30-zig-build-system`](30-zig-build-system) | Write a `build.zig` with steps, options and libraries |
| 31 | [How to Manage Packages in Zig](https://blog.petehouston.com/posts/zig-packages) | [`31-zig-packages`](31-zig-packages) | Make a package and use it in another project |
| 32 | [How to Build a Zig Program for Another Platform](https://blog.petehouston.com/posts/zig-cross-compile) | [`32-zig-cross-compile`](32-zig-cross-compile) | Build for Windows, Linux and macOS from one computer |
| 33 | [How to Write Unit Tests in Zig](https://blog.petehouston.com/posts/zig-unit-tests) | [`33-zig-unit-tests`](33-zig-unit-tests) | Write tests, find leaks, skip and filter tests |
| 34 | [How to Debug a Zig Program](https://blog.petehouston.com/posts/debug-zig-program) | [`34-debug-zig-program`](34-debug-zig-program) | Read error messages and traces, log, and use a debugger |
| 35 | [How to Format and Document Zig Code](https://blog.petehouston.com/posts/format-document-zig-code) | [`35-format-document-zig-code`](35-format-document-zig-code) | `zig fmt`, doc comments and generated documentation |
| 36 | [How to Read User Input in Zig](https://blog.petehouston.com/posts/zig-read-user-input) | [`36-zig-read-user-input`](36-zig-read-user-input) | Read lines and numbers from the keyboard or a pipe |
| 37 | [How to Read and Write Files in Zig](https://blog.petehouston.com/posts/zig-read-write-files) | [`37-zig-read-write-files`](37-zig-read-write-files) | Read, write and append files, and work with folders |
| 38 | [How to Read Command Line Arguments in Zig](https://blog.petehouston.com/posts/zig-command-line-arguments) | [`38-zig-command-line-arguments`](38-zig-command-line-arguments) | Arguments, flags, exit codes and environment variables |
| 39 | [How to Work With JSON in Zig](https://blog.petehouston.com/posts/zig-json) | [`39-zig-json`](39-zig-json) | Parse JSON into structs and write it back |
| 40 | [How to Send HTTP Requests in Zig](https://blog.petehouston.com/posts/zig-http-requests) | [`40-zig-http-requests`](40-zig-http-requests) | GET and POST requests, headers, JSON and timeouts |
| 41 | [How to Work With Dates and Times in Zig](https://blog.petehouston.com/posts/zig-dates-times) | [`41-zig-dates-times`](41-zig-dates-times) | Clocks, durations, calendar dates and time zones |
| 42 | [How to Call C Code in Zig](https://blog.petehouston.com/posts/zig-call-c-code) | [`42-zig-call-c-code`](42-zig-call-c-code) | Call C functions, compile C files and translate headers |
| 43 | [How to Compile Zig to WebAssembly](https://blog.petehouston.com/posts/zig-webassembly) | [`43-zig-webassembly`](43-zig-webassembly) | Run Zig in the browser and in Node.js |
| 44 | [How to Fix Common Zig Errors](https://blog.petehouston.com/posts/common-zig-errors) | [`44-common-zig-errors`](44-common-zig-errors) | Frequent compiler errors and crashes, with their causes |
| 45 | [How to Build a Number Guessing Game in Zig](https://blog.petehouston.com/posts/zig-number-guessing-game) | [`45-zig-number-guessing-game`](45-zig-number-guessing-game) | A game with levels, hints and saved records |
| 46 | [How to Build a Calculator in Zig](https://blog.petehouston.com/posts/zig-calculator) | [`46-zig-calculator`](46-zig-calculator) | Read and calculate expressions, with variables |
| 47 | [How to Build a Todo App in Zig](https://blog.petehouston.com/posts/zig-todo-app) | [`47-zig-todo-app`](47-zig-todo-app) | A command line todo list that is saved as JSON |
| 48 | [How to Build a File Search Tool in Zig](https://blog.petehouston.com/posts/zig-file-search-tool) | [`48-zig-file-search-tool`](48-zig-file-search-tool) | Search for text in all files of a folder |
| 49 | [How to Build a Web Server in Zig](https://blog.petehouston.com/posts/zig-web-server) | [`49-zig-web-server`](49-zig-web-server) | A guest book with a form, a JSON address and static files |

## Having a question?

If you have any question, open an issue on this repo or send me a message through the [contact page](https://blog.petehouston.com/contact) on my blog.
