import SwiftUI 

struct ToolPillButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(.white.opacity(configuration.isPressed ? 0.8 : 0.92))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(.white.opacity(configuration.isPressed ? 0.12 : 0.08), in: Capsule())
            .overlay {
                Capsule()
                    .strokeBorder(.white.opacity(0.10), lineWidth: 1)
            }
    }
}
