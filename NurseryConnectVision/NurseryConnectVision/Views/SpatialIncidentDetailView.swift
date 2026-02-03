import SwiftUI

struct SpatialIncidentDetailView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    @State private var showCountersignAlert = false
    @State private var showNotifyAlert = false
    
    var body: some View {
        ZStack {
            if let incident = viewModel.selectedIncident {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // MARK: - Header
                        incidentHeader(incident)
                        
                        Divider()
                        
                        // MARK: - Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Incident Description")
                                .font(.headline)
                            Text(incident.description)
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                        
                        // MARK: - Details Grid
                        detailsGrid(incident)
                        
                        Divider()
                        
                        // MARK: - Body Map Description
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "figure.stand")
                                    .foregroundStyle(Color.nurseryTeal)
                                Text("Body Map Description")
                                    .font(.headline)
                            }
                            Text(incident.bodyMapDescription)
                                .font(.body)
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
                        }
                        
                        Divider()
                        
                        // MARK: - EYFS Compliance Timer
                        eyfsComplianceTimer(incident)
                        
                        Divider()
                        
                        // MARK: - RIDDOR Workflow Timeline
                        workflowTimeline(incident)
                        
                        Divider()
                        
                        // MARK: - Action Buttons
                        actionButtons(incident)
                    }
                    .padding(28)
                }
            } else {
                ContentUnavailableView(
                    "No Incident Selected",
                    systemImage: "doc.text.magnifyingglass",
                    description: Text("Select an incident from the Operations Hub to view details")
                )
            }
            
            // Toast
            if let toast = viewModel.toastMessage {
                VStack {
                    Spacer()
                    Text(toast)
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(.ultraThinMaterial, in: Capsule())
                        .padding(.bottom, 20)
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .animation(.easeInOut, value: viewModel.toastMessage)
            }
        }
        .glassBackgroundEffect()
        .alert("Countersign Incident", isPresented: $showCountersignAlert) {
            Button("Countersign as Dr. Helen Carter", role: .destructive) {
                if let incident = viewModel.selectedIncident {
                    viewModel.countersign(incident)
                }
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This action records your countersignature as Setting Manager (Dr. Helen Carter) under RIDDOR 2013 and EYFS 3.52 requirements. This cannot be undone.")
        }
        .alert("Notify Parent", isPresented: $showNotifyAlert) {
            Button("Send Notification") {
                if let incident = viewModel.selectedIncident {
                    viewModel.notifyParent(for: incident)
                }
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This will notify the child's parent/guardian about this incident. EYFS requires notification on the same day.")
        }
    }
    
    // MARK: - Header
    private func incidentHeader(_ incident: VisionIncident) -> some View {
        HStack(spacing: 16) {
            // Category icon
            Image(systemName: incident.category.iconName)
                .font(.largeTitle)
                .foregroundStyle(incident.severity.color)
                .frame(width: 56, height: 56)
                .background(incident.severity.color.opacity(0.15), in: RoundedRectangle(cornerRadius: 14))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(incident.childName)
                    .font(.title.bold())
                HStack(spacing: 8) {
                    Text(incident.category.displayName)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    Text("•")
                        .foregroundStyle(.tertiary)
                    Text(incident.timeAgoText)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            // Severity badge
            VStack(spacing: 4) {
                Text(incident.severity.displayName.uppercased())
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(incident.severity.color, in: Capsule())
                
                Text(incident.status.displayName)
                    .font(.caption)
                    .foregroundStyle(incident.status.color)
            }
        }
    }
    
    // MARK: - Details Grid
    private func detailsGrid(_ incident: VisionIncident) -> some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            DetailField(label: "Location", value: incident.location, icon: "mappin.circle.fill")
            DetailField(label: "Keyworker", value: incident.keyworkerName, icon: "person.fill")
            DetailField(label: "Witnesses", value: incident.witnessNames.joined(separator: ", "), icon: "eye.fill")
            DetailField(label: "Submitted", value: incident.submittedAt?.formatted(date: .abbreviated, time: .shortened) ?? "—", icon: "clock.fill")
            if let reviewer = incident.reviewerName {
                DetailField(label: "Reviewed By", value: reviewer, icon: "checkmark.seal.fill")
            }
            if let countersigned = incident.countersignedAt {
                DetailField(label: "Countersigned", value: countersigned.formatted(date: .abbreviated, time: .shortened), icon: "signature")
            }
        }
    }
    
    // MARK: - EYFS Compliance Timer
    private func eyfsComplianceTimer(_ incident: VisionIncident) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "clock.badge.exclamationmark")
                    .foregroundStyle(incident.isOverdue ? Color.nurseryRed : Color.nurseryTeal)
                Text("EYFS Compliance — Regulation 3.52")
                    .font(.headline)
            }
            
            HStack(spacing: 12) {
                VStack(alignment: .leading) {
                    Text("Parent must be notified within 2 hours")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    if incident.parentNotifiedAt != nil {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                            Text("Parent notified ✓")
                                .font(.subheadline.bold())
                                .foregroundStyle(.green)
                        }
                    } else if incident.isOverdue {
                        Text("⏱ \(String(format: "%.1f", incident.hoursSinceSubmission))h elapsed — OVERDUE")
                            .font(.subheadline.bold())
                            .foregroundStyle(Color.nurseryRed)
                    } else {
                        Text("⏱ \(String(format: "%.1f", incident.hoursSinceSubmission))h elapsed")
                            .font(.subheadline.bold())
                            .foregroundStyle(Color.nurseryTeal)
                    }
                }
                
                Spacer()
                
                // Timer gauge
                let progress = min(incident.hoursSinceSubmission / 2.0, 1.0)
                let timerColor: Color = progress >= 1.0 ? Color.nurseryRed : (progress >= 0.75 ? Color.nurseryAmber : Color.nurseryTeal)
                
                Gauge(value: progress) {
                    Image(systemName: "clock")
                } currentValueLabel: {
                    Text("\(Int(progress * 100))%")
                        .font(.caption2)
                }
                .gaugeStyle(.accessoryCircular)
                .tint(timerColor)
                .frame(width: 60, height: 60)
            }
            .padding(14)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(incident.isOverdue ? Color.nurseryRed.opacity(0.1) : Color.nurseryTeal.opacity(0.08))
            }
        }
    }
    
    // MARK: - Workflow Timeline
    private func workflowTimeline(_ incident: VisionIncident) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("RIDDOR Workflow Status")
                .font(.headline)
            
            HStack(spacing: 4) {
                ForEach(IncidentStatus.allCases, id: \.self) { status in
                    let isCompleted = completionOrder(incident.status) >= completionOrder(status)
                    let isCurrent = incident.status == status
                    
                    VStack(spacing: 4) {
                        Image(systemName: isCompleted ? status.iconName : "circle")
                            .font(.title3)
                            .foregroundStyle(isCompleted ? status.color : .gray.opacity(0.4))
                        Text(status.displayName)
                            .font(.system(size: 9))
                            .foregroundStyle(isCompleted ? .primary : .tertiary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background {
                        if isCurrent {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(status.color.opacity(0.15))
                        }
                    }
                    
                    if status != IncidentStatus.allCases.last {
                        Rectangle()
                            .fill(isCompleted ? status.color : .gray.opacity(0.2))
                            .frame(width: 12, height: 2)
                    }
                }
            }
        }
    }
    
    // MARK: - Action Buttons
    private func actionButtons(_ incident: VisionIncident) -> some View {
        HStack(spacing: 16) {
            if incident.canCountersign {
                Button {
                    showCountersignAlert = true
                } label: {
                    Label("Countersign Incident", systemImage: "checkmark.seal.fill")
                        .font(.headline)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.nurseryTeal)
                .hoverEffect()
                .accessibilityLabel("Countersign incident as Setting Manager")
            }
            
            if incident.status == .countersigned {
                Button {
                    showNotifyAlert = true
                } label: {
                    Label("Notify Parent", systemImage: "bell.fill")
                        .font(.headline)
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
                .hoverEffect()
                .accessibilityLabel("Send parent notification for this incident")
            }
            
            if incident.status == .parentNotified || incident.status == .acknowledged {
                HStack(spacing: 6) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                    Text("Workflow Complete")
                        .font(.headline)
                        .foregroundStyle(.green)
                }
            }
        }
    }
    
    // Helper to determine completion order
    private func completionOrder(_ status: IncidentStatus) -> Int {
        switch status {
        case .draft: return 0
        case .submitted: return 1
        case .underReview: return 2
        case .countersigned: return 3
        case .parentNotified: return 4
        case .acknowledged: return 5
        }
    }
}

// MARK: - DetailField
struct DetailField: View {
    let label: String
    let value: String
    let icon: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(Color.nurseryTeal)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                Text(value)
                    .font(.subheadline)
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
    }
}
