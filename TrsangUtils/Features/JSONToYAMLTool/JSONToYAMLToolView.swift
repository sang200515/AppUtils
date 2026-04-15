import Combine
import SwiftUI

struct JSONToYAMLToolView: View {
    @ObservedObject var model: JSONToYAMLToolViewState
    
    var body: some View {
        HStack(spacing: 18) {
            editorColumn
            dividerColumn
            outputColumn
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 24)
    }
    
    private var editorColumn: some View {
        VStack(alignment: .leading, spacing: 12) {
            ToolSectionHeader(
                title: "Input:",
                actions: [
                    ToolAction(icon: "doc.on.clipboard", title: "Paste", action: model.pasteFromClipboard),
                    ToolAction(title: "Sample", action: model.loadSample),
                    ToolAction(title: "Clear", action: model.clear)
                ]
            )
            
            CodeEditorCard {
                TextEditor(text: $model.inputText)
                    .font(.system(.body, design: .monospaced))
                    .foregroundStyle(Color(red: 0.32, green: 0.91, blue: 0.55))
                    .scrollContentBackground(.hidden)
                    .background(Color.black.opacity(0.001))
                    .onChange(of: model.inputText) { _, _ in
                        model.convert()
                    }
            }
            .frame(minWidth: 540)
            .overlay(alignment: .topLeading) {
                if model.inputText.isEmpty {
                    Text("Dán JSON vào đây để chuyển sang YAML.")
                        .font(.system(.body, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.26))
                        .padding(16)
                        .allowsHitTesting(false)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
    
    private var dividerColumn: some View {
        Rectangle()
            .fill(.black.opacity(0.55))
            .frame(width: 1)
            .padding(.top, 28)
            .padding(.bottom, 24)
    }
    
    private var outputColumn: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Output:")
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.8))
                
                Spacer()
                
                Button(action: model.copyOutput) {
                    Label("Copy", systemImage: "doc.on.doc")
                }
                .buttonStyle(ToolPillButtonStyle())
            }
            
            CodeEditorCard {
                ScrollView {
                    Text(model.outputText.isEmpty ? "Kết quả YAML sẽ hiện ở đây." : model.outputText)
                        .font(.system(.body, design: .monospaced))
                        .foregroundStyle(Color(red: 0.95, green: 0.60, blue: 0.16))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .textSelection(.enabled)
                        .padding(16)
                }
            }
            .frame(minWidth: 640)
            
            if let errorMessage = model.errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

private struct ToolSectionHeader: View {
    let title: String
    let actions: [ToolAction]
    
    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .font(.headline.weight(.semibold))
                .foregroundStyle(.white.opacity(0.82))
            
            ForEach(actions) { action in
                Button(action: action.action) {
                    if let icon = action.icon {
                        Label(action.title, systemImage: icon)
                    } else {
                        Text(action.title)
                    }
                }
                .buttonStyle(ToolPillButtonStyle())
            }
            
            Spacer()
        }
    }
}

private struct ToolAction: Identifiable {
    let id = UUID()
    let icon: String?
    let title: String
    let action: () -> Void
    
    init(icon: String? = nil, title: String, action: @escaping () -> Void) {
        self.icon = icon
        self.title = title
        self.action = action
    }
}

private struct CodeEditorCard<Content: View>: View {
    @ViewBuilder let content: Content
    
    var body: some View {
        RoundedRectangle(cornerRadius: 18, style: .continuous)
            .fill(.black.opacity(0.72))
            .overlay {
                content
                    .padding(10)
            }
    }
}


