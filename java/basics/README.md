# Java basics

Last reviewed: 2026-12-26

Short refreshers on the Java you use every day. Start at the top, or jump to what you've forgotten.

**Status:** no lesson is built yet. `string-methods` is first. A lesson's name becomes a link when
you can open it.

## How to use this folder
1. Pick a lesson below and open its folder.
2. Read `lesson.md`: one idea, one example, and one common mistake.
3. Open the Java file it names, and replace each `TODO`.
4. Run the tests, read what they say, and try again.

## 1. Values and text
The first lessons to be built, so they have the most detail. The exercise ideas may change when
each lesson is written.

**`string-methods`** (warm-up)
- **After this, I can** pull the part I need out of a piece of text.
- **Covers:** `length`, `charAt`, `contains`, `startsWith`, `indexOf`, and `substring`
- **Common mistake:** forgetting that `indexOf` returns -1 when there's no match
- **Exercise idea:** get the artist from `"Artist - Song"`

**`string-cleanup`** (warm-up, after `string-methods`)
- **After this, I can** turn messy input into text I can compare.
- **Covers:** `strip`, `isBlank`, `toLowerCase`, `equalsIgnoreCase`, `replace`, and `split`
- **Common mistake:** calling `name.strip()` and ignoring the result, since a `String` never changes
- **Exercise idea:** tidy a genre typed as `"  JAZZ "`

**`string-building`** (core, after `string-methods`)
- **After this, I can** build text from many pieces.
- **Covers:** `+`, `String.join`, `repeat`, and `StringBuilder`
- **Common mistake:** a separator left over at the end
- **Exercise idea:** print a numbered set list

**`text-formatting`** (core, after `string-building`)
- **After this, I can** lay out text with values in the right places.
- **Covers:** `formatted`, `%s`, `%d`, `%.2f`, and text blocks
- **Common mistake:** a placeholder that doesn't match its value's type, which fails only when the
  code runs
- **Exercise idea:** print a ticket with its price lined up

**`number-types`** (warm-up)
- **After this, I can** predict the result of whole-number and decimal math.
- **Covers:** `int`, `long`, `double`, division, `%`, casting, and overflow
- **Common mistake:** `1 / 2` is `0`, even when it's stored in a `double`
- **Exercise idea:** the percentage of seats sold

**`exact-decimals`** (core, after `number-types`)
- **After this, I can** calculate money without rounding surprises.
- **Covers:** why `0.1 + 0.2` isn't `0.3`, `BigDecimal`, `compareTo`, scale, and rounding
- **Common mistake:** `new BigDecimal(0.1)` where `new BigDecimal("0.1")` was meant
- **Exercise idea:** split a bill between band members

**`equality`** (core, after `string-methods` and `number-types`)
- **After this, I can** choose between `==` and `equals`.
- **Covers:** primitives, references, wrappers, and `Objects.equals`
- **Common mistake:** `==` on two `Integer` values, which works for 100 and fails for 1000
- **Exercise idea:** find out whether two bookings are for the same artist

## 2. Flow and methods
- `conditions`: replace nested `if`s with early returns
- `loops`: choose between `for`, for-each, and `while`
- `parameters`: predict what a method can change for its caller
- `overloading`: offer one method name for different inputs, including varargs

## 3. Objects and types
- `classes`: keep data and the rules that protect it together, with fields and constructors
- `static-and-access`: decide what belongs to the class, and who can see it
- `packages`: organize classes, and import what another package shares
- `equals-and-hashcode`: make two objects with the same data count as equal
- `modern-java`: use a record and an enum to drive a `switch`
- `interfaces`: write code that works with any class that keeps a promise
- `composition`: choose between extending a class and holding one
- `sealed-types`: handle every case of a type, with pattern matching

## 4. When things go wrong
- `stack-traces`: find the line that caused a failure
- `debugger`: pause a program in IntelliJ and look inside
- `null-handling`: stop a `NullPointerException` where it starts
- `optional`: return "maybe nothing" without `null`
- `exceptions`: choose what to throw, what to catch, and what to leave alone
- `try-with-resources`: close files and connections, even after an error

## 5. Reusable code and the library
- `generic-methods`: write one method that works for many types
- `generic-bounds`: limit those types, with `extends`, `super`, and wildcards
- `dates-and-times`: work with dates, times, and durations in `java.time`
- `files`: read and write text with `Path` and `Files`
- `regex-basics`: match a simple pattern in text
- `first-junit-test`: write a test that fails for the right reason

## Too small for a lesson
Taught inside the lessons above where they fit: `var`, `Math`, `toString`, JShell, module imports,
and compact source files.

Next: [collections, streams, and everything else](../../docs/curriculum.md)
