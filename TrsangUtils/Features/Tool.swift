import SwiftUI

struct Tool: Identifiable, Hashable {
    enum Kind: Hashable {
        case jsonToYAML
    }

    let id = UUID()
    let title: String
    let subtitle: String
    let category: String
    let symbol: String
    let tint: Color
    let kind: Kind
}

enum ToolCatalog {
    static let tools: [Tool] = [
        Tool(
            title: "JSON to YAML",
            subtitle: "Convert JSON to YAML",
            category: "Parsing",
            symbol: "↔",
            tint: .blue,
            kind: .jsonToYAML
        )
    ]
}
