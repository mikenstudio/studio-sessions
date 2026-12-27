---
id: gdscript-basics-variables
title: "Variables: store and change a value"
language: gdscript
section: basics
order: 10
level: warm-up
minutes: 15
needs: []
tags: [variables, numbers]
status: draft
recipe: 1
checked: 2026-12-26
---
# Variables: store and change a value

**After this, you can** store a value and change it.

## The idea
A game has to remember things: the score, the player's health, or how many coins are left. A
**variable** is a name for one value, so you can use it later and change it.

`var score := 100` makes a variable called `score` that starts at 100. After that, `score = 50`
replaces the value, and `score += 10` adds to it.

Every value has a **type**, the kind of thing it is. A whole number is an `int`, and text is a
`String`. The `:=` tells Godot to work out the type from the first value and keep it.

```mermaid
flowchart LR
    A["score is 100"] -->|"add 25"| B["score is 125"]
    B -->|"add 10"| C["score is 135"]
```

## Example
**Goal:** add bonus points to a score.
**In and out:** `int, int` → `int`

1. Start a total from the score.
2. Add the bonus to the total.
3. Send the total back.

```gdscript
extends Node


func add_bonus(score: int, bonus: int) -> int:
	var total := score
	total += bonus
	return total


func _ready() -> void:
	print(add_bonus(100, 25))
```

A **function** (`func`) is a named set of steps. The values in the parentheses go in, and `return`
sends one back. The lines that belong to it are indented with a tab.

`extends Node` and `_ready` are how Godot starts this script in a game. You can ignore them for now.

What does it print? Decide before you look.

<details><summary>Output</summary>

`125`. The total starts at 100, and `+=` adds 25 to it.

</details>

## Watch out
`:=` keeps the type of the first value, so this doesn't run:

```gdscript
var health := 100
health = "full"
```

Godot says `Cannot assign a value of type "String" as "int"`. Use a second variable for the text:

```gdscript
var health := 100
var health_label := "full"
```

## Cheat sheet
- `var lives := 3`: make a variable, and keep its type
- `lives = 5`: replace the value
- `lives += 1`: add to it
- `lives -= 1`: take away from it
- `print(lives)`: show it in the output
- `# note`: a comment, which Godot skips

## Your turn
Open [exercises.gd](exercises.gd). In Rider, pick **variables** beside the Run button and run it. The
tests are in [tests.gd](tests.gd).

Or use the terminal, from the `gdscript` folder:

```powershell
.\test.ps1 variables
```

Each `TODO` describes the shape of the answer.
1. Take damage: work out the health that's left.

<details><summary>Hint for 1</summary>

The example makes a value bigger. Which line did that, and what would make the value smaller?

</details>

## Check yourself
1. What's the difference between `=` and `+=`?
2. What does `:=` decide for you?
3. What does `return` do?

## Sources
Read for facts, with nothing copied:
- [GDScript reference](https://docs.godotengine.org/en/4.8/tutorials/scripting/gdscript/gdscript_basics.html)
  and [static typing](https://docs.godotengine.org/en/4.8/tutorials/scripting/gdscript/static_typing.html),
  Godot docs, CC BY 3.0
