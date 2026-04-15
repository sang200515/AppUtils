import SwiftUI

struct Feature: Identifiable, Hashable {
    struct Metric: Identifiable, Hashable {
        let id = UUID()
        let title: String
        let value: String
        let tint: Color
    }

    let id = UUID()
    let category: String
    let title: String
    let description: String
    let symbol: String
    let tint: Color
    let statusTitle: String
    let statusValue: String
    let steps: [String]
    let metrics: [Metric]
}
