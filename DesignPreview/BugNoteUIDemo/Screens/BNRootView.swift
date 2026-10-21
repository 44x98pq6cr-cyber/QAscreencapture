import SwiftUI

enum BNTab: String, CaseIterable, Identifiable {
    case home = "Sessions", issues = "Captures", reports = "Reports", settings = "Settings"
    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .home: "rectangle.stack"
        case .issues: "square.stack.3d.up"
        case .reports: "doc.text"
        case .settings: "gearshape"
        }
    }
}

struct BNRootView: View {
    @State private var selection: BNTab = .home
    var body: some View {
#if os(iOS)
        TabView(selection: $selection) {
            Tab("Sessions", systemImage: "rectangle.stack", value: BNTab.home) {
                BNTabContent(tab: .home, onShowCaptures: showCaptures)
            }
            Tab("Captures", systemImage: "square.stack.3d.up", value: BNTab.issues) { BNTabContent(tab: .issues) }
            Tab("Reports", systemImage: "doc.text", value: BNTab.reports) { BNTabContent(tab: .reports) }
            Tab("Settings", systemImage: "gearshape", value: BNTab.settings) { BNTabContent(tab: .settings) }
        }.tint(BNColor.text)
#else
        BNDesktopRoot()
#endif
    }
    private func showCaptures() { selection = .issues }
}

struct BNBottomNavigation: View {
    @Binding var selection: BNTab

    var body: some View {
        HStack(spacing: 4) {
            ForEach(BNTab.allCases) { tab in
                Button {
                    selection = tab
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: tab.symbol)
                            .font(.title3)
                        Text(LocalizedStringKey(tab.rawValue)).font(.footnote).bold(selection == tab)
                    }
                    .foregroundStyle(selection == tab ? BNColor.text : BNColor.secondary)
                    .frame(maxWidth: .infinity, minHeight: 54)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("tab-\(tab.rawValue.lowercased())")
                .accessibilityAddTraits(selection == tab ? [.isSelected] : [])
            }
        }
        .padding(.horizontal, 12)
        .padding(.top, 6)
        .padding(.bottom, 3)
        .background(BNColor.surface)
        .overlay(alignment: .top) { BNDivider() }
    }
}

struct BNNewSessionSheet: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    @State private var sessionName = ""
    @State private var projectName = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Project name", text: $projectName)
                        .accessibilityIdentifier("project-name-field")
                    TextField("Session name", text: $sessionName)
                } header: {
                    Text("Session details")
                } footer: {
                    Text("Design preview. Creates a sample session in memory; no capture or recording is started.")
                }
                Section {
                    Button("Create sample session") {
                        store.projectName = projectName.trimmingCharacters(in: .whitespacesAndNewlines)
                        store.activeSessionName = sessionName.trimmingCharacters(in: .whitespacesAndNewlines)
                        store.sessionIsActive = true
                        dismiss()
                    }
                    .font(.headline)
                    .foregroundStyle(BNColor.primaryButtonText)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .listRowBackground(BNColor.primary)
                    .disabled(projectName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                              sessionName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .navigationTitle("New sample session")
            .tint(BNColor.text)
#if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Cancel") { dismiss() } } }
#else
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } } }
#endif
            .onAppear {
                projectName = store.projectName
                sessionName = "UI Review"
            }
        }
    }
}
