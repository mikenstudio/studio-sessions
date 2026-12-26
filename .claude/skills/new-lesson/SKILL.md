---
name: new-lesson
description: Creates a Studio Sessions lesson from a topic, following the lesson recipe. Use when Mike asks for a new lesson.
argument-hint: <topic>
disable-model-invocation: true
---

# New lesson

Topic: $ARGUMENTS

If the topic is blank, suggest three from `docs/curriculum.md` and stop.

1. Read `docs/lesson-recipe.md`, `docs/architecture.md`, and `docs/sources.md`. Read the
   nearest finished lesson for its tone and data.
2. Open the sources; don't write from memory. If one can't be opened, say so.
3. Reply with an outline, then **stop until Mike writes `start`**:
   - The "After this, I can ..." sentence
   - The header
   - Six exercises, each with the one new thing it adds
   - The common mistake
   - The sources and their licenses
4. After `start`, write the solution and tests, the starter, and `lesson.md`, in that order.
5. Run the tests against the solution, then the starter. Go through the ready checklist, and
   report each item with its real result.
6. Finish with the command that starts the session. Don't print the solutions.
