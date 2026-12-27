# Java streams

Last reviewed: 2026-12-26

Describe what you want from a collection, one step at a time. The first two lessons teach the small
functions that streams are built from.

**Status:** planned. No lesson is built yet. How to use a lesson folder is in
[Java basics](../basics/README.md#how-to-use-this-folder), and ⭐ marks the main path.

⭐ **`lambdas`** (warm-up, after `interfaces` and `lists-and-arrays`)
- **After this, I can** pass a small piece of behavior to a method.
- **Covers:** `Predicate`, `Function`, `Supplier`, and method references
- **Common mistake:** changing a local variable inside a lambda, which doesn't compile
- **Exercise idea:** a song filter where the caller brings the rule

**`comparators`** (core, after `lambdas` and `records`)
- **After this, I can** sort by the rule I need.
- **Covers:** `Comparator.comparing`, `thenComparing`, `reversed`, and `List.sort`
- **Common mistake:** subtracting two numbers to compare them, which breaks for very large ones
- **Exercise idea:** sort songs by artist, then title

⭐ **`filter-and-map`** (core, after `lambdas` and `records`)
- **After this, I can** turn a list into the list I need.
- **Covers:** `stream`, `filter`, `map`, and `toList`
- **Common mistake:** leaving out the last step, so nothing runs
- **Exercise idea:** the titles of every jazz song

**`sort-and-reduce`** (core, after `filter-and-map` and `comparators`)
- **After this, I can** get one answer, or the top few, from a stream.
- **Covers:** `sorted`, `limit`, `mapToInt`, `sum`, `max`, and `reduce`
- **Common mistake:** asking for the average of an empty stream without checking
- **Exercise idea:** the three longest songs

**`grouping`** (core, after `filter-and-map` and `maps`)
- **After this, I can** sort items into groups.
- **Covers:** `collect`, `groupingBy`, `partitioningBy`, `counting`, and `mapping`
- **Common mistake:** expecting an empty group, when a group with no items isn't in the map
- **Exercise idea:** count the songs in each genre

**`flat-map`** (core, after `filter-and-map`)
- **After this, I can** turn a list of lists into one list.
- **Covers:** `flatMap`, and `mapMulti` for a second look
- **Common mistake:** using `map`, which gives a stream of lists
- **Exercise idea:** every song from a list of albums

**`creating-streams`** (core, after `filter-and-map`)
- **After this, I can** start a stream from whatever I have.
- **Covers:** `Stream.of`, `Arrays.stream`, `IntStream.range`, and `Stream.iterate`
- **Common mistake:** giving `Stream.of` an `int[]`, which makes a stream of one item
- **Exercise idea:** number the seats in a row

**`lazy-evaluation`** (core, after `filter-and-map`)
- **After this, I can** predict which steps run, and when.
- **Covers:** steps that wait, steps that finish, stopping early, and `peek`
- **Common mistake:** using the same stream twice
- **Exercise idea:** predict the log of a short stream

**`collect-to-map`** (core, after `grouping`)
- **After this, I can** build a lookup from a list.
- **Covers:** `toMap`, choosing between two values, and `teeing`
- **Common mistake:** two items with the same key, which throws an exception
- **Exercise idea:** find an artist by name

**`optional-in-streams`** (core, after `filter-and-map` and `optional`)
- **After this, I can** handle a search that finds nothing.
- **Covers:** `findFirst`, `anyMatch`, and `Optional.stream`
- **Common mistake:** calling `get` on an empty `Optional`
- **Exercise idea:** the first show with seats left

**`stream-or-loop`** (core, after `sort-and-reduce`)
- **After this, I can** choose between a stream and a loop.
- **Covers:** side effects, stopping early, readability, and debugging
- **Common mistake:** a `forEach` that fills a list, where `toList` would do
- **Exercise idea:** rewrite one of each, and say which you'd keep

**`gatherers`** (stretch, after `sort-and-reduce`)
- **After this, I can** add a step that streams don't have built in.
- **Covers:** `windowFixed`, `windowSliding`, `scan`, and `fold` (final in Java 24)
- **Common mistake:** expecting every fixed window to be full, when the last can be shorter
- **Exercise idea:** split a set list into pages

**`parallel-streams`** (stretch, after `lazy-evaluation` and `sort-and-reduce`)
- **After this, I can** say why a parallel stream is rarely needed.
- **Covers:** `parallel`, shared data, and what makes the extra work pay off
- **Common mistake:** filling an `ArrayList` from a parallel `forEach`
- **Exercise idea:** repair a parallel total that's sometimes wrong

Next: [everything else](../../docs/curriculum.md)
