import SwiftUI

struct ProjectDashboardView: View {
    let service: any ProjectsServing

    @State private var dashboard: ProjectDashboardModel?
    @State private var isLoading = false
    @State private var message: String?

    var body: some View {
        List {
            if isLoading {
                ProgressView("Preparing dashboard")
            }

            if let message {
                Text(message)
                    .foregroundStyle(.secondary)
            }

            if let dashboard {
                Section("Summary") {
                    LabeledContent("Projects", value: "\(dashboard.totalProjects)")
                    LabeledContent("High risk", value: "\(dashboard.highRiskCount)")
                    LabeledContent(
                        "Generated",
                        value: dashboard.generatedAt.formatted(date: .omitted, time: .shortened)
                    )
                }

                Section("Health reports") {
                    ForEach(dashboard.reports) { report in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(report.projectTitle)
                                    .font(.headline)

                                Spacer()

                                Text(report.risk.rawValue)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(report.risk.color)
                            }

                            Text(report.owner)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Text(report.note)
                                .font(.body)
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
        }
        .navigationTitle("Dashboard")
        .task {
            await loadDashboard()
        }
        .refreshable {
            await loadDashboard()
        }
    }

    @MainActor
    private func loadDashboard() async {
        isLoading = true
        message = nil

        do {
            dashboard = try await service.fetchDashboard()
        } catch {
            message = "Could not prepare dashboard. Pull to retry."
        }

        isLoading = false
    }
}

#Preview {
    NavigationStack {
        ProjectDashboardView(service: ProjectsService())
    }
}
