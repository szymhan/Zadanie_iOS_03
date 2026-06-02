import SwiftUI

struct ContentView: View {
    private let service: any ProjectsServing = ProjectsService()

    @State private var projects: [InterviewProjectModel] = []
    @State private var isLoading = false
    @State private var message: String?
    @State private var cachedProjectsCount = 0

    var body: some View {
        NavigationStack {
            List {
                if isLoading {
                    ProgressView("Loading projects")
                }

                if let message {
                    Text(message)
                        .foregroundStyle(.secondary)
                }

                Section("Overview") {
                    NavigationLink {
                        ProjectDashboardView(service: service)
                    } label: {
                        Label("Dashboard", systemImage: "chart.bar.xaxis")
                    }
                }

                ForEach(projects) { project in
                    NavigationLink(value: project) {
                        ProjectRow(project: project)
                    }
                }

                Section("Cache") {
                    Text("Cached projects: \(cachedProjectsCount)")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Projects")
            .toolbar {
                Button("Reload") {
                    Task {
                        await loadProjects()
                    }
                }
            }
            .navigationDestination(for: InterviewProjectModel.self) { project in
                ProjectDetailView(project: project)
            }
            .refreshable {
                await loadProjects()
            }
            .task {
                await loadProjects()
            }
        }
    }

    @MainActor
    private func loadProjects() async {
        isLoading = true
        message = nil

        do {
            projects = try await service.fetchProjects()
            cachedProjectsCount = await service.cachedProjectsCount
        } catch {
            message = "Could not load projects. Pull to retry."
        }

        isLoading = false
    }
}

#Preview {
    ContentView()
}
