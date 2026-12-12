internal import Slug

extension Label {
    @frozen public struct Name: Sendable, Hashable, CustomStringConvertible {
        public let description: String
        public let key: String

        public init?(_ typed: some StringProtocol) {
            var text = ""
            var gap = false
            for character in typed {
                if character.isWhitespace {
                    gap = !text.isEmpty
                    continue
                }
                if gap {
                    text.append(" ")
                    gap = false
                }
                text.append(character)
            }
            guard (1...Self.longest).contains(text.count), Self.printable(text),
                !text.contains(where: { $0 == "<" || $0 == ">" || $0 == "," })
            else { return nil }
            description = text
            key = Slug.Fold(text).description
        }
    }
}

extension Label.Name {
    public static let longest = 30

    // swift-linter:disable:next string utf8 scanning
    // REASON: printable is decided by each scalar's general category, which no byte view spells
    private static func printable(_ text: String) -> Bool {
        text.unicodeScalars.allSatisfy { scalar in
            scalar.properties.generalCategory != .format && scalar != "\u{FFFD}"
                && !(scalar.value < 0x20 || (0x7F...0x9F).contains(scalar.value))
        }
    }
}
