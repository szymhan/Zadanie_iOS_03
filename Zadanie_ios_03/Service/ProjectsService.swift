import Foundation

protocol ProjectsServing {
    var cachedProjectsCount: Int { get async }

    func fetchProjects() async throws -> [InterviewProjectModel]
    func fetchDashboard() async throws -> ProjectDashboardModel
}

actor ProjectsService: ProjectsServing {
    private var cachedProjects: [InterviewProjectModel] = []

    var cachedProjectsCount: Int {
        cachedProjects.count
    }

    func fetchProjects() async throws -> [InterviewProjectModel] {
        if !cachedProjects.isEmpty {
            return cachedProjects
        }

        try await Task.sleep(for: .milliseconds(700))

        let projects: [InterviewProjectModel] = [
            .init(
                id: 1,
                title: "Offline invoices",
                owner: "Finance",
                status: .inProgress,
                summary: "Cache invoice drafts locally and sync them after the device regains connectivity."
            ),
            .init(
                id: 2,
                title: "Receipt scanner",
                owner: "Expenses",
                status: .planned,
                summary: "Add a camera-based receipt capture flow with lightweight validation before upload."
            ),
            .init(
                id: 3,
                title: "Approval timeline",
                owner: "Operations",
                status: .done,
                summary: "Show every approval step in chronological order with the responsible person and timestamp."
            )
        ]

        cachedProjects = projects
        return projects
    }

    func fetchDashboard() async throws -> ProjectDashboardModel {
        let projects = try await fetchProjects()

        let reports = try projects.map { project in
            try await buildHealthReport(for: project)
        }

        return ProjectDashboardModel(
            generatedAt: Date(),
            totalProjects: projects.count,
            highRiskCount: reports.filter { $0.risk == .high }.count,
            reports: reports
        )
    }

    private func buildHealthReport(for project: InterviewProjectModel) async throws -> ProjectHealthReport {
        try await Task.sleep(for: .milliseconds(250))

        return ProjectHealthReport(
            id: project.id,
            projectTitle: project.title,
            owner: project.owner,
            risk: riskLevel(for: project),
            note: healthNote(for: project)
        )
    }

    private func riskLevel(for project: InterviewProjectModel) -> ProjectRisk {
        switch project.status {
        case .planned:
            .medium
        case .inProgress:
            project.owner == "Finance" ? .high : .medium
        case .done:
            .low
        }
    }

    private func healthNote(for project: InterviewProjectModel) -> String {
        switch project.status {
        case .planned:
            "The team still needs to confirm implementation scope."
        case .inProgress:
            "The project depends on async synchronization and needs close monitoring."
        case .done:
            "The project is already delivered and does not need intervention."
        }
    }
}
