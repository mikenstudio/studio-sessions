# Plan

Last reviewed: 2026-12-27

## Goal
A practice system I use every week, where adding a good lesson is quick because the recipe does
the heavy lifting. It's for me first, and written so it can be shared.

Java and GDScript share one recipe. Java has the full map, and GDScript starts small.

## Now
**The GDScript trial:** `variables` is on `main` as `draft` with **one** exercise. Next, Mike makes a
new `practice` branch from `main` and tries it there.
- **Why now** (decided 2026-12-26): Mike chose to start it early, and a second language shows
  which parts of the recipe only fit Java. This replaces waiting for the Java main path.
- **What to judge:** opening the folder in Rider, the Run button, and whether the page works for
  someone new to GDScript.

**Paused: the `string-methods` trial.** The lesson is on `main` as `draft` with one exercise.

**Dependabot,** during the trials: alerts, security updates, and the `dependency-graph.yml` idea
from miken-studio, so alerts cover what Gradle resolves. It's separate because that workflow needs
write access. Monthly version updates can wait until there's enough to update.

## Next
1. **Batch 1:** fixes from the trial and the rest of `string-methods`, then a full session. Then
   `string-checks` and `string-cleanup`, with the recipe corrected by what we learned.
   - **Fewer spoilers:** for exercises 2 to 6, Mike approves only the goal and the one new thing, and
     `/review-lesson` checks the solutions. The `new-lesson` skill changes to match.
2. **Batch 2:** the rest of section 1, values and text, except `string-building`, which comes after
   `loops`.
3. **GDScript basics:** the rest of `variables`, then `functions` and `conditions`, after its trial.
4. **The index:** a script that builds the lesson list from each lesson's header.

## Later
- The rest of the [Java map](curriculum.md#java): the main path first, then what I miss in practice.
- A styled lesson page, once two lessons are `ready`. Styling a format that's still moving means
  doing it twice.
- A third language, once lessons in both of these are `ready`.
- Search and navigation, then the website, accounts, and rewards (see [ideas.md](ideas.md)).

## How we iterate
Build a few small lessons, use them for real sessions, then change the system:

outline → Mike's OK → build → tests → `/review-lesson` → **Mike's session** → notes → better recipe

- **Batches of two or three lessons.** After each batch, fix the recipe, then
  [refresh](lesson-notes.md#changing-the-recipe) the lessons that fell behind it.
- Every session gets an entry in [lesson-notes.md](lesson-notes.md), which also says when a problem
  belongs in the recipe.
- Claude suggests changes to the recipe, and Mike approves them in a PR.
- A feature starts only when the one before it is in use.

## Open questions
- [ ] Are 6 exercises right for 30 to 45 minutes? Check after batch 1.
- [ ] Do the Shapes give away too much or too little? In particular, is "types only" enough help on
      exercises 5 and 6? Check after batch 1.
- [ ] Is `practice` pushed or kept on this machine? Default: pushed, so it's backed up and public.
- [ ] Does a refreshed lesson go back to `draft`? Probably, if its exercises change. Decide at the
      first refresh.

## Done
- **PR 6, CI for GDScript** (2026-12-27): the solution and starter checks run on every PR that
  changes more than docs, the same as Java.
- **PR 5, the GDScript setup** (2026-12-26): a `gdscript` folder that opens by itself in Rider, a
  small test runner, and `variables` with one exercise.
- **PR 4, the Gradle setup** (2026-12-26): "Getting started" in the README, CI, and `string-methods`
  with one exercise. The layout, links, and Run button worked in IntelliJ.
- **PR 3, the Java map** (2026-12-26): every lesson in [basics](../java/basics/README.md),
  [collections](../java/collections/README.md), and [streams](../java/streams/README.md). The content
  is planned far ahead, because a full map shows gaps and lessons that are too big. The lesson
  format isn't, because only a session can improve it.
- **PR 2, the lesson formula** (2026-12-26): a clearer recipe, a quality guide, session notes, and a
  `review-lesson` skill.
- **PR 1, planning docs** (2026-12-26): the plan, curriculum, sources, recipe, and ideas.
