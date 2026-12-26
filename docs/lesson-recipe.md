# Lesson recipe

Last reviewed: 2026-12-26

How every lesson is made, so effort goes into the topic and not the format. In Claude Code, run
`/new-lesson <topic>`.

## Steps
1. **Choose.** Take a topic from the [curriculum](curriculum.md). Write one sentence: "After
   this, I can ...". If it needs an "and", consider two lessons.
2. **Source.** Read two entries from [sources](sources.md), one of them official. Note each
   license.
3. **Outline.** List the exercises, each with the one new thing it adds. **Stop for Mike's OK.**
4. **Write the solution and tests first,** then remove the answers to make the starter.
5. **Write the lesson page** from the template below.
6. **Check** with the list at the end.
7. **Try it.** Mike does the session, and his notes improve the lesson or this recipe.

## The exercises
Six by default, each a method of 10 lines or fewer:
- **1 and 2, warm-up:** nearly the same as the example.
- **3 and 4, core:** the idea in a new situation.
- **5, trap:** the common mistake from the page, waiting to happen.
- **6, stretch:** combines this lesson with an earlier one. Optional.

## The starter
- It compiles, and each `TODO` throws `UnsupportedOperationException`, so a test fails because the
  work isn't done and not for a confusing reason.
- The comment says what to return, with one example. It doesn't name the method to use.

## The tests
- Two to four per exercise: a normal case, an edge case such as an empty list, and the trap.
- Names read as sentences: `returnsEmptyListWhenNoSongMatches`.
- They check the result, not how it was done, so any correct answer passes.

## Page template
Copy this into `lesson.md`. One page: 400 words or fewer, without code.

````markdown
---
(header fields: see docs/architecture.md, "The lesson header")
---
# <Title>

**After this, you can** <one skill>.

## The idea
<Two or three short paragraphs in plain words. Why it exists before how it works.>

## Example
<One complete example that runs, then the output it prints.>

## Watch out
<One common mistake: the wrong code, what happens, and the fix.>

## Cheat sheet
<Up to 8 methods or imports, one line each.>

## Your turn
Open `<file>` and run `<command>`.
1. <Exercise name>: <one line>

<details><summary>Hint for 1</summary>
<A question or a nudge, never the answer.>
</details>

## Check yourself
<Three questions to answer from memory.>

## Sources
<Links, with credit and license for anything adapted.>
````

## Ready checklist
- [ ] All tests pass against `src/solution`.
- [ ] Every exercise fails against the starter.
- [ ] The example was run, and the output shown is real.
- [ ] Each claim about Java's behavior matches the official docs or a test.
- [ ] Nothing is copied from a "Read and link only" source.
- [ ] It names no idea that an earlier lesson in `needs` hasn't taught.
- [ ] The header is complete and the id is new.
