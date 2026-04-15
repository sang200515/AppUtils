import SwiftUI

struct ToolSidebarView: View {
    let tools: [Tool]
    @Binding var selectedToolID: Tool.ID

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Chức năng")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(.white)

                Text("Chỉ còn một feature đã hoàn thiện để dùng thật.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            }

            VStack(spacing: 10) {
                ForEach(tools) { tool in
                    ToolRowButton(
                        tool: tool,
                        isSelected: tool.id == selectedToolID
                    ) {
                        withAnimation(.snappy(duration: 0.18, extraBounce: 0.0)) {
                            selectedToolID = tool.id
                        }
                    }
                }
            }
            .padding(.top, 4)
            Spacer()
        }
        .padding(16)
        .frame(width: 404)
        .background {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(.white.opacity(0.03))
                .overlay {
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .strokeBorder(.white.opacity(0.07), lineWidth: 1)
                }
        }
    }
}

private struct ToolRowButton: View {
    let tool: Tool
    let isSelected: Bool
    let action: () -> Void
    @State private var isHovering = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 9, style: .continuous)
                        .fill(symbolBackground)
                        .frame(width: 34, height: 34)

                    Text(tool.symbol)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(symbolForeground)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(tool.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white)
                        .lineLimit(1)

                    Text(tool.subtitle)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.55))
                        .lineLimit(1)
                }

                Spacer(minLength: 0)
            }
        }
        .buttonStyle(.plain)
        .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .onHover { hovering in
            withAnimation(.easeOut(duration: 0.14)) {
                isHovering = hovering
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 11)
        .background {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(backgroundFill)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(borderColor, lineWidth: isSelected ? 1.5 : 1)
        }
        .shadow(color: shadowColor, radius: isSelected ? 14 : 6, x: 0, y: 6)
    }

    private var backgroundFill: AnyShapeStyle {
        if isSelected {
            return AnyShapeStyle(LinearGradient(
                colors: [
                    Color(red: 0.11, green: 0.51, blue: 0.96),
                    Color(red: 0.08, green: 0.38, blue: 0.86)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ))
        }

        return AnyShapeStyle(LinearGradient(
            colors: [
                Color.white.opacity(isHovering ? 0.08 : 0.045),
                Color.white.opacity(isHovering ? 0.06 : 0.03)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        ))
    }

    private var borderColor: Color {
        if isSelected {
            return .red.opacity(0.88)
        }

        return .white.opacity(isHovering ? 0.12 : 0.07)
    }

    private var shadowColor: Color {
        if isSelected {
            return .blue.opacity(0.26)
        }

        return .black.opacity(isHovering ? 0.22 : 0.12)
    }

    private var symbolBackground: AnyShapeStyle {
        if isSelected {
            return AnyShapeStyle(Color.white.opacity(0.14))
        }

        return AnyShapeStyle(Color.white.opacity(isHovering ? 0.10 : 0.07))
    }

    private var symbolForeground: Color {
        isSelected ? .white : .white.opacity(isHovering ? 0.82 : 0.62)
    }
}
