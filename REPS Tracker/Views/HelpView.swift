import SwiftUI

struct HelpView: View {
    private let guide = IRSREPSHelpGuide.guide

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text(guide.title)
                        .font(.title3)
                        .bold()
                    Text(guide.disclaimer)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Text("Last updated: \(guide.lastUpdated)")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)
            }

            ForEach(guide.categories) { category in
                Section(category.title) {
                    if !category.summary.isEmpty {
                        Text(category.summary)
                            .font(.subheadline)
                    }
                    ForEach(category.details, id: \.self) { item in
                        Text("• \(item)")
                            .font(.body)
                    }
                    if !category.citations.isEmpty {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Citations:")
                                .font(.footnote)
                                .bold()
                            ForEach(category.citations) { c in
                                Text("- \(c.type): \(c.cite)\(c.note.map { " — \($0)" } ?? "")")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.top, 6)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Help")
    }
}

#Preview {
    NavigationStack {
        HelpView()
    }
}
