extension Array where Element == Label.Name {
    public init(distinct names: some Sequence<Label.Name>) {
        var seen: Set<String> = []
        self = names.filter { seen.insert($0.key).inserted }
    }

    public init?(listed typed: some StringProtocol) {
        var names: [Label.Name] = []
        for part in typed.split(separator: ",") where !part.allSatisfy(\.isWhitespace) {
            guard let name = Label.Name(part) else { return nil }
            names.append(name)
        }
        self.init(distinct: names)
    }
}
