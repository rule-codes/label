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
        var start = typed.startIndex
        while true {
            let end = typed[start...].firstIndex(of: ",") ?? typed.endIndex
            let part = typed[start..<end]
            if !part.allSatisfy(\.isWhitespace) {
                guard let name = Label.Name(part) else { return nil }
                append(distinct: name)
            }
            guard end < typed.endIndex else { break }
            start = typed.index(after: end)
        }
    }

    @usableFromInline
    mutating func append(distinct name: Label.Name) {
        guard !contains(where: { $0.key == name.key }) else { return }
        append(name)
    }
}
