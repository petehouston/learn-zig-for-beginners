# How to Work With Dates and Times in Zig

The code for the post [How to Work With Dates and Times in Zig](https://blog.petehouston.com/posts/zig-dates-times). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Get the current time in Zig, measure how long code takes, sleep, turn a timestamp into a date, count days and handle time zones.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/41-zig-dates-times
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### What time is it?

File: [`main.zig`](main.zig)

```bash
zig run main.zig
```

Output:

```text
1798344000 s
1798344000512 ms
```

### Measure how long something takes

File: [`measure.zig`](measure.zig)

```bash
zig run measure.zig
```

Output:

```text
17984 primes in 31.439ms
31 ms
```

### Durations and waiting, example 1

File: [`sleep.zig`](sleep.zig)

```bash
zig run sleep.zig
```

Output:

```text
1.5s, 1 s, 1500 ms
3
2
1
done
```

### Durations and waiting, example 2

File: [`ticks.zig`](ticks.zig)

```bash
zig run ticks.zig
```

Output:

```text
tick 1
tick 2
tick 3
```

### From a timestamp to a date

File: [`date.zig`](date.zig)

```bash
zig run date.zig
```

Output:

```text
2026-12-27 04:00:00
```

### A date type of your own

File: [`calendar.zig`](calendar.zig)

```bash
zig run calendar.zig
```

Output:

```text
2026-12-27 is a sunday
176 days until 2027-06-21
in 90 days it's 2027-03-27
2027-02-29: OutOfRange
```

### Dates and seconds back again

File: [`seconds.zig`](seconds.zig)

```bash
zig run seconds.zig
```

Output:

```text
1798345800
```

### Time zones

File: [`zone.zig`](zone.zig)

```bash
zig run zone.zig
```

Output:

```text
1798344000: UTC plus 60 minutes
1783000000: UTC plus 120 minutes
```

### Test code that uses the time

File: [`greeting.zig`](greeting.zig)

```bash
zig test greeting.zig
```

Output:

```text
1/1 greeting.test.the greeting changes at noon...OK
All 1 tests passed.
```

## Read the post

[How to Work With Dates and Times in Zig](https://blog.petehouston.com/posts/zig-dates-times) explains each example step by step.

- Previous: [How to Send HTTP Requests in Zig](../40-zig-http-requests)
- Next: [How to Call C Code in Zig](../42-zig-call-c-code)
- All posts: [Learn Zig for Beginners](../README.md)
