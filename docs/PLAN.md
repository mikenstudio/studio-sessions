# Plan

Last reviewed: 2026-12-26

## Goal
A practice system I use every week, where adding a good lesson is quick because the recipe does
the heavy lifting. It's for me first, and written so it can be shared.

Java comes first, to prove the formula. Other languages reuse it once it works.

## Now
**PR 2, the lesson formula:** a clearer recipe, a quality guide, session notes, and a
`review-lesson` skill.

## Next
1. **PR 3, a one-exercise trial:** the Gradle setup, CI, and `modern-java` with its worked example
   and **one** exercise. It merges as `draft`, and Mike tries it on `practice`.
   - **Add Dependabot here,** with the first dependencies: turn on alerts and security updates, and
     copy the `dependency-graph.yml` idea from miken-studio so alerts cover what Gradle resolves.
     Monthly version updates can wait until there's enough to update.
2. **PR 4, the full first lesson:** fixes from the trial, the other five exercises, and
   `/review-lesson`. Then a full session, and fixes to the recipe.
3. **PR 5, the path to streams:** `collections-refresher`, `lambdas`, and `streams-basics`, one at a
   time, with the recipe corrected by what PR 4 taught us.
4. **PR 6, the index:** a script that builds the lesson list from each lesson's header.

## Later
- A styled lesson page, once two lessons are `ready`. Styling a format that's still moving means
  doing it twice.
- The rest of [Java basics](curriculum.md#java-basics), chosen by what I miss in practice.
- A second language, once the four Java lessons are `ready` and the recipe has stopped changing.
- Search and navigation, then the website, accounts, and rewards (see [ideas.md](ideas.md)).

## How we iterate
Build one small thing, use it for a real session, then change the system:

outline → Mike's OK → build → tests → `/review-lesson` → **Mike's session** → notes → better recipe

- Every session gets an entry in [lesson-notes.md](lesson-notes.md), which also says when a problem
  belongs in the recipe.
- Claude suggests changes to the recipe, and Mike approves them in a PR.
- A feature starts only when the one before it is in use.

## Open questions
- [ ] Are 6 exercises right for 30 to 45 minutes? Check after PR 4.
- [ ] Do the Shapes give away too much or too little? In particular, is "types only" enough help on
      exercises 5 and 6? Check after PR 4.
- [ ] Should `collections-refresher` (four structures) and `streams-basics` (six operations) be
      split? They look too big for one idea and 400 words. Decide when PR 5 is outlined.
- [ ] Is `practice` pushed or kept on this machine? Default: pushed, so it's backed up and public.
- [ ] After streams, which comes first: more Java basics or Spring testing?

## Done
- **PR 1, planning docs** (2026-12-26): the plan, curriculum, sources, recipe, and ideas.
