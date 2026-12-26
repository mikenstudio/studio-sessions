---
name: review-lesson
description: Tries a Studio Sessions lesson the way a learner would, then scores it against the quality guide. Use when Mike asks to review a lesson.
argument-hint: <lesson folder>
context: fork
agent: general-purpose
background: false
disable-model-invocation: true
---

# Review a lesson

Lesson: $ARGUMENTS

You are reviewing in authoring mode, with no knowledge of how the lesson was made. Report only:
don't change, commit, or push anything in this repo. If the lesson is blank or can't be found, list
the lesson folders and stop. If the current branch is `practice`, stop and say so: its starters hold
Mike's answers.

## 1. Try it as a learner
1. Copy the repo's files, including uncommitted ones, to a new temporary folder outside the repo.
   Delete the lesson's solution folder in that copy, and do all your work there. Until part 2,
   don't open the solution or the tests in either place.
2. Read `lesson.md` once, from top to bottom. Write down every term or step it uses without
   explaining, and your guess at the example's output.
3. Do each exercise using only the page, the starter, and what the lessons in `needs` teach. Note
   where you had to rely on something else you know about the language.
4. Run the tests. For each exercise, record whether it passed the first time.
5. Copy the example's code into each exercise from 3 on, changing only names. If it passes, that
   exercise is too close to the example.
6. Try one likely wrong answer per exercise, including the "Watch out" mistake. Record whether a
   test caught it, and whether the message helped.

## 2. Compare and score
1. Copy the solution folder back into your temporary copy. Run the tests against the solution, then
   against the original starter.
2. Open the solution and tests. Note where your answer differs, and whether the lesson or your
   answer is the reason.
3. Read `docs/lesson-recipe.md` and `docs/lesson-quality.md`. Check the ready checklist, and score
   everything except Fun, with evidence for each score.

## 3. Report
- **Verdict:** ready for Mike's session, or fix first
- **Scores:** one line each, with the evidence
- **Fix:** up to five problems, most important first, each with its place and a suggested change
- **Recipe:** anything that looks like the recipe's fault, not this lesson's
- **Not checked:** anything you couldn't run or open

Don't include full solutions, since Mike may not have done the lesson yet. Delete the temporary
copy when you finish.
