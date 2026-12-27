# Java basics

Last reviewed: 2026-12-26

Short refreshers on the Java you use every day. Start at the top, or jump to what you've forgotten.

**Status:** `string-methods` is a draft with one exercise. A lesson's name becomes a link when you
can open it. Everything else here is a plan, and may change when the lesson is written.

## How to use this folder
1. Pick a lesson below and open its folder.
2. Read `lesson.md`: one idea, one example, and one common mistake.
3. Open the Java file it names, and replace each `TODO`.
4. Run the tests, read what they say, and try again.

**Short on time?** Do only the lessons marked ⭐. They're the main path, which continues in
[collections](../collections/README.md) and ends with your first stream in
[streams](../streams/README.md). Nothing on it needs a lesson that's off it.

**Going in order?** "After" names the lessons to do first. A few are further down or in another
section, so come back to those.

Jump to: [Values and text](#1-values-and-text) · [Flow and methods](#2-flow-and-methods) ·
[Objects and types](#3-objects-and-types) · [When things go wrong](#4-when-things-go-wrong) ·
[Reusable code](#5-reusable-code-and-the-library)

## 1. Values and text

⭐ **[`string-methods`](string-methods/lesson.md)** (warm-up)
- **Open:** [lesson](string-methods/lesson.md) ·
  [exercises](string-methods/src/main/java/StringMethods.java) ·
  [tests](string-methods/src/test/java/StringMethodsTest.java)
- **After this, I can** pull the part I need out of a piece of text.
- **Covers:** `length`, `charAt`, `indexOf`, and `substring`
- **Common mistake:** forgetting that `indexOf` returns -1 when there's no match
- **Exercise idea:** get the artist from `"Artist - Song"`

⭐ **`string-checks`** (warm-up, after `string-methods`)
- **After this, I can** answer a yes-or-no question about a piece of text.
- **Covers:** `contains`, `startsWith`, `endsWith`, `isBlank`, and `equalsIgnoreCase`
- **Common mistake:** expecting `contains("jazz")` to find `"Jazz"`
- **Exercise idea:** is this song title a live version?

⭐ **`string-cleanup`** (warm-up, after `string-checks`)
- **After this, I can** turn messy input into text I can compare.
- **Covers:** `strip`, `toLowerCase`, `replace`, and `split`
- **Common mistake:** calling `name.strip()` and ignoring the result, since a `String` never changes
- **Exercise idea:** tidy a genre typed as `"  JAZZ "`

**`string-building`** (core, after `string-methods` and `loops`)
- **After this, I can** build text from many pieces.
- **Covers:** `+`, `String.join`, `repeat`, and `StringBuilder`
- **Common mistake:** a separator left over at the end
- **Exercise idea:** print a numbered set list

**`text-formatting`** (core, after `string-methods`)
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

⭐ **`equality`** (core, after `string-methods`)
- **After this, I can** choose between `==` and `equals`.
- **Covers:** primitives, references, wrappers, and `Objects.equals`
- **Common mistake:** `==` on two `Integer` values, which works for 100 and fails for 1000
- **Exercise idea:** find out whether two bookings are for the same artist

## 2. Flow and methods

⭐ **`conditions`** (warm-up)
- **After this, I can** replace nested `if`s with early returns.
- **Covers:** `if`, `else`, `&&`, `||`, `!`, `? :`, and returning early
- **Common mistake:** checking the wide case first, so the narrow one never runs
- **Exercise idea:** pick a ticket price by age

⭐ **`loops`** (warm-up, after `conditions`)
- **After this, I can** choose the loop that fits the job.
- **Covers:** `for`, for-each, `while`, `break`, and `continue`
- **Common mistake:** `<=` where `<` was meant, which goes one step too far
- **Exercise idea:** count the nights that sold out

**`parameters`** (core, after `loops` and `classes`)
- **After this, I can** predict what a method can change for its caller.
- **Covers:** passing by value, references, changing an object, and replacing it
- **Common mistake:** giving a parameter a new value, and expecting the caller to see it
- **Exercise idea:** apply a discount, and decide what the method should return

**`overloading`** (core, after `parameters`)
- **After this, I can** offer one method name for different inputs.
- **Covers:** overloads, varargs, and how Java picks one
- **Common mistake:** expecting Java to pick by the object, when it picks by the variable's type
- **Exercise idea:** book a seat by its number, or by row and letter

## 3. Objects and types

⭐ **`classes`** (warm-up, after `conditions`)
- **After this, I can** keep data together with the rules that protect it.
- **Covers:** fields, constructors, methods, `this`, `private`, and `toString`
- **Common mistake:** `name = name` in a constructor, which sets nothing without `this`
- **Exercise idea:** a venue that can't sell more seats than it has

**`static-and-access`** (core, after `classes`)
- **After this, I can** decide what belongs to the class and what belongs to each object.
- **Covers:** `static`, constants, `public`, `private`, and package access
- **Common mistake:** a `static` field that every object shares by accident
- **Exercise idea:** ticket numbers that count up

**`packages`** (core, after `static-and-access`)
- **After this, I can** organize classes so each part shares only what it should.
- **Covers:** `package`, `import`, static imports, and module imports
- **Common mistake:** expecting `import venue.*` to include `venue.tickets`
- **Exercise idea:** split a venue program into two packages

**`equals-and-hashcode`** (core, after `classes`, `equality`, and `sets`)
- **After this, I can** make two objects with the same data count as equal.
- **Covers:** `equals`, `hashCode`, `Objects.hash`, and why they come as a pair
- **Common mistake:** writing `equals` without `hashCode`, so a `HashSet` keeps both copies
- **Exercise idea:** spot an artist who was added twice

⭐ **`enums-and-switch`** (warm-up)
- **After this, I can** handle each choice in a fixed set.
- **Covers:** `enum`, `values`, `switch` expressions, and `yield`
- **Common mistake:** a `default` that hides a choice someone adds later
- **Exercise idea:** opening hours for each kind of day

⭐ **`records`** (warm-up, after `classes` and `equality`)
- **After this, I can** model data that doesn't change.
- **Covers:** `record`, accessors, checks in a compact constructor, and the free `equals`
- **Common mistake:** a record that holds a list someone else can still change
- **Exercise idea:** a ticket that refuses a negative price

⭐ **`interfaces`** (core, after `classes`)
- **After this, I can** write code that works with any class that keeps a promise.
- **Covers:** `interface`, `implements`, `@Override`, and `default` methods
- **Common mistake:** leaving `public` off the method that keeps the promise
- **Exercise idea:** run a show of anything that can be performed

**`composition`** (core, after `interfaces`)
- **After this, I can** choose between extending a class and holding one.
- **Covers:** `extends`, `super`, overriding, and passing work to a field
- **Common mistake:** extending a class only to reuse its code
- **Exercise idea:** a playlist that counts its plays

**`sealed-types`** (stretch, after `records`, `interfaces`, and `enums-and-switch`)
- **After this, I can** handle every kind of a type, and let the compiler check that I did.
- **Covers:** `sealed`, `permits`, type patterns, record patterns, and `when`
- **Common mistake:** a wide pattern above a narrow one, which doesn't compile
- **Exercise idea:** price three kinds of booking

## 4. When things go wrong

**`stack-traces`** (warm-up)
- **After this, I can** find the line that caused a failure.
- **Covers:** the message, my lines and library lines, and `Caused by`
- **Common mistake:** reading only the top, and missing the last `Caused by`
- **Exercise idea:** name the line that broke a booking

**`debugger`** (warm-up, after `stack-traces` and `loops`)
- **After this, I can** pause a program in IntelliJ and see its values.
- **Covers:** breakpoints, stepping over and into, evaluating, and conditions on a breakpoint
- **Common mistake:** stepping over the call that has the bug
- **Exercise idea:** find out why a total is one too high

⭐ **`null-handling`** (warm-up, after `string-checks` and `classes`)
- **After this, I can** stop a `NullPointerException` where it starts.
- **Covers:** `null` checks, `Objects.requireNonNull`, and `Objects.requireNonNullElse`
- **Common mistake:** putting a `null` `Integer` into an `int`
- **Exercise idea:** show "Unknown artist" when there's no name

**`optional`** (core, after `null-handling` and `lambdas`)
- **After this, I can** return "maybe nothing" in a way the caller can't miss.
- **Covers:** `ofNullable`, `map`, `orElse`, `orElseGet`, and `orElseThrow`
- **Common mistake:** slow work inside `orElse`, which runs even when it isn't needed
- **Exercise idea:** find an artist's next show, if there is one

⭐ **`exceptions`** (core, after `classes`)
- **After this, I can** choose what to throw, what to catch, and what to leave alone.
- **Covers:** `throw`, `try`, `catch`, `finally`, checked and unchecked, and keeping the cause
- **Common mistake:** an empty `catch`, which hides the problem
- **Exercise idea:** refuse a seat that doesn't exist

**`try-with-resources`** (core, after `exceptions` and `interfaces`)
- **After this, I can** close files and connections, even after an error.
- **Covers:** `AutoCloseable`, closing order, and suppressed exceptions
- **Common mistake:** calling `close` on the last line, which an error skips
- **Exercise idea:** a sound desk that always switches off

## 5. Reusable code and the library

**`generic-methods`** (core, after `lists-and-arrays` and `interfaces`)
- **After this, I can** write one method that works for many types.
- **Covers:** type parameters, how Java works them out, and generic records
- **Common mistake:** a plain `List` with no type, which fails later and somewhere else
- **Exercise idea:** the last item of any list

**`generic-bounds`** (stretch, after `generic-methods`)
- **After this, I can** say which types a method accepts.
- **Covers:** `<T extends ...>`, `? extends`, `? super`, and `Comparable`
- **Common mistake:** expecting a `List<Integer>` to be a `List<Number>`
- **Exercise idea:** add up a list of any kind of number

**`dates-and-times`** (core, after `string-methods`)
- **After this, I can** calculate with dates and times.
- **Covers:** `LocalDate`, `LocalTime`, `LocalDateTime`, `Duration`, and formatting
- **Common mistake:** calling `date.plusDays(1)` and ignoring the result
- **Exercise idea:** when does a show end, if it runs past midnight?

**`files`** (core, after `try-with-resources` and `lists-and-arrays`)
- **After this, I can** read and write a text file.
- **Covers:** `Path`, `Files.readString`, `writeString`, `readAllLines`, and `exists`
- **Common mistake:** a path that works only from one folder
- **Exercise idea:** load a set list, one song per line

**`regex-basics`** (stretch, after `string-cleanup`)
- **After this, I can** describe a simple text pattern.
- **Covers:** character classes, `+`, `?`, groups, `matches`, and `Pattern`
- **Common mistake:** expecting `matches` to find part of the text, when it needs all of it
- **Exercise idea:** check a seat code such as `B12`

**`first-junit-test`** (core, after `exceptions`)
- **After this, I can** write a test that fails for the right reason.
- **Covers:** `@Test`, `assertEquals`, `assertThrows`, and arrange, act, assert
- **Common mistake:** swapping the expected and actual values, which makes the message wrong
- **Exercise idea:** catch the bug in a finished method

## Too small for a lesson
Taught inside the lessons above where they fit: `var`, `Math`, JShell, and compact source files.

Next: [Java collections](../collections/README.md)
