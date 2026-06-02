import SwiftUI

struct ProjectDetailView: View {
    let project: InterviewProjectModel

    var body: some View {
        Form {
            Section("Owner") {
                Text(project.owner)
            }

            Section("Status") {
                Label(project.status.rawValue, systemImage: "circle.fill")
                    .foregroundStyle(project.status.color)
            }

            Section("Summary") {
                Text(project.summary)
            }
        }
        .navigationTitle(project.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
