# Borrowed

If I lend someone a book and they bring it back, what should happen to a reminder I wrote earlier?

The tricky bit is lending out the *same* copy again. If the reminder looks up the book by ID, it can end up asking Jules to return a book that Maya borrowed.

I used a separate [loan object](Sources/Shelf/LoanBook.swift) for each checkout. The reminder holds a weak reference to it. The printed receipt is a string, so it still says Maya after the book changes hands.

```sh
swift run borrowed
```

```text
Hi Maya, could you bring back The Time Machine?
Old receipt: The Time Machine · copy 7 · borrowed by Maya
Old reminder: Cancelled
Hi Jules, could you bring back The Time Machine?
```

Try `swift Examples/RetainCycle.swift` to see when each reader's `deinit` runs. The first closure keeps its reader alive until the example clears it. The second uses `[weak self]`.

`swift test` runs eight checks, including the case where a reminder outlives the notebook. Everything stays in memory and the messages only print to the console.

---

SwiftPM 5.4, macOS 10.15 or later. Verified with Swift 6.2.4 on macOS 26.6.2.

Reconstructed September 2021 exercise. Git author dates follow the study plan. Committer dates record the rebuild.
