import SwiftUI
import Combine

@MainActor
final class JSONToYAMLToolViewState: ObservableObject {
    @Published var inputText: String = ""
    @Published var outputText: String = ""
    @Published var errorMessage: String?

    init() {
        convert()
    }

    func sync(with tool: Tool) {
        guard tool.kind == .jsonToYAML else {
            errorMessage = nil
            outputText = ""
            return
        }

        convert()
    }

    func convert() {
        do {
            outputText = try JSONToYAMLConverter.convert(inputText)
            errorMessage = nil
        } catch {
            outputText = ""
            errorMessage = error.localizedDescription
        }
    }

    func clear() {
        inputText = ""
        outputText = ""
        errorMessage = nil
    }

    func pasteFromClipboard() {
        if let value = NSPasteboard.general.string(forType: .string) {
            inputText = value
            convert()
        }
    }

    func loadSample() {
        inputText = """
      {"store":{"book":[{"category":"reference","sold":false,"author":"Nigel Rees","title":"Sayings of the Century","price":8.95},{"category":"fiction","author":"Evelyn Waugh","title":"Sword of Honour","price":12.99},{"category":"fiction","author":"J. R. R. Tolkien","title":"The Lord of the Rings","act":null,"isbn":"0-395-19395-8","price":22.99}],"bicycle":{"color":"red","price":19.95}}}
      """
        convert()
    }
    
    func copyOutput() {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(outputText, forType: .string)
    }
}
