---
name: new-lesson
description: Creates a Studio Sessions lesson from a topic, following the lesson recipe. Use when Mike asks for a new lesson.
argument-hint: <topic>
disable-model-invocation: true
---

# New lesson

Topic: $ARGUMENTS

If the topic is blank, suggest three from `docs/curriculum.md` and stop.

1. Read `docs/lesson-recipe.md`, `docs/lesson-quality.md`, `docs/architecture.md`,
   `docs/sources.md`, and `docs/lesson-notes.md`. Read the nearest `ready` lesson for its tone and
   data; if there is none, use the small model in the recipe.
2. Open the sources; don't write from memory. If one can't be opened, say so.
3. Reply with an outline, then **stop until Mike writes `start`**:
   - The "After this, I can ..." sentence
   - The header
   - The worked example: goal, types, and steps
   - Each exercise: its one new thing, its Shape, and what it changes from the example
   - The common mistake
   - The diagram, in one sentence
   - The sources and their licenses
   - Anything from the lesson notes that changed this outline
4. After `start`, write the solution and tests, the starter, and `lesson.md`, in that order. For
   the first lesson of a new kind, write only the example and one exercise.
5. Run the tests against the solution, then the starter. Go through the ready checklist, and
   report each item with its real result. Leave `status: draft`.
6. Finish with the next step, and don't print the solutions:
   - One-exercise trial: a PR to merge as `draft`, then the command that starts it on `practice`.
     Write the other exercises only after Mike has tried it.
   - Full lesson: `/review-lesson <lesson>`.
