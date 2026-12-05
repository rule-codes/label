public import Slug

/// A short name that groups things, shown in one language. Its slug is its address and outlives a rename; `about`
/// says what it groups, and `words` are other words it is found by.
public struct Label: Sendable, Hashable {
    public let id: Slug
    public let name: String
    public let about: String
    public let words: [String]

    public init(id: Slug, name: String, about: String = "", words: [String] = []) {
        self.id = id
        self.name = name
        self.about = about
        self.words = words
    }
}
