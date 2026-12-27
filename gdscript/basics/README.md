# GDScript basics

Last reviewed: 2026-12-26

For complete beginners: no programming needed. Start at the top.

**Status:** `variables` is a draft with one exercise. A lesson's name becomes a link when you can open
it. Everything else here is a plan, and may change when the lesson is written.

**[`variables`](variables/lesson.md)** (warm-up)
- **Open:** [lesson](variables/lesson.md) · [exercises](variables/exercises.gd) ·
  [tests](variables/tests.gd)
- **After this, I can** store a value and change it.
- **Common mistake:** putting text in a variable that started as a number
- **Exercise idea:** take damage away from health

**`functions`** (warm-up, after `variables`)
- **After this, I can** give a set of steps a name and reuse it.
- **Common mistake:** forgetting `return`, so the answer never comes back
- **Exercise idea:** work out the price of several potions

**`conditions`** (warm-up, after `functions`)
- **After this, I can** make the game choose what to do.
- **Common mistake:** `=` where `==` was meant
- **Exercise idea:** is the player still alive?

**`arrays-and-loops`** (warm-up, after `conditions`)
- **After this, I can** do something with every item in a list.
- **Common mistake:** asking for the item at `size()`, which is one past the end
- **Exercise idea:** total the coins from each level

**`nodes-and-scripts`** (core, after `functions`)
- **After this, I can** move something on screen with a script.
- **Common mistake:** leaving out `delta`, so the speed depends on the computer
- **Exercise idea:** slide a coin across the screen
- **Checked by eye:** a small scene and a list of what you should see, with no tests

**`signals`** (core, after `nodes-and-scripts`)
- **After this, I can** make one part of a game react to another.
- **Common mistake:** writing the function but never connecting the signal
- **Exercise idea:** raise the score when a coin is collected
- **Checked by eye,** the same way

Back to [setup](../README.md)
