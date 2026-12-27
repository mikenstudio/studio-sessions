# Lesson recipe

Last reviewed: 2026-12-26 · Recipe version: 1

How every lesson is made, so effort goes into the topic and not the format. In Claude Code, run
`/new-lesson <topic>`. What makes a lesson *good* is in [lesson-quality.md](lesson-quality.md).

## The formula
1. **Tool:** what it is, and why it exists.
2. **Worked example:** the goal, the types, the steps in plain words, the code, and the output.
3. **Your turn:** new problems that need the same tool, with less help each time.
4. **Quick tests:** proof that it works, plus a few edge cases.

[Why this order](sources.md#why-the-lessons-work-this-way) has the research behind it.

## Steps
1. **Choose.** Take a topic from the [curriculum](curriculum.md). Write one sentence: "After
   this, I can ...". **One idea per lesson:** if the sentence needs two verbs, or the page can't
   fit the word limit, split it.
2. **Source.** Read two entries from [sources](sources.md), one of them official. Note each
   license.
3. **Outline.** List the exercises, each with its one new thing, its Shape, and what it changes
   from the example. **Stop for Mike's OK.**
4. **Write the solution and tests first,** then remove the answers to make the starter.
5. **Write the lesson page** from the template below.
6. **Check** with the list at the end, then run `/review-lesson <lesson>` and fix what it finds.
7. **Try it.** Mike does the session and logs it in [lesson-notes.md](lesson-notes.md). His notes
   improve the lesson or this recipe.

### The first lesson of a new kind
Try the format on one exercise, so a bad format costs one and not six:
1. Build the example and **one** exercise, with its part of the page.
2. Run its tests against the solution and the starter, so a broken test never looks like your
   mistake.
3. Merge it to `main` as `draft`, then Mike tries it on `practice` and logs it.
4. Fix what the trial showed and write the rest in a second PR. `/review-lesson` runs there, on the
   full lesson.

## The worked example
It shows the thinking, not only the code:
- **Goal:** one sentence.
- **In and out:** the types, such as `Genre` → `String`.
- **Steps:** two to four, in plain words. Repeat them as comments in the code when it's longer than
  a few lines.
- **Code:** complete, and it runs.
- **Predict:** ask what it prints, with the real output hidden under a click.

## The exercises
Six by default, each a method of 10 lines or fewer. Help fades as they go:
- **1 and 2, warm-up:** change **one** thing from the example. Shape: types, flow, and a question.
- **3 and 4, core:** change **two or more**. Shape: types and a question.
- **5, trap:** the common mistake from the page, waiting to happen. Shape: types only.
- **6, stretch:** combines this lesson with an earlier one, or two parts of this lesson if nothing
  comes before it. Optional. Shape: types only.

**What counts as a change:** the data, the result type, or the steps. New names alone don't count.
If renaming variables in the example solves exercise 3 or later, it's too close.

### The Shape
A Shape tells you what kind of answer is expected, without giving it away:
- **Types:** what goes in and what comes out.
- **Flow:** the steps in plain words.
- **Question:** the one decision to think through.

**Types only is meant to be bare.** The method's signature already shows the types, so exercises 5
and 6 rely on the comment's description and example. The page's hint is there if you're stuck.

A Shape never names the method, keyword, or syntax to use. It goes in the starter's comment, where
you look while coding, and isn't repeated on the page.

## The starter
- It compiles, and every `TODO` fails its tests with a clear "not done yet" error.
- The comment says what to return, gives one example, and then the Shape.

## The tests
- Two to four per exercise: a normal case, an edge case such as an empty list, and the trap.
- At least one uses different values from the comment's example, so a hard-coded answer fails.
- Data is small enough to check by eye.
- Names read as sentences: `returnsEmptyListWhenNoSongMatches`.
- They check the result, not how it was done, so any correct answer passes.
- A likely mistake gets a message that points at the cause, not at the answer.
- No speed or large-data tests. Big O can come later, in stretch lessons.

## The look
- The sections always come in the template's order, so readers know where to look.
- One small Mermaid diagram per lesson, with six boxes or fewer. It shows the flow or how the data
  changes, and the text still makes sense without it.
- Short paragraphs, and code lines of 80 characters or fewer, so nothing scrolls on a phone.

## Page template
Copy this into `lesson.md`. One page: 400 words or fewer, without code, hints, or the header.
Every exercise gets a hint. The trap's hint doesn't say there's a trap.

`````markdown
---
(header fields: see docs/architecture.md, "The lesson header")
---
# <Title>

**After this, you can** <one skill>.

## The idea
<Two or three short paragraphs in plain words. Why it exists before how it works.>

<One small diagram.>

## Example
**Goal:** <one sentence>
**In and out:** `<type>` → `<type>`

1. <Step in plain words>
2. <Step in plain words>

<One complete example that runs.>

What does it print? Decide before you look.

<details><summary>Output</summary>
<The real output, and one line on why.>
</details>

## Watch out
<One common mistake: the wrong code, what happens, and the fix.>

## Cheat sheet
<Up to 8 methods or imports, one line each.>

## Your turn
Open [<file>](<path>). In IntelliJ, pick **<lesson>** beside the Run button once, then press
`Shift+F10` from any file. The tests are in [<test file>](<path>).

Or use the terminal: `<command>`. Each `TODO` describes the shape of the answer.
1. <Exercise name>: <one line>

<details><summary>Hint for 1</summary>
<A question or a nudge, never the answer.>
</details>

## Check yourself
<Three questions to answer from memory.>

## Sources
<Links, with credit and license for anything adapted.>
`````

## A small model
Copy the pattern, not the content. The first finished lesson replaces this section.

**The example.** Goal: describe the mood of a genre. In and out: `Genre` → `String`.
1. Look at the genre.
2. Pick the mood that matches it.
3. Return that mood.

```java
enum Genre { ROCK, JAZZ, FOLK }

String moodFor(Genre genre) {
    return switch (genre) {
        case ROCK -> "loud";
        case JAZZ -> "smooth";
        case FOLK -> "cozy";
    };
}
```

**A core exercise.** It changes the data (a record, not one value), the result type, and the steps
(the chosen value isn't the answer yet).

```java
enum TicketType { STANDARD, VIP }

record Ticket(TicketType type, int seats) {}

/**
 * TODO 3: Return the total price of a ticket order.
 * A STANDARD seat costs 20, and a VIP seat costs 50.
 * Example: 2 VIP seats -> 100
 *
 * Types: Ticket -> int
 * Question: what do you need to know before you can use the number of seats?
 */
static int total(Ticket ticket) {
    throw new UnsupportedOperationException("TODO 3: total");
}
```

**Its tests:** `multipliesPriceBySeats` (3 standard seats, 60), `usesVipPriceForVipTickets`
(1 VIP seat, 50), and `returnsZeroForNoSeats`.

## Java details
Everything above works for any language. Each language gets its own section like this one.
- An unfinished method throws `UnsupportedOperationException`, and its message starts with its
  `TODO`, such as `TODO 3: total`. `checkStarter` looks for that.
- Tests use JUnit, one test class per lesson, with a `@Nested` group for each exercise.
- The Run button comes from `.run/<lesson>.run.xml`. Copy one from another lesson, and change its
  name and its task.
- The comment above the starter's class gives the two shortcuts: `Shift+F10` to run the tests, and
  `Ctrl+Shift+T` to see them.
- In the section's `README.md`, link the lesson's name, and add its **Open** line: the lesson, the
  exercises, and the tests.
- Folders are in [architecture.md](architecture.md#folders-decided-2026-12-26). Versions are there
  too.

## GDScript details
- An unfinished function calls `push_error("TODO 1: take_damage")`, then returns a value of the right
  type. The test runner looks for that `TODO`.
- Tests are functions in `tests.gd` named `test_<exercise number>_<what it checks>`. Each calls
  `check.equal(actual, expected, hint)`.
- Don't use `class_name` in lesson files. The starter and the solution would claim the same name.
- The Run button comes from `gdscript/.run/<lesson>.run.xml`. Copy one, and change both names.
- Lessons with something to look at use a small scene and a "what you should see" list, not tests.
- These lessons are for beginners, so explain words like *function* and *type* the first time.
- Commit the `.uid` file that Godot makes beside each script. Godot uses it to track the file.

## Ready checklist
A full lesson can merge as `draft` once everything but the last item is done. The last one makes it
`ready`. A one-exercise trial can merge as `draft` without the last two.
- [ ] All tests pass against the solution. In Java: `.\gradlew.bat test -Psolution`.
  In GDScript: `.\test.ps1 -Solution`
- [ ] Every test fails against the starter. In Java: `.\gradlew.bat checkStarter`.
  In GDScript: `.\test.ps1 -CheckStarter`
- [ ] The section's `README.md` links to it, and its Run button works.
- [ ] The example was run, and the output shown is real.
- [ ] Each claim about the language matches the official docs or a test.
- [ ] Nothing is copied from a "Read and link only" source.
- [ ] Every idea it uses is explained on the page or taught by a lesson in `needs`.
- [ ] Every exercise has a Shape with the right amount of help, and follows the change rule.
- [ ] The header is complete, and the id is new.
- [ ] `/review-lesson` found no score of 1.
- [ ] Mike did the full session, it's in the notes, and no score of 1 is left unfixed.
