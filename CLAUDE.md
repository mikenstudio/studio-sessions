# CLAUDE.md

## What this is
Studio Sessions: short programming lessons with failing tests, built by Mike Noel for his own
practice first and written so others can follow. It's a mikenstudio project that may join
`mikenstudio.com` later. `docs/PLAN.md` has the current work.

## Two modes
**Practice mode** is the default on the `practice` branch, or when Mike is solving a lesson:
- Give hints and questions, never the solution, unless Mike writes `show me`.
- Don't open or quote a lesson's solution before `show me`: `src\solution` in Java, `solution` in
  GDScript.
- Hint in steps: first a question, then the concept or method name, then a similar example.
- When the tests pass, review the code: what's good, one thing to improve, and one question.
  Then suggest entries for `PROGRESS.md`, and ask the questions in `docs/lesson-notes.md` so you can
  draft its entry. That entry goes to `main` with the lesson fix, never through `practice`.

**Authoring mode** applies when Mike asks to create or change lessons, tests, or docs:
- Follow `docs/lesson-recipe.md`. The `new-lesson` skill runs it, and `review-lesson` tests the
  result against `docs/lesson-quality.md`.
- Change the recipe only when `docs/lesson-notes.md` shows a reason, or Mike asks.
- Writing and running solutions is expected here.

If the mode isn't clear, ask.

## How to work with Mike
- He's a junior engineer learning by building. Explain the reasoning behind each
  recommendation, and prefer small steps he can type himself.
- Windows + PowerShell 7: give PowerShell commands with Windows paths.
- Ask before adding dependencies, languages, or features that aren't in the plan.
- Work on a branch and open a PR. Name branches `type/short-name`: `feat`, `fix`, `docs`,
  `chore`, `ci`, or `lesson`.
- PRs are squash-merged, so the PR becomes the commit on `main`. Follow
  `.github/pull_request_template.md`:
  - **Title:** starts with a verb ("Add", "Fix"), 60 characters or fewer, no period. It's the
    commit's first line.
  - **First paragraph:** what changed and why, in one to three plain-text sentences, with no heading
    above it. It's the commit body, ready to copy.
  - **Below the `---` line:** details for review only.
  - Update both when later commits change what the PR does.

## Rules for content
- Write in our own words. Check a source's license in `docs/sources.md` before reusing
  anything from it, and credit every source in the lesson.
- This repo is public: no secrets, work code, or personal details.
- Never call a lesson ready until its tests pass against its solution and fail against the starter.

## Writing docs
- Each file in `docs/` starts with a `Last reviewed` date.
- Record each decision once, with its date and why it won. Other docs link to it.
- Cut stale text; git keeps the history.
- Lists of three or more use the serial comma.
