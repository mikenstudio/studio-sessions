# Plan

Last reviewed: 2026-12-26

## Goal
A practice system I use every week, where adding a good lesson is quick because the recipe does
the heavy lifting. It's for me first, and written so it can be shared.

Java comes first, to prove the formula. Other languages reuse it once it works.

## Now
**PR 4, a one-exercise trial:** the Gradle setup, "Getting started" in the README, CI, and
`string-methods` with its worked example and **one** exercise. It merges as `draft`, and Mike tries
it on `practice`.
- **So far:** the layout, links, and Run button worked in IntelliJ.
- **Why `string-methods`:** it needs no other lesson, so the trial tests the layout and nothing else.
- **CI checks both ways:** the solution passes every test, and every starter test stops at its
  `TODO`. The second check catches an answer that reaches `main` by accident.
- **What it can judge:** the layout, the page, and the failure messages. One warm-up can't show
  whether the help fades well.

**PR 5, Dependabot,** during the trial: alerts, security updates, and the `dependency-graph.yml` idea
from miken-studio, so alerts cover what Gradle resolves. It's separate because that workflow needs
write access. Monthly version updates can wait until there's enough to update.

## Next
1. **Batch 1:** fixes from the trial and the rest of `string-methods`, then a full session. Then
   `string-checks` and `string-cleanup`, with the recipe corrected by what we learned.
   - **Fewer spoilers:** for exercises 2 to 6, Mike approves only the goal and the one new thing, and
     `/review-lesson` checks the solutions. The `new-lesson` skill changes to match.
2. **Batch 2:** the rest of section 1, values and text, except `string-building`, which comes after
   `loops`.
3. **The index:** a script that builds the lesson list from each lesson's header.

## Later
- The rest of the [Java map](curriculum.md#java): the main path first, then what I miss in practice.
- A styled lesson page, once two lessons are `ready`. Styling a format that's still moving means
  doing it twice.
- A second language, once the main path is `ready` and the recipe has stopped changing.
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
- **PR 3, the Java map** (2026-12-26): every lesson in [basics](../java/basics/README.md),
  [collections](../java/collections/README.md), and [streams](../java/streams/README.md). The content
  is planned far ahead, because a full map shows gaps and lessons that are too big. The lesson
  format isn't, because only a session can improve it.
- **PR 2, the lesson formula** (2026-12-26): a clearer recipe, a quality guide, session notes, and a
  `review-lesson` skill.
- **PR 1, planning docs** (2026-12-26): the plan, curriculum, sources, recipe, and ideas.
