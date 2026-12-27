# Architecture

Last reviewed: 2026-12-26

## Versions (decided 2026-12-26)
Match miken-studio, so practice carries over: Java 25, Gradle with the Kotlin DSL, Spring Boot
4.2, Angular 22, TypeScript 6, Vitest, and PostgreSQL 18. Each is added with the first lesson
that needs it.

## Folders (decided 2026-12-26)
One folder per lesson, with everything for it inside:

```text
java/
  basics/
    README.md            the section's guide: its lessons, in order
    string-methods/
      lesson.md          the lesson, with its header
      src/main/java/     starters with TODOs
      src/test/java/     the tests
      src/solution/java/ the reference solution
  collections/
  streams/
gdscript/                a Godot project of its own; see below
docs/
```

- **No numbers in folder names.** The order is in the lesson's header, so a new lesson can go
  between two others without renaming anything.
- **Each lesson is a small Gradle project,** so one lesson runs alone:
  `.\gradlew.bat :basics:string-methods:test`. Gradle finds any folder with a `lesson.md`.

## Each language is its own folder (decided 2026-12-26)
```text
gdscript/
  project.godot          one Godot project for every GDScript lesson
  README.md              setup and how to run, so the folder works by itself
  test.ps1               finds Godot and starts the tests
  tools/run_tests.gd     our test runner
  .run/                  Rider's Run buttons
  basics/variables/
    lesson.md  exercises.gd  tests.gd  solution/exercises.gd
```

- **Chosen: open `gdscript` alone in Rider, and the repo's main folder in IntelliJ for Java.** Each
  editor sees only what it can run. Gradle looks for lessons in `java` only.
- **Shared, once:** the recipe, quality guide, notes, sources, skills, and lesson header.
- **Not shared:** setup, tests, and Run buttons, since each language has its own tools.
- Ruled out: moving Gradle into `java`. It would be tidier, but it breaks a setup that works.
- **Chosen: a small test runner of our own.** It needs no add-on, and it treats any Godot error as a
  failure, because Godot keeps going after one. Ruled out for now: GUT and gdUnit4, which do far more
  than these lessons need. Look again if the runner keeps growing.
- **`GODOT` holds the path to Godot,** because its download has no fixed place.
- **Godot 4.8,** the standard version, without .NET.

## The route a learner takes (decided 2026-12-26)
This is the Java route. GDScript's is the same, but starts at [its README](../gdscript/README.md).
Each stop answers one question and points to the next:
1. Open the `studio-sessions` folder in IntelliJ, as one Gradle project.
2. **Root `README.md`:** how do I set up and run a test?
3. **Section `README.md`:** which lesson do I do?
4. **`lesson.md`:** what's the idea, and which file do I edit?
5. **The starter:** one Java file, with a `TODO` comment for each exercise.
6. **The tests:** press `Shift+F10` from any file, or run the command. A failure names the `TODO` or
   points at the cause.

- **Chosen: a page plus a Java file.** The page can have a diagram, hidden hints, and a cheat sheet.
  The Java file has only what you need while typing.
- Ruled out: the whole lesson in Java comments, which are hard to read at length and can't hide a
  hint.
- **Chosen: a shared run configuration per lesson,** in `.run/`, so one key runs the tests without
  leaving the exercise. Ruled out: our own IntelliJ plugin, which would need upkeep to do the same.
- **The section's outline is its `README.md`,** so the guide and the list can't disagree. It's kept
  by hand until the index script can build the finished part from the lesson headers.

## The lesson header (decided 2026-12-26)
Each `lesson.md` starts with these fields. The index, search, and website can all be built from
them.

```yaml
id: java-basics-string-methods # never changes; saved progress will point to it
title: "Strings: find and cut text"
language: java
section: basics
order: 10                     # steps of 10 leave room between lessons
level: warm-up                # warm-up, core, or stretch
minutes: 30
needs: []                     # ids of lessons to do first
tags: [strings, text]
status: draft                 # draft or ready
recipe: 1                     # the recipe version it was written with
checked: 2026-12-26           # last checked against its sources
```

## Solutions sit beside the starters (decided 2026-12-26)
- **Chosen: `src/solution`.** A Gradle option swaps it in for `src/main`, and CI runs the tests
  against it. Wrong tests are caught, and `main` stays green although the starters fail.
- **CI also runs `checkStarter`,** which fails unless every starter test stops at its `TODO` error. It
  catches an answer committed to `main` by accident, even a wrong one.
- Ruled out: a solutions branch. It drifts from `main` as lessons change.
- The cost: the answer is one click away. The practice rule in `CLAUDE.md` covers Claude.

## My answers live on `practice` (decided 2026-12-26)
- **Chosen: a long-lived `practice` branch** with my answers and `PROGRESS.md`. It takes new
  lessons with `git merge main` and never merges back, so `main` always has blank starters.
- Every session happens there, including a one-exercise trial. If a changed starter conflicts in the
  merge, keep your answers and add the new `TODO`s.
- Ruled out: answers on `main`, which would spoil every lesson for the next person.

## Lesson notes live on `main` (decided 2026-12-26)
- **Chosen: [lesson-notes.md](lesson-notes.md) on `main`.** `practice` never merges back, so
  feedback kept there would never reach the recipe.
- Ruled out: GitHub issues. They're good for tracking many people's reports, but Claude and Mike
  would have to leave the repo to see a pattern. Look again if other people start using the lessons.

## A lesson shows its thinking, and help fades (decided 2026-12-26)
- **Chosen: labeled steps in the example, then a Shape on each exercise** that shrinks from types,
  flow, and a question to types only. You always know what kind of answer is expected.
- Borrowed: "predict the output" from PRIMM, a method that has learners read code before they write
  it. The full method has five stages, too many for one short page.
- Ruled out: the same help on every exercise, which would do the thinking for you by exercise 6;
  and all help hidden behind hints, which leaves you guessing what's being asked.
- The Shape is in the starter's comment only. A second copy on the page would drift.

## A fresh Claude reviews each lesson (decided 2026-12-26)
- **Chosen: the `review-lesson` skill, run with `context: fork`,** so the reviewer can't see the
  conversation that wrote the lesson. It tries the exercises before it opens the solution.
- Ruled out: the author checking its own work, since it already knows what the page meant to say.
- The limit: it can't judge fun or what confuses a learner. Mike's session decides that.

## Diagrams are Mermaid (decided 2026-12-26)
- **Chosen: Mermaid in `lesson.md`.** It's text, so changes show in a diff, and
  [GitHub draws it](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams).
- The cost: IntelliJ needs its
  [Mermaid plugin](https://www.jetbrains.com/help/idea/markdown.html) to show it in the preview.
- Ruled out: image files, which are harder to edit and don't adapt to dark mode by themselves.

## One commit per PR (decided 2026-12-26)
- **Chosen: squash and merge,** the same as miken-studio. The PR's title and first paragraph become
  the commit, so `git log` on `main` says what changed and why.
- Ruled out: merge commits, whose first line is only "Merge pull request #1 from ...".
- **Repo settings:** squash is the only merge button, it fills in the PR's title and description, and
  the branch is deleted on GitHub after merging.
- The cost: git doesn't see the branch as merged, so delete your local copy with `git branch -D`.
- The format is in [CLAUDE.md](../CLAUDE.md#how-to-work-with-mike).

## Public from the start (decided 2026-12-26)
Lessons are worth sharing, the history starts clean, and public repos get GitHub Actions free.
The cost is that everything pushed is visible for good, so the content rules in `CLAUDE.md`
apply from the first commit.

## Website, later
Nothing here depends on the site. When it joins `mikenstudio.com`:
- Lesson pages come first. They only need the Markdown and its header.
- TypeScript exercises can run in the visitor's own browser. The site's
  Content-Security-Policy would need changing.
- Java exercises stay local. Running strangers' code on the server is a security risk.
- Saved progress needs public accounts, which is phase 5 of miken-studio's plan.
