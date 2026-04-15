//
//  ToolWorkbenchView.swift
//  TrsangUtils
//
//  Created by Sang Trương on 15/4/26.
//


import Combine
import SwiftUI

struct ToolWorkbenchView: View {
    @State private var selectedToolID: Tool.ID = ToolCatalog.tools.first(where: { $0.kind == .jsonToYAML })?.id ?? ToolCatalog.tools.first?.id ?? UUID()
    @StateObject private var state = JSONToYAMLToolViewState()

    private let tools = ToolCatalog.tools

    var body: some View {
        ZStack {
            ToolWorkbenchBackground()

            HStack(spacing: 0) {
                ToolSidebarView(
                    tools: filteredTools,
                    selectedToolID: $selectedToolID
                )

                Divider()
                    .overlay(.black.opacity(0.35))

                ToolWorkspaceView(
                    tool: selectedTool,
                    model: state
                )
            }
            .padding(10)
        }
        .frame(minWidth: 1400, minHeight: 900)
        .onChange(of: selectedToolID) { _, _ in
            state.sync(with: selectedTool)
        }
        .onAppear {
            state.sync(with: selectedTool)
        }
    }

    private var filteredTools: [Tool] {
        tools
    }

    private var selectedTool: Tool {
        tools.first(where: { $0.id == selectedToolID }) ?? tools.first!
    }
}

private struct ToolWorkbenchBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.09, green: 0.10, blue: 0.11),
                    Color(red: 0.16, green: 0.16, blue: 0.17),
                    Color(red: 0.07, green: 0.08, blue: 0.10)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        }
    }
}

private struct ToolWorkspaceView: View {
    let tool: Tool
    @ObservedObject var model: JSONToYAMLToolViewState

    var body: some View {
        VStack(spacing: 0) {
            ToolWorkspaceHeader(tool: tool)
                .padding(.horizontal, 24)
                .padding(.top, 10)
                .padding(.bottom, 12)

            Group {
                switch tool.kind {
                case .jsonToYAML:
                    JSONToYAMLToolView(model: model)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black.opacity(0.10))
    }
}

private struct ToolWorkspaceHeader: View {
    let tool: Tool

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "sidebar.left")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white.opacity(0.65))

            Spacer(minLength: 0)

                HStack(spacing: 10) {
                    Text(tool.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.76))
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 8)
                .background(.white.opacity(0.08), in: Rectangle())
            .frame(maxWidth: 460)

            Spacer(minLength: 0)

            HStack(spacing: 10) {
                Image(systemName: "pin")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.5))

                Image(systemName: "rectangle.on.rectangle")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.5))
            }
        }
    }
}
