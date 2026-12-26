# Curriculum

Last reviewed: 2026-12-26

A menu, not a schedule: skip anything you know. **Now** marks the first four lessons. The rest
are candidates, and each gets its sources checked when it's written.

Jump to: [First path](#first-path-warm-up-to-streams) · [Java basics](#java-basics) ·
[Collections](#java-collections) · [Streams](#java-streams) ·
[Spring](#spring-and-testing) · [SQL](#sql-and-transactions) · [TypeScript](#typescript) ·
[RxJS](#rxjs-and-angular) · [Concurrency](#java-concurrency) · [More](#more-candidates)

## First path: warm up to streams
1. **Now:** `modern-java`: records, enums, and `switch` expressions. After this, you can use a
   record and an enum to drive a `switch`.
2. **Now:** `collections-refresher`: arrays, `List`, `Set`, and `Map`: which to pick, how to loop,
   and what can't be changed.
3. **Now:** `lambdas`: functional interfaces, method references, and sorting with `Comparator`.
   Every stream method takes one of these.
4. **Now:** `streams-basics`: filter, map, sort, reduce, group, and `flatMap`.

All four are set in one small music venue, with songs, artists, and tickets, so only the Java is
new. Each lesson defines just the types it needs and still runs alone.

`modern-java` was narrowed on 2026-12-26: it's the model for later lessons, so it has to follow the
recipe's "one idea" rule. Strings, text blocks, `var`, and imports are in Java basics below.

## Java basics
What warm-up 1 leaves out, and more depth on what it covers. Pick by need.
- **Values:** primitives and wrappers, number traps (integer division, overflow, and
  `BigDecimal`), casting, `==` or `equals`
- **Text:** common `String` methods, `StringBuilder`, text blocks, formatting, regex basics
- **Flow:** `if`, loops, `switch` expressions, early return
- **Methods:** parameters, overloading, varargs, passing by value
- **Objects:** classes, constructors, `static`, access, `equals` and `hashCode`, `toString`
- **Types:** interfaces, inheritance or composition, enums, records, sealed types
- **Modern syntax:** `var`, pattern matching, record patterns, module imports, and compact source
  files (both final in Java 25)
- **Safety:** `null`, `Optional`, exceptions, try-with-resources
- **Generics:** generic methods, bounds, wildcards
- **Everyday library:** `java.time`, `Math`, `Objects`, `Files`, and `Path`
- **Tools:** reading a stack trace, the IntelliJ debugger, JShell, writing a JUnit test

## Java collections
- Arrays and the `Arrays` class
- `ArrayList`, and why `LinkedList` is rarely the answer
- `HashSet`, `LinkedHashSet`, and `TreeSet`
- `HashMap`: `getOrDefault`, `merge`, and `computeIfAbsent`
- `Deque` as a stack and a queue; `PriorityQueue`
- Unmodifiable collections and copies
- Iterators, and removing while looping
- Choosing by cost: a first look at Big O

## Java streams
- Creating streams, including `IntStream`
- Lazy evaluation: what runs, and when
- `reduce` or `collect`
- Collectors: `groupingBy`, `partitioningBy`, `toMap`, and `teeing`
- `flatMap` and `mapMulti`
- `Optional` with streams
- Gatherers (final in Java 24)
- When a loop is better
- Parallel streams, and why they're rarely needed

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
Git, HTTP and REST, CSS layout, algorithms and data structures, Python, and GDScript.
