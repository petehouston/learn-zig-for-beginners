# How to Work With JSON in Zig

The code for the post [How to Work With JSON in Zig](https://blog.petehouston.com/posts/zig-json). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Parse JSON into Zig structs, deal with unknown and missing fields, read JSON of any shape, write it nicely and find the line of an error.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/39-zig-json
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Parse JSON into a struct

File: [`main.zig`](main.zig)

```bash
zig run main.zig
```

Output:

```text
Emma (1815)
- novel
- classic
```

### How types are matched

File: [`nested.zig`](nested.zig)

```bash
zig run nested.zig
```

Output:

```text
71 paid Mia no email
  2 x TEA-1
  1 x CUP-4
```

### Names that aren't Zig names

File: [`names.zig`](names.zig)

```bash
zig run names.zig
```

Output:

```text
false 2026-12-01 sam
```

### Unknown and missing fields

File: [`strict.zig`](strict.zig)

```bash
zig run strict.zig
```

Output:

```text
UnknownField
dark 14
MissingField
Overflow
SyntaxError
```

### Where the mistake is

File: [`where.zig`](where.zig)

```bash
zig run where.zig
```

Output:

```text
settings.json:3:21: InvalidCharacter
```

### JSON of any shape

File: [`any.zig`](any.zig)

```bash
zig run any.zig
```

Output:

```text
Lisbon
18.5 (float)
21 (integer)
city: string
days: array
note: null
```

### Write JSON, example 1

File: [`write.zig`](write.zig)

```bash
zig run write.zig
```

Output:

```text
{"id":71,"status":"open","note":null,"prices":[4.5,12]}
{
  "id": 71,
  "status": "open",
  "prices": [
    4.5,
    12
  ]
}
```

### Write JSON, example 2

File: [`anon.zig`](anon.zig)

```bash
zig run anon.zig
```

Output:

```text
{"ok":true,"server":{"host":"web01","port":8080},"names":["a \"quoted\" word","two\nlines"]}
```

### Save and load

File: [`settings.zig`](settings.zig)

```bash
zig run settings.zig
```

Output:

```text
light 16
```

### Your own format for a type

File: [`custom.zig`](custom.zig)

```bash
zig run custom.zig
```

Output:

```text
1250 cents
["12.50","0.99"]
```

## Read the post

[How to Work With JSON in Zig](https://blog.petehouston.com/posts/zig-json) explains each example step by step.

- Previous: [How to Read Command Line Arguments in Zig](../38-zig-command-line-arguments)
- Next: [How to Send HTTP Requests in Zig](../40-zig-http-requests)
- All posts: [Learn Zig for Beginners](../README.md)
