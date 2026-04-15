import Foundation
import CoreFoundation

enum JSONToYAMLConverter {
    enum ConversionError: LocalizedError {
        case invalidJSON

        var errorDescription: String? {
            "Dữ liệu JSON không hợp lệ."
        }
    }

    static func convert(_ input: String) throws -> String {
        let data = Data(input.utf8)
        let object = try JSONSerialization.jsonObject(with: data, options: [.fragmentsAllowed])
        return yaml(from: object).trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private static func yaml(from value: Any, indentLevel: Int = 0) -> String {
        if let dictionary = value as? [String: Any] {
            return yamlDictionary(dictionary, indentLevel: indentLevel)
        }

        if let array = value as? [Any] {
            return yamlArray(array, indentLevel: indentLevel)
        }

        return String(repeating: "  ", count: indentLevel) + scalar(from: value)
    }

    private static func yamlDictionary(_ dictionary: [String: Any], indentLevel: Int) -> String {
        let indent = String(repeating: "  ", count: indentLevel)
        return dictionary.keys.sorted().compactMap { key in
            guard let value = dictionary[key] else { return nil }

            if isCollection(value) {
                return "\(indent)\(key):\n\(yaml(from: value, indentLevel: indentLevel + 1))"
            }

            return "\(indent)\(key): \(scalar(from: value))"
        }
        .joined(separator: "\n")
    }

    private static func yamlArray(_ array: [Any], indentLevel: Int) -> String {
        let indent = String(repeating: "  ", count: indentLevel)
        return array.map { value in
            if isCollection(value) {
                let nested = yaml(from: value, indentLevel: indentLevel + 1)
                return "\(indent)-\n\(nested)"
            }

            return "\(indent)- \(scalar(from: value))"
        }
        .joined(separator: "\n")
    }

    private static func isCollection(_ value: Any) -> Bool {
        value is [String: Any] || value is [Any]
    }

    private static func scalar(from value: Any) -> String {
        switch value {
        case let string as String:
            return yamlString(string)
        case let number as NSNumber:
            if CFGetTypeID(number) == CFBooleanGetTypeID() {
                return number.boolValue ? "true" : "false"
            }
            return number.stringValue
        case is NSNull:
            return "null"
        default:
            return "\"\(String(describing: value))\""
        }
    }

    private static func yamlString(_ string: String) -> String {
        if string.isEmpty {
            return "\"\""
        }

        let safePattern = #"^[A-Za-z0-9_./-]+$"#
        if string.range(of: safePattern, options: .regularExpression) != nil,
           string.lowercased() != "true",
           string.lowercased() != "false",
           string.lowercased() != "null" {
            return string
        }

        let escaped = string
            .replacingOccurrences(of: "\\", with: "\\\\")
            .replacingOccurrences(of: "\"", with: "\\\"")
        return "\"\(escaped)\""
    }
}
