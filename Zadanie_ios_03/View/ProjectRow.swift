import SwiftUI

struct ProjectRow: View {
    let project: InterviewProjectModel

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(project.title)
                    .font(.headline)

                Spacer()

                Text(project.status.rawValue)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(project.status.color)
            }

            Text(project.owner)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 6)
    }
}
