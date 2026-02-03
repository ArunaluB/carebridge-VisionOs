import SwiftUI

struct IncidentQueueView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    @Environment(\.openWindow) private var openWindow
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "exclamationmark.shield.fill")
                    .foregroundStyle(Color(red: 1.0, green: 0.70, blue: 0.28))
                Text("Incident Queue")
                    .font(.title2.bold())
                Spacer()
                if !viewModel.pendingIncidents.isEmpty {
                    Text("\(viewModel.pendingIncidents.count) pending")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            if viewModel.incidents.isEmpty {
                ContentUnavailableView(
                    "No Incidents",
                    systemImage: "checkmark.shield.fill",
                    description: Text("All incidents have been resolved")
                )
            } else {
                // All incidents grouped by status
                let grouped = Dictionary(grouping: viewModel.incidents) { $0.status }
                
                ForEach(IncidentStatus.allCases, id: \.self) { status in
                    if let incidents = grouped[status], !incidents.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 6) {
                                Image(systemName: status.iconName)
                                    .foregroundStyle(status.color)
                                Text(status.displayName)
                                    .font(.headline)
                                Text("(\(incidents.count))")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            
                            ForEach(incidents) { incident in
                                IncidentRow(incident: incident) {
                                    viewModel.selectedIncident = incident
                                    openWindow(id: "incident-detail")
                                }
                                .hoverEffect()
                            }
                        }
                    }
                }
            }
        }
        .padding(20)
    }
}
