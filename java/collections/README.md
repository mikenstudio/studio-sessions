# Java collections

Last reviewed: 2026-12-26

Keep many values together, and pick the type that makes the job easy.

**Status:** planned. No lesson is built yet. How to use a lesson folder is in
[Java basics](../basics/README.md#how-to-use-this-folder), and ⭐ marks the main path.

⭐ **`lists-and-arrays`** (warm-up, after `loops`)
- **After this, I can** keep values in order, and choose between an array and a list.
- **Covers:** arrays, the `Arrays` class, `List.of`, `ArrayList`, `get`, `add`, and `remove`
- **Common mistake:** adding to a list made with `List.of`, which can't change
- **Exercise idea:** add a late act to the line-up

**`sets`** (warm-up, after `lists-and-arrays`)
- **After this, I can** keep each value once.
- **Covers:** `HashSet`, `LinkedHashSet`, `TreeSet`, and what `add` returns
- **Common mistake:** relying on the order of a `HashSet`
- **Exercise idea:** find the artists who played both nights

⭐ **`maps`** (core, after `lists-and-arrays`)
- **After this, I can** look up a value by its key.
- **Covers:** `put`, `get`, `getOrDefault`, `containsKey`, and `entrySet`
- **Common mistake:** putting the result of `get` into an `int` when the key might be missing
- **Exercise idea:** look up a price by ticket type

**`map-updates`** (core, after `maps` and `lambdas`)
- **After this, I can** update a map without checking it first.
- **Covers:** `merge`, `computeIfAbsent`, and `putIfAbsent`
- **Common mistake:** adding to the list from `getOrDefault`, which never goes into the map
- **Exercise idea:** count the plays of each song

**`queues`** (core, after `lists-and-arrays`)
- **After this, I can** take values out in the order the job needs.
- **Covers:** `Deque` as a stack and as a queue, and `PriorityQueue`
- **Common mistake:** looping over a `PriorityQueue` and expecting sorted values
- **Exercise idea:** a waiting list for a sold-out show

**`unmodifiable-collections`** (core, after `lists-and-arrays`)
- **After this, I can** share a collection without letting others change it.
- **Covers:** `List.of`, `List.copyOf`, and `Collections.unmodifiableList`
- **Common mistake:** thinking `unmodifiableList` makes a copy, when it's a view of the original
- **Exercise idea:** a venue that hands out its line-up safely

**`removing-while-looping`** (core, after `lists-and-arrays` and `lambdas`)
- **After this, I can** remove items from a list safely.
- **Covers:** `Iterator`, `removeIf`, and `ConcurrentModificationException`
- **Common mistake:** calling `remove` on the list inside a for-each loop
- **Exercise idea:** drop the cancelled shows

**`choosing-a-collection`** (stretch, after `sets`, `maps`, and `queues`)
- **After this, I can** pick a collection by what it does often.
- **Covers:** a first look at Big O, and why `LinkedList` is rarely the answer
- **Common mistake:** calling `contains` on a long list inside a loop
- **Exercise idea:** find duplicates in two ways, and compare the steps

Next: [Java streams](../streams/README.md)
