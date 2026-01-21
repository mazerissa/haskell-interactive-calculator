# Haskell Interactive Calculator

A simple Haskell program that lets you perform basic arithmetic with two numbers and an operator. It safely handles invalid input, division by zero, and unknown operators.

## Features

* Addition (+), subtraction (-), multiplication (*), division (/)
* Prevents crashes from invalid number input
* Prevents division by zero
* Interactive loop: keeps running until you quit

## How to Run

Using GHC:

```bash
ghc Main.hs -o calculator
./calculator
```

Or in GHCi:

```haskell
:load Main.hs
main
```

## Example Usage

```
Enter first number:
10
Choose symbol (+ - * /):
+
Enter second number:
5
Result: 15
```

It is still in develpment.....