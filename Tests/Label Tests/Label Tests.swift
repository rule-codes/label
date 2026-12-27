import Label
import Slug
import Testing

@Suite struct `Label Tests` {
    @Test func `a name keeps one space between words and is keyed by its fold`() throws {
        let name = try #require(Label.Name("  Crème   Brûlée "))
        #expect(name.description == "Crème Brûlée")
        #expect(name.key == Slug.Fold("creme brulee").description)
        #expect(Label.Name("CREME BRULEE")?.key == name.key)
        #expect(Label.Name("Rent\n\tdue")?.description == "Rent due")
    }

    @Test(arguments: ["", "   ", "a<b", "a>b", "a,b", "tab\u{0}", "zero\u{200B}width", "lost\u{FFFD}", String(repeating: "x", count: 31)])
    func `a name refuses empty, markup, commas, control and format characters, and length`(typed: String) {
        #expect(Label.Name(typed) == nil)
    }

    @Test func `a name of the longest length is a name`() {
        #expect(Label.Name(String(repeating: "x", count: Label.Name.longest)) != nil)
    }

    @Test func `a list keeps each key once, in order, and skips empty parts`() throws {
        let names = try #require([Label.Name](listed: "Rent, , rent ,Huur"))
        #expect(names.map(\.description) == ["Rent", "Huur"])
        #expect([Label.Name](listed: "Rent, a<b") == nil)
    }

    @Test(arguments: ["", " ", ",", ",, ,"])
    func `a list of nothing but commas and space holds no name`(typed: String) {
        #expect([Label.Name](listed: typed)?.isEmpty == true)
    }

    @Test(arguments: [",Rent,Huur", "Rent,Huur,", "Rent,,Huur"])
    func `a comma at either end or doubled adds no name`(typed: String) {
        #expect([Label.Name](listed: typed)?.map(\.description) == ["Rent", "Huur"])
    }

    @Test func `distinct names keep the first of each key, in order`() throws {
        let names = [try #require(Label.Name("Rent")), try #require(Label.Name("Huur")), try #require(Label.Name("RENT"))]
        #expect([Label.Name](distinct: names).map(\.description) == ["Rent", "Huur"])
    }

    @Test func `a label is its slug, its name, what it groups and other words`() throws {
        let name = try #require(Label.Name("Rent"))
        let label = Label(id: try #require(Slug("rent")), name: name, about: "Renting a home", words: ["lease"])
        #expect(label.id.description == "rent" && label.name == name && label.words == ["lease"])
    }
}
