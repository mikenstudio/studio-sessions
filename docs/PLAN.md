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
1. **PR 3, the first lesson end to end:** `modern-java`, in two steps.
   - The Gradle setup, CI, the worked example, and **one** exercise. Mike tries it.
   - The other five exercises, `/review-lesson`, a full session, and fixes to the recipe.
2. **PR 4, the path to streams:** `collections-refresher`, `lambdas`, and `streams-basics`, one at a
   time, with the recipe corrected by what PR 3 taught us.
3. **PR 5, the index:** a script that builds the lesson list from each lesson's header.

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
- [ ] Are 6 exercises right for 30 to 45 minutes? Check after PR 3.
- [ ] Do the Shapes give away too much or too little? Check after PR 3.
- [ ] Is `practice` pushed or kept on this machine? Default: pushed, so it's backed up and public.
- [ ] After streams, which comes first: more Java basics or Spring testing?

## Done
- **PR 1, planning docs** (2026-12-26): the plan, curriculum, sources, recipe, and ideas.
