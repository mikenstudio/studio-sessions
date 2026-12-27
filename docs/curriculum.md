# Curriculum

Last reviewed: 2026-12-26

A menu, not a schedule: skip anything you know. [PLAN.md](PLAN.md) says what's being built. Each
lesson gets its sources checked when it's written.

Jump to: [Java](#java) · [GDScript](#gdscript) · [Spring](#spring-and-testing) · [SQL](#sql-and-transactions) ·
[TypeScript](#typescript) · [RxJS](#rxjs-and-angular) · [Concurrency](#java-concurrency) ·
[More](#more-candidates)

## Java
Each section's outline is in the folder you open to do its lessons:
1. [Java basics](../java/basics/README.md): text, numbers, flow, objects, errors, and the library
2. [Java collections](../java/collections/README.md): lists, sets, maps, and queues
3. [Java streams](../java/streams/README.md): lambdas first, then streams

**The main path** is the lessons marked ⭐, from `string-methods` to `filter-and-map`. The rest fill in
what you miss. The topics and their order were checked against [dev.java](https://dev.java/learn/) and
[MOOC.fi](https://java-programming.mooc.fi/).

Every Java lesson is set in one small music venue, with songs, artists, and tickets, so only the
Java is new. Each lesson defines just the types it needs and still runs alone.

**Split on 2026-12-26, to keep one idea per lesson:** `modern-java` became `enums-and-switch` and
`records`. `collections-refresher` and `streams-basics` became the first lessons of their sections.

## GDScript
[GDScript basics](../gdscript/basics/README.md): six lessons from a first variable to signals, for
complete beginners.

## Spring and testing
- Controller, service, repository: what goes where
- Dependency injection
- Validation and error answers
- Unit tests, mocks, web tests, and database tests with Testcontainers
- JPA: entities, relations, and the N+1 problem

## SQL and transactions
- Filter, sort, join, and group
- Subqueries, CTEs, and window functions
- Indexes and reading `EXPLAIN`
- Transactions, isolation levels, locks, and `@Transactional`

## TypeScript
- Narrowing, unions, and discriminated unions
- Generics, `keyof`, and mapped types
- `unknown`, `any`, and `never`
- Utility types
- Array methods, compared with Java streams

## RxJS and Angular
- Observables and subscriptions
- `map`, `filter`, `debounceTime`, and `combineLatest`
- `switchMap`, `mergeMap`, `concatMap`, and `exhaustMap`
- Errors and cleanup
- Signals, and when to use RxJS instead

## Java concurrency
- Threads and shared state
- Executors
- `CompletableFuture`
- Virtual threads
- Fork/join, last, since it's rarely written directly in Spring work

## More candidates
Git, HTTP and REST, CSS layout, algorithms and data structures, and Python.
