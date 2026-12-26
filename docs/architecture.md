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
    modern-java/
      lesson.md          the lesson, with its header
      src/main/java/     starters with TODOs
      src/test/java/     the tests
      src/solution/java/ the reference solution
  streams/
    streams-basics/
docs/
```

- **No numbers in folder names.** The order is in the lesson's header, so a new lesson can go
  between two others without renaming anything.
- **Each lesson is a small Gradle project,** so one lesson runs alone:
  `.\gradlew.bat :basics:modern-java:test`. PR 2 tests this layout.

## The lesson header (decided 2026-12-26)
Each `lesson.md` starts with these fields. The index, search, and website can all be built from
them, so no list is kept by hand.

```yaml
id: java-basics-modern-java   # never changes; saved progress will point to it
title: Modern Java refresher
language: java
section: basics
order: 10                     # steps of 10 leave room between lessons
level: warm-up                # warm-up, core, or stretch
minutes: 35
needs: []                     # ids of lessons to do first
tags: [records, switch, strings]
status: draft                 # draft or ready
checked: 2026-12-26           # last checked against its sources
```

## Solutions sit beside the starters (decided 2026-12-26)
- **Chosen: `src/solution`.** A Gradle option swaps it in for `src/main`, and CI runs the tests
  against it. Wrong tests are caught, and `main` stays green although the starters fail.
- Ruled out: a solutions branch. It drifts from `main` as lessons change.
- The cost: the answer is one click away. The practice rule in `CLAUDE.md` covers Claude.

## My answers live on `practice` (decided 2026-12-26)
- **Chosen: a long-lived `practice` branch** with my answers and `PROGRESS.md`. It takes new
  lessons with `git merge main` and never merges back, so `main` always has blank starters.
- Ruled out: answers on `main`, which would spoil every lesson for the next person.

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
