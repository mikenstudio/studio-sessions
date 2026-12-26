# Plan

Last reviewed: 2026-12-26

## Goal
A practice system I use every week, where adding a good lesson is quick because the recipe does
the heavy lifting. It's for me first, and written so it can be shared.

Java comes first, to prove the formula. Other languages reuse it once it works.

## Now
**PR 3, the Java basics outline:** the [lesson list](../java/basics/README.md), with detail for
section 1, and the [route a learner takes](architecture.md#the-route-a-learner-takes-decided-2026-12-26).

**PR 4, a one-exercise trial,** built alongside it: the Gradle setup, "Getting started" in the
README, CI, and `string-methods` with its worked example and **one** exercise. It merges as `draft`,
and Mike tries it on `practice`.
- **Why `string-methods`:** it needs no other lesson, so the trial tests the layout and nothing else.
  It replaces `modern-java`, which needs records, enums, and `switch` at once.
- **Add Dependabot here,** with the first dependencies: turn on alerts and security updates, and
  copy the `dependency-graph.yml` idea from miken-studio so alerts cover what Gradle resolves.
  Monthly version updates can wait until there's enough to update.

## Next
1. **Batch 1, strings:** fixes from the trial and the rest of `string-methods`, then a full session.
   Then `string-cleanup` and `string-building`, with the recipe corrected by what we learned.
2. **Batch 2:** the rest of section 1, values and text.
3. **The index:** a script that builds the lesson list from each lesson's header.

## Later
- Sections 2 to 5 of Java basics, or the [path to streams](curriculum.md#path-to-streams), chosen by
  what I miss in practice.
- A styled lesson page, once two lessons are `ready`. Styling a format that's still moving means
  doing it twice.
- A second language, once the path to streams is `ready` and the recipe has stopped changing.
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
- [ ] Should `collections-refresher` (four structures) and `streams-basics` (six operations) be
      split? They look too big for one idea and 400 words. Decide when they're outlined.
- [ ] Is `practice` pushed or kept on this machine? Default: pushed, so it's backed up and public.
- [ ] After section 1, which comes first: more Java basics or the path to streams?

## Done
- **PR 2, the lesson formula** (2026-12-26): a clearer recipe, a quality guide, session notes, and a
  `review-lesson` skill.
- **PR 1, planning docs** (2026-12-26): the plan, curriculum, sources, recipe, and ideas.
