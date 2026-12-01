// SPDX-FileCopyrightText: 2026 Akatsubaki-Emu Contributors
// SPDX-License-Identifier: GPL-2.0-only
import SwiftUI

/// Wrap the app root to show credits before the main UI on first launch.
/// Continuing records that the introduction was shown, not licence acceptance.
public struct ButoBoxFirstLaunchCreditsGate<Content: View>: View {
    @AppStorage("com.akatsubaki.butobox.hasSeenFirstLaunchCredits") private var seen = false
    private let content: Content
    public init(@ViewBuilder content: () -> Content) { self.content = content() }
    public var body: some View {
        Group {
            if seen {
                content
            } else {
                NavigationStack {
                    ButoBoxCreditsView(onContinue: { seen = true })
                }
            }
        }
    }
}

/// Reusable Credits & Licenses screen for first launch and Settings.
public struct ButoBoxCreditsView: View {
    private let onContinue: (() -> Void)?
    @State private var selected: LegalDocumentPage?
    @State private var errorMessage: String?
    public init() { onContinue = nil }
    fileprivate init(onContinue: @escaping () -> Void) { self.onContinue = onContinue }

    public var body: some View {
        List {
            Section("Project") {
                Label("Butō Box", systemImage: "shippingbox").font(.headline)
                Text("A project of Akatsubaki Emu.")
                Text("Copyright © 2026 Akatsubaki-Emu Contributors.").foregroundStyle(.secondary)
            }
            Section("Planned runtime/build components — not included") {
                credit("QEMU", "Planned Kenran Butō runtime component; no QEMU source or binary is included here.")
                credit("UTM", "Potential build/reference input; no UTM source or binary is included here.")
            }
            Section("Reference-only — zero copied code") {
                credit("FEX-Emu / FEXCore", "MIT; research/architecture reference only. No source copied.")
                credit("Box64", "MIT; architecture reference only. No source copied.")
                credit("DroidDeck", "Feature/architecture reference only. No source copied.")
                credit("MeloNX", "Conceptual/architectural reference only. No source copied.")
                credit("a32rt", "ARM32 research reference only. No source copied.")
                credit("Wine and Proton", "Compatibility research only; not integrated and no source copied.")
            }
            Section("External tools — not bundled") {
                credit("StikDebug, SideStore and Xcode", "External development/signing/JIT tools. Their code and binaries are not included.")
            }
            Section("Legal documents") {
                document("Project licence", "LICENSE", "Legal")
                document("Third-party notices", "THIRD_PARTY_NOTICES.md", "Legal")
                document("GNU GPL-2.0-only", "GPL-2.0-only.txt", "Legal/Licenses")
                document("Reserved branding and artwork", "LicenseRef-AllRightsReserved.txt", "Legal/Licenses")
            }
            if let onContinue {
                Section {
                    Button("Continue to Butō Box", action: onContinue).frame(maxWidth: .infinity)
                } footer: {
                    Text("Continuing dismisses this introduction only. It is not acceptance of a separate licence agreement.")
                }
            }
        }
        .navigationTitle("Credits & Licenses")
        .sheet(item: $selected) { page in
            NavigationStack {
                ScrollView {
                    Text(page.contents).font(.system(.footnote, design: .monospaced))
                        .textSelection(.enabled).frame(maxWidth: .infinity, alignment: .leading).padding()
                }
                .navigationTitle(page.title)
                .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { selected = nil } } }
            }
        }
        .alert("Unable to open document", isPresented: Binding(
            get: { errorMessage != nil }, set: { if !$0 { errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) { errorMessage = nil }
        } message: { Text(errorMessage ?? "The bundled legal document could not be read.") }
    }

    private func credit(_ name: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(name).font(.body.weight(.medium))
            Text(detail).font(.caption).foregroundStyle(.secondary)
        }.padding(.vertical, 2)
    }

    private func document(_ title: String, _ resource: String, _ folder: String) -> some View {
        Button(title) {
            guard let url = Bundle.main.url(forResource: resource, withExtension: nil, subdirectory: folder) else {
                errorMessage = "Missing bundled resource: \(folder)/\(resource)"
                return
            }
            do {
                selected = LegalDocumentPage(title: title, contents: try String(contentsOf: url, encoding: .utf8))
            } catch {
                errorMessage = "Could not read \(folder)/\(resource): \(error.localizedDescription)"
            }
        }
    }
}

private struct LegalDocumentPage: Identifiable {
    let id = UUID()
    let title: String
    let contents: String
}

/// Add this reusable link to the existing Settings navigation list.
public struct ButoBoxCreditsSettingsLink: View {
    public init() {}
    public var body: some View {
        NavigationLink { ButoBoxCreditsView() } label: {
            Label("Credits & Licenses", systemImage: "text.book.closed")
        }
    }
}
