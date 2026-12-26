# Plan

Last reviewed: 2026-12-26

## Goal
A practice system I use every week, where adding a good lesson is quick because the recipe does
the heavy lifting. It's for me first, and written so it can be shared.

## Now
**PR 1, planning docs:** this plan, the curriculum, the sources, the lesson recipe, and the ideas.

## Next
1. **PR 2, the first lesson end to end:** the Gradle setup, CI, and `modern-java`. It proves the
   recipe on one lesson before we make more.
2. **PR 3, the path to streams:** `collections-refresher`, `lambdas`, and `streams-basics`, with
   the recipe corrected by what PR 2 taught us.
3. **PR 4, the index:** a script that builds the lesson list from each lesson's header.

## Later
- The rest of [Java basics](curriculum.md#java-basics), chosen by what I miss in practice.
- A browsable page with search and navigation, then the website, accounts, and rewards (see
  [ideas.md](ideas.md)).

## How we iterate
Build one small thing, use it for a real session, then change the system.
- After each session, answer three questions: What dragged? What did I learn? What would I
  change?
- A problem seen in one lesson is fixed in that lesson. Seen in two, it's fixed in the
  [recipe](lesson-recipe.md).
- A feature starts only when the one before it is in use.

## Open questions
- [ ] Are 6 exercises right for 30 to 45 minutes? Check after PR 2.
- [ ] Is `practice` pushed or kept on this machine? Default: pushed, so it's backed up and public.
- [ ] After streams, which comes first: more Java basics or Spring testing?

## Done
Nothing yet.
