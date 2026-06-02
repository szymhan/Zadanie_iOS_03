import Foundation
import SwiftUI

struct InterviewProjectModel: Identifiable, Hashable, Sendable {
    let id: Int
    let title: String
    let owner: String
    let status: ProjectStatus
    let summary: String
}

enum ProjectStatus: String, Sendable {
    case planned = "Planned"
    case inProgress = "In progress"
    case done = "Done"

    var color: Color {
        switch self {
        case .planned:
            .blue
        case .inProgress:
            .orange
        case .done:
            .green
        }
    }
}

struct ProjectDashboardModel: Hashable, Sendable {
    let generatedAt: Date
    let totalProjects: Int
    let highRiskCount: Int
    let reports: [ProjectHealthReport]
}

struct ProjectHealthReport: Identifiable, Hashable, Sendable {
    let id: Int
    let projectTitle: String
    let owner: String
    let risk: ProjectRisk
    let note: String
}

enum ProjectRisk: String, Sendable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var color: Color {
        switch self {
        case .low:
            .green
        case .medium:
            .orange
        case .high:
            .red
        }
    }
}
