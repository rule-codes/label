extension Array where Element == Label.Name {
    @inlinable
    public init(distinct names: some Sequence<Label.Name>) {
        self.init()
        reserveCapacity(names.underestimatedCount)
        for name in names {
            append(distinct: name)
        }
    }

    public init?(listed typed: some StringProtocol) {
        self.init()
        reserveCapacity(typed.count { $0 == "," } + 1)
        var rest = typed[...]
        while !rest.isEmpty {
            let part = rest.prefix { $0 != "," }
            if !part.allSatisfy({ $0.isWhitespace }) {
                guard let name = Label.Name(part) else { return nil }
                append(distinct: name)
            }
            rest = rest.suffix(from: part.endIndex).dropFirst()
        }
    }

    @usableFromInline
    mutating func append(distinct name: Label.Name) {
        guard !contains(where: { $0.key == name.key }) else { return }
        append(name)
    }
}
