extension Array where Element == Label.Name {
    /// The names in their order, each key once: a later name with an earlier one's key is left out.
    public init(distinct names: some Sequence<Label.Name>) {
        var seen: Set<String> = []
        self = names.filter { seen.insert($0.key).inserted }
    }

    /// The names in a comma-separated list, each key once, or `nil` when a part is no name. Empty parts are skipped.
    public init?(listed typed: some StringProtocol) {
        var names: [Label.Name] = []
        for part in typed.split(separator: ",") where !part.allSatisfy(\.isWhitespace) {
            guard let name = Label.Name(part) else { return nil }
            names.append(name)
        }
        self.init(distinct: names)
    }
}
