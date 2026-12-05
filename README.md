# label

Use this package when things are grouped under short names that people type and read, such as topics, tags or filters. Start from `Label.Name`. `Label.Name("  Rent ")` takes what someone typed and gives `nil` for text that cannot be a label's name. Two names are the same label when their `key`s are equal. `[Label.Name](listed: "rent, housing")` reads a comma-separated list. `Label` is a label as it is shown: its `id` is a `Slug` (from rule-codes/slug), its `name` is the name in one language, `about` says what it groups, and `words` are other words it is found by.

## Laws

- A name is one line: runs of white space become one space, and the ends are trimmed. It holds 1 to `Label.Name.longest` (30) characters.
- A name holds no `<`, `>` or `,`, no control character, no format character (such as a zero-width space) and no replacement character. A comma separates names in a list, so it cannot be part of one.
- A name's `key` is its `Slug.Fold`: case, accents and spacing do not make two labels.
- A list keeps the first name of each key, in order. One part that is no name makes the whole list `nil`; parts that are only white space are skipped.
- A label's `id` is its address. A store keeps it when the label is renamed, so an address that was given out keeps working.
