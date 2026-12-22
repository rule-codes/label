public import Slug

// UNFROZEN: a record whose fields are still being designed
public struct Label: Sendable, Hashable {
    public let id: Slug
    public let name: Name
    public let about: String
    public let words: [String]

    public init(id: Slug, name: Name, about: String = "", words: [String] = []) {
        self.id = id
        self.name = name
        self.about = about
        self.words = words
    }
}
