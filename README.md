# Studio Sessions

Short, hands-on programming lessons. Read one page, make the failing tests pass, get a review,
and come back a week later to the parts you missed.

**Status:** trying out the first lessons, in [Java basics](java/basics/README.md) and
[GDScript basics](gdscript/basics/README.md). The rest are planned.

## How a session works
1. **Read** the lesson: one idea, one example that shows the thinking, and one common mistake.
2. **Code** the `TODO`s until the tests pass. Each one describes the shape of the answer, with less
   help as you go.
3. **Review** your answer, then write down what you missed.
4. **Return** a week later and redo only the misses.

A session takes 30 to 45 minutes.

## Getting started
**For GDScript,** open only the `gdscript` folder in Rider and follow
[its README](gdscript/README.md). The steps below are for Java.

You need **JDK 25** (check with `java -version`) and IntelliJ IDEA. Gradle comes with the project.
1. Clone the repo, then choose **File > Open** in IntelliJ and pick the `studio-sessions` folder.
2. Wait for the Gradle import to finish. If it asks for a JDK, choose 25.
3. Open [java/basics/README.md](java/basics/README.md) and pick a lesson.
4. Read its `lesson.md`, then edit the file in `src/main/java`.
5. Pick the lesson's name beside the Run button, then press `Shift+F10`. After that, `Shift+F10` runs
   its tests again from any file.

To run one test, press `Ctrl+Shift+T` on the class name to jump to the tests, then click the green
arrow beside the one you want.

Or use the terminal, from the main folder:

```powershell
.\gradlew.bat :basics:string-methods:test                       # one lesson
.\gradlew.bat :basics:string-methods:test --tests '*Artist*'    # one exercise
```

**A new lesson starts out failing.** Each failure names the `TODO` it belongs to. The answers are in
`src/solution`, so try the hints first.

## Find your way around
- Java lessons, in order: [basics](java/basics/README.md),
  [collections](java/collections/README.md), and [streams](java/streams/README.md)
- GDScript lessons: [setup](gdscript/README.md) and [basics](gdscript/basics/README.md)
- [Curriculum](docs/curriculum.md): every lesson, planned and finished
- [Plan](docs/PLAN.md): what's being built now and next
- [Lesson recipe](docs/lesson-recipe.md): how a lesson is made
- [Lesson quality](docs/lesson-quality.md): what makes a lesson good
- [Lesson notes](docs/lesson-notes.md): how each lesson went in a real session
- [Sources](docs/sources.md): where the material comes from, and how it may be used
- [Architecture](docs/architecture.md): decisions and why
- [Ideas](docs/ideas.md): everything else we might build

Made by [mikenstudio](https://mikenstudio.com). [MIT license](LICENSE).
