#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Label
    import Slug
    import Testing

    extension Allocations {
        static let slug = Slug("swift")
        static let swift = Label.Name("Swift")
        static let rust = Label.Name("Rust")

        @Test
        func `Label.init(id:name:about:words:)`() {
            let id = Self.slug ?? Slug(label: "swift", fallback: Slug(label: "label", fallback: Self.slug!))
            let words = ["swift"]
            let name = Self.swift!
            Self.record("Label.init(id:name:about:words:)", expected: 0) {
                Benchmark.consume(Label(id: id, name: name, about: "Code", words: words))
            }
        }

        @Test
        func `Label.Name.init(_:)`() {
            Self.record("Label.Name.init(_:)", expected: 0) {
                Benchmark.consume(Label.Name("Swift"))
            }
        }

        @Test
        func `Array.init(distinct:)`() {
            let names = [Self.swift!, Self.rust!, Self.swift!]
            Self.record("Array.init(distinct:)", expected: 1) {
                Benchmark.consume([Label.Name](distinct: names))
            }
        }

        @Test
        func `Array.init(listed:)`() {
            Self.record("Array.init(listed:)", expected: 1) {
                Benchmark.consume([Label.Name](listed: "Swift, Rust"))
            }
        }
    }
#endif
