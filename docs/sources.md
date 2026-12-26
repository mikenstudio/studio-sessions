# Sources

Last reviewed: 2026-12-26

Where lesson material comes from, and what we may do with it. Licenses were read on 2026-12-26;
check again before reusing a large piece.

## The rule
A public repo publishes everything in it. Facts and techniques are free to teach, but someone's
wording, exercises, and code are theirs unless a license says otherwise.
1. **Default: read, then write our own.** Learn the idea from two sources, close them, and write
   a new explanation, new data, and new exercises.
2. **Reuse only from the "May adapt" list,** and keep the credit and license notice it asks for.
3. **Link to every source** at the end of the lesson.
4. **Never copy** from paid courses (Udemy), books, or work code.

When sources disagree, trust the official docs, then a test we can run.

## May adapt, with credit
- [Exercism Java](https://github.com/exercism/java) and
  [TypeScript](https://github.com/exercism/typescript): MIT. Small exercises with tests, and the
  best model for ours. Its Java concepts cover arrays, lists, sets, maps, enums, and `java.time`,
  but not streams or lambdas.
- [Exercism problem specifications](https://github.com/exercism/problem-specifications): MIT.
  Problems and test data for any language.
- [type-challenges](https://github.com/type-challenges/type-challenges): MIT. TypeScript types.
- [Rustlings](https://github.com/rust-lang/rustlings): MIT. A model for tiny fix-the-code steps.
- [Java Design Patterns](https://github.com/iluwatar/java-design-patterns): MIT.
- [Angular docs](https://angular.dev/tutorials): MIT, in the
  [angular repo](https://github.com/angular/angular).
- [RxJS docs](https://rxjs.dev/guide/overview): Apache-2.0.
- [PostgreSQL docs](https://www.postgresql.org/docs/): the
  [PostgreSQL License](https://www.postgresql.org/about/licence/).
- [TypeScript handbook](https://www.typescriptlang.org/docs/handbook/intro.html): CC BY 4.0.
- [MDN](https://developer.mozilla.org/): text is CC BY-SA 2.5, so adapted text must keep that
  license. Link to it instead of adapting it. Newer code samples are CC0, free to use.

## Read and link only
No license to reuse the text, or none confirmed.
- [dev.java](https://dev.java/learn/): Oracle's current tutorials. **Main source for Java**, with
  sections on [collections and streams](https://dev.java/learn/api/collections-and-streams/),
  [the language](https://dev.java/learn/language/), and
  [lambdas and pattern matching](https://dev.java/learn/language/fp/).
- [Java 25 API docs](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/util/stream/package-summary.html):
  the final word on what a method does.
- [OpenJDK JEPs](https://openjdk.org/jeps/0): why a feature exists, and whether it's final:
  [511, module imports](https://openjdk.org/jeps/511),
  [512, compact source files](https://openjdk.org/jeps/512), and
  [485, gatherers](https://openjdk.org/jeps/485).
- [Spring Boot testing docs](https://docs.spring.io/spring-boot/reference/testing/index.html) and
  [JUnit docs](https://docs.junit.org/).
- [Baeldung](https://www.baeldung.com/): good for a second explanation. Its
  [example code](https://github.com/eugenp/tutorials) is MIT; treat the articles as read only.
- [MOOC.fi Java](https://java-programming.mooc.fi/): a university course, useful for topic order.
- [PostgreSQL Exercises](https://pgexercises.com/): SQL practice in the browser.
- [Learn Git Branching](https://learngitbranching.js.org/): a model for playful, visual lessons.

## Why the lessons work this way
- Spacing repetitions out beats cramming, and recalling beats rereading, so misses return a week
  later ([review](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5780548/)).
- Worked examples help with new or complex skills, so each lesson shows one before asking
  ([same review](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5780548/)).
- Research on programming itself is thinner, so our own session notes count too.

## Adding a source
Add its link, its license and where you read that, what it's best for, and the right list. If you
can't find a license, it's "Read and link only".
