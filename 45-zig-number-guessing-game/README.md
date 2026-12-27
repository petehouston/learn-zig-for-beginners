# How to Build a Number Guessing Game in Zig

The code for the post [How to Build a Number Guessing Game in Zig](https://blog.petehouston.com/posts/zig-number-guessing-game). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Build a guessing game in Zig step by step, with random numbers, checked input, difficulty levels, a best score in a file and tests.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/45-zig-number-guessing-game
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### A random number

File: [`secret.zig`](secret.zig)

```bash
zig run secret.zig
```

Output:

```text
always the same: 57
always in range
```

### The first version

File: [`guess1.zig`](guess1.zig)

```bash
zig run guess1.zig
```

Type your answers. A session looks like this:

```text
I'm thinking of a number from 1 to 100.
Your guess: 50
Too low.
Your guess: 75
Too high.
Your guess: 60
That's it!
```

### Keep the rules apart from the screen

File: [`game.zig`](game.zig)

```bash
zig test game.zig
```

Output:

```text
1/3 game.test.answers...OK
2/3 game.test.the last guess decides...OK
3/3 game.test.the secret is in range...OK
All 3 tests passed.
```

### Read the guesses

File: [`input.zig`](input.zig)

```bash
zig test input.zig
```

Output:

```text
1/1 input.test.only good numbers come through...Your guess: Please type a number from 1 to 100.
Your guess: Please type a number from 1 to 100.
Your guess: Please type a number from 1 to 100.
Your guess: Your guess: OK
All 1 tests passed.
```

### Remember the best result

File: [`best.zig`](best.zig)

```bash
zig test best.zig
```

Output:

```text
1/5 best.test.records only get better...OK
2/5 best.test.save and load...OK
3/5 game.test.answers...OK
4/5 game.test.the last guess decides...OK
5/5 game.test.the secret is in range...OK
All 5 tests passed.
```

### Put it together

File: [`main.zig`](main.zig)

```bash
zig run main.zig
```

A session looks like this:

```text
Level (easy, normal, hard) or quit: easy
I have a number from 1 to 20. You have 5 guesses.
Your guess: 10
Too high, 4 left.
Your guess: 5
Too low, 3 left.
Your guess: 7
Too high, 2 left.
Your guess: 6
Yes! You needed 4.
A new record!

Level (easy, normal, hard) or quit: quit

See you!
```

## Read the post

[How to Build a Number Guessing Game in Zig](https://blog.petehouston.com/posts/zig-number-guessing-game) explains each example step by step.

- Previous: [How to Fix Common Zig Errors](../44-common-zig-errors)
- Next: [How to Build a Calculator in Zig](../46-zig-calculator)
- All posts: [Learn Zig for Beginners](../README.md)
