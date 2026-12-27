---
id: java-basics-string-methods
title: "Strings: find and cut text"
language: java
section: basics
order: 10
level: warm-up
minutes: 30
needs: []
tags: [strings, text]
status: draft
recipe: 1
checked: 2026-12-26
---
# Strings: find and cut text

**After this, you can** pull the part you need out of a piece of text.

## The idea
Useful values often arrive inside longer text: a time in a listing, or a name in a file. To get one
out, you need to know where it starts and where it stops.

Java numbers the characters in a `String` from 0, and each number is called an **index**. `indexOf`
finds the index of some text. `substring` copies the part between two indexes.

The second index is where the copy stops, and that character isn't included. So
`"Jazz".substring(0, 2)` is `"Ja"`. Leave the second index out to copy through to the end.

```mermaid
flowchart LR
    A["Main Stage: 20:30"] -->|"find ': '"| B["index 10"]
    B -->|"step past it"| C["index 12"]
    C -->|"copy to the end"| D["20:30"]
```

## Example
**Goal:** get the start time from a stage listing.
**In and out:** `String` → `String`

1. Find where the separator begins.
2. Step past it, to where the time starts.
3. Keep everything from there to the end.

```java
String startTime(String listing) {
    int separator = listing.indexOf(": ");
    int start = separator + 2;
    return listing.substring(start);
}

void main() {
    IO.println(startTime("Main Stage: 20:30"));
}
```

What does it print? Decide before you look.

<details><summary>Output</summary>

`20:30`. There are two colons, but `indexOf` looks for a colon **and** a space, which appear together
only once.

</details>

## Watch out
When there's no match, `indexOf` returns **-1**. It doesn't throw an error, so the mistake shows up
later. `startTime("Main Stage")` steps from -1 to 1 and returns `"ain Stage"`.

If the separator might be missing, check before you cut:

```java
if (separator == -1) {
    return "";
}
```

## Cheat sheet
- `text.length()`: how many characters
- `text.charAt(0)`: the character at an index
- `text.indexOf("x")`: the index of the first match, or -1
- `text.substring(start)`: from `start` to the end
- `text.substring(start, end)`: from `start` up to `end`, without the character at `end`

You may think of `split`, which cuts text into pieces. It works here too, and `string-cleanup` will
teach it. Practice these two first.

## Your turn
Open [StringMethods.java](src/main/java/StringMethods.java). To run its tests in IntelliJ, pick
**string-methods** beside the Run button once, then press `Shift+F10` from any file. The tests are in
[StringMethodsTest.java](src/test/java/StringMethodsTest.java).

Or use the terminal in the main project folder:

```powershell
.\gradlew.bat :basics:string-methods:test
```

Each `TODO` describes the shape of the answer.
1. Artist: get the artist from a track listing.

<details><summary>Hint for 1</summary>

The example keeps the end of the text. Which index is always the start of the text, and which one do
you have to look for?

</details>

## Check yourself
1. What does `indexOf` return when nothing matches?
2. Is the character at the second index of `substring` part of the result?
3. Why does the example add 2, and not 1?

## Sources
Read for facts, with nothing copied:
- [Strings](https://dev.java/learn/language/constructs/numbers-strings/strings/), dev.java
- [`String`](https://docs.oracle.com/en/java/javase/25/docs/api/java.base/java/lang/String.html),
  Java 25 API docs
