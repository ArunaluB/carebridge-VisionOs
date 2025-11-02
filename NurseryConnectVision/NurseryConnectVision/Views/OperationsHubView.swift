import SwiftUI

struct OperationsHubView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace
    @Environment(\.openWindow) private var openWindow
    @Environment(\.dismissWindow) private var dismissWindow
    
    @State private var showMealPlanner = false
    @State private var showAttendance = false
    @State private var showCreateIncident = false
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // MARK: - Header
                    headerSection
                    
                    // MARK: - Stats Row
                    statsRow
                    
                    // MARK: - Ratio Monitor
                    ratioMonitorSection
                    
                    // MARK: - Incident Queue
                    incidentQueueSection
                    
                    // MARK: - Allergen Alerts
                    allergenAlertSection
                }
                .padding(32)
            }
            
            // Toast overlay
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
        .ornament(attachmentAnchor: .scene(.bottom)) {
            HStack(spacing: 16) {
                Button {
                    showMealPlanner = true
                } label: {
                    Label("Meal Plan", systemImage: "fork.knife")
                        .font(.caption)
                }
                .buttonStyle(.bordered)
                .hoverEffect()
                .popover(isPresented: $showMealPlanner) {
                    MealPlannerView()
                        .environment(viewModel)
                        .frame(width: 700, height: 520)
                }
                
                Button {
                    showAttendance = true
                } label: {
                    Label("Attendance", systemImage: "person.3.fill")
                        .font(.caption)
                }
                .buttonStyle(.bordered)
                .hoverEffect()
                .popover(isPresented: $showAttendance) {
                    AttendanceOverviewView()
                        .environment(viewModel)
                        .glassBackgroundEffect()
                        .frame(width: 600, height: 480)
                }
                
                Button {
                    showCreateIncident = true
                } label: {
                    Label("New Incident", systemImage: "plus.circle.fill")
                        .font(.caption)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.nurseryAmber)
                .hoverEffect()
                .popover(isPresented: $showCreateIncident) {
                    CreateIncidentView()
                        .environment(viewModel)
                        .frame(width: 550, height: 650)
                }
            }
            .padding(12)
            .glassBackgroundEffect()
        }
    }
    
    // MARK: - Header
    private var headerSection: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 10) {
                    Image(systemName: "building.2.fill")
                        .font(.title)
                        .foregroundStyle(Color.nurseryTeal)
                    Text("NurseryConnect Vision")
                        .font(.largeTitle.bold())
                }
                Text("Little Stars Nursery & Daycare — Setting Manager")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 8) {
                HStack(spacing: 8) {
                    Image(systemName: "person.circle.fill")
                        .font(.title2)
                        .foregroundStyle(Color.nurseryTeal)
                    VStack(alignment: .trailing) {
                        Text("Dr. Helen Carter")
                            .font(.headline)
                        Text("Setting Manager")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Button {
                    Task {
                        if viewModel.isImmersiveSpaceOpen {
                            await dismissImmersiveSpace()
                            viewModel.isImmersiveSpaceOpen = false
                        } else {
                            let result = await openImmersiveSpace(id: "nursery-overview")
                            if result == .opened {
                                viewModel.isImmersiveSpaceOpen = true
                                openWindow(id: "spatial-controls")
                                dismissWindow()
                            }
                        }
                    }
                } label: {
                    Label(
                        viewModel.isImmersiveSpaceOpen ? "Close Spatial View" : "View Nursery in Space",
                        systemImage: viewModel.isImmersiveSpaceOpen ? "xmark.circle" : "view.3d"
                    )
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.nurseryTeal)
                .hoverEffect()
            }
        }
    }
    
    // MARK: - Stats Row
    private var statsRow: some View {
        HStack(spacing: 16) {
            StatCard(
                title: "Checked In",
                value: "\(viewModel.stats.checkedInCount)/\(viewModel.stats.totalChildren)",
                icon: "person.fill.checkmark",
                color: Color.nurseryTeal
            )
            .accessibilityLabel("\(viewModel.stats.checkedInCount) of \(viewModel.stats.totalChildren) children checked in")
            StatCard(
                title: "Pending Incidents",
                value: "\(viewModel.stats.pendingIncidentCount)",
                icon: "exclamationmark.triangle.fill",
                color: viewModel.stats.pendingIncidentCount > 0 ? Color.nurseryAmber : Color.nurseryGreen
            )
            .accessibilityLabel("\(viewModel.stats.pendingIncidentCount) pending incidents")
            StatCard(
                title: "Ratio Alerts",
                value: "\(viewModel.roomsWithBreach.count)",
                icon: "person.3.fill",
                color: viewModel.roomsWithBreach.isEmpty ? Color.nurseryGreen : Color.nurseryRed
            )
            .accessibilityLabel("\(viewModel.roomsWithBreach.count) rooms with ratio alerts")
            StatCard(
                title: "Allergen Alerts",
                value: "\(viewModel.childrenWithSevereAllergies.count)",
                icon: "allergens",
                color: viewModel.childrenWithSevereAllergies.isEmpty ? Color.nurseryGreen : Color.nurseryRed
            )
            .accessibilityLabel("\(viewModel.childrenWithSevereAllergies.count) allergen alerts")
        }
    }
    
    // MARK: - Ratio Monitor
    private var ratioMonitorSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "person.3.sequence.fill")
                    .foregroundStyle(Color.nurseryTeal)
                Text("Staff:Child Ratio Monitor")
                    .font(.title2.bold())
                Spacer()
                Text("EYFS 2024 Statutory Ratios")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(viewModel.rooms) { room in
                    RoomRatioCard(room: room)
                        .hoverEffect()
                }
            }
        }
    }
    
    // MARK: - Incident Queue
    private var incidentQueueSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "exclamationmark.shield.fill")
                    .foregroundStyle(Color.nurseryAmber)
                Text("Incidents Awaiting Action")
                    .font(.title2.bold())
                Spacer()
                if !viewModel.pendingIncidents.isEmpty {
                    Text("\(viewModel.pendingIncidents.count)")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.nurseryRed, in: Capsule())
                }
            }
            
            if viewModel.pendingIncidents.isEmpty {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                    Text("No pending incidents — all clear")
                        .foregroundStyle(.secondary)
                }
                .padding()
            } else {
                ForEach(viewModel.pendingIncidents) { incident in
                    IncidentRow(incident: incident) {
                        viewModel.selectedIncident = incident
                        openWindow(id: "incident-detail")
                    }
                    .hoverEffect()
                }
            }
        }
    }
    
    // MARK: - Allergen Alert
    private var allergenAlertSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "allergens")
                    .foregroundStyle(Color.nurseryRed)
                Text("Today's Allergen Alerts — Mealtime Advisory")
                    .font(.title2.bold())
            }
            
            if viewModel.childrenWithSevereAllergies.isEmpty {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                    Text("No severe allergy alerts for checked-in children")
                        .foregroundStyle(.secondary)
                }
                .padding()
            } else {
                ForEach(viewModel.childrenWithSevereAllergies) { child in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(Color.nurseryRed.opacity(0.2))
                            .frame(width: 40, height: 40)
                            .overlay {
                                Text(child.initials)
                                    .font(.caption.bold())
                                    .foregroundStyle(Color.nurseryRed)
                            }
                        
                        VStack(alignment: .leading) {
                            Text(child.fullName)
                                .font(.headline)
                            Text(child.roomAssignment)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                        Spacer()
                        
                        ForEach(child.allergies.filter { $0.severity == .anaphylactic }) { allergy in
                            HStack(spacing: 4) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.caption)
                                Text(allergy.allergenName)
                                    .font(.caption.bold())
                            }
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.nurseryRed, in: Capsule())
                        }
                    }
                    .padding(12)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }
}

// MARK: - StatCard
struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(color)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .hoverEffect()
    }
}

// MARK: - RoomRatioCard
struct RoomRatioCard: View {
    let room: NurseryRoom
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(room.name)
                    .font(.headline.bold())
                Spacer()
                if !room.isRatioCompliant {
                    Text("RATIO BREACH")
                        .font(.caption2.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.nurseryRed, in: Capsule())
                }
            }
            
            Text(room.ageGroup.displayName)
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Divider()
            
            HStack {
                VStack(alignment: .leading) {
                    Text("Children")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    Text("\(room.currentChildCount)/\(room.maxChildrenAllowed)")
                        .font(.title3.bold())
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text("Staff")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    Text("\(room.presentStaffCount)")
                        .font(.title3.bold())
                }
            }
            
            // Utilization bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.white.opacity(0.1))
                    RoundedRectangle(cornerRadius: 4)
                        .fill(room.ratioStatusColor)
                        .frame(width: geo.size.width * min(room.utilizationPercent, 1.0))
                }
            }
            .frame(height: 8)
            
            Text(room.ratioText)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(room.ratioStatusColor.opacity(0.12))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(room.ratioStatusColor.opacity(0.3), lineWidth: 1)
                }
        }
    }
}

// MARK: - IncidentRow
struct IncidentRow: View {
    let incident: VisionIncident
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                // Severity indicator
                Circle()
                    .fill(incident.severity.color)
                    .frame(width: 12, height: 12)
                
                // Category icon
                Image(systemName: incident.category.iconName)
                    .font(.title3)
                    .foregroundStyle(incident.severity.color)
                    .frame(width: 32)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(incident.childName)
                        .font(.headline)
                    Text(incident.category.displayName)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 2) {
                    Text(incident.timeAgoText)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    
                    if incident.isOverdue {
                        Text(incident.overdueLabel)
                            .font(.caption2.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.nurseryRed, in: Capsule())
                    }
                }
                
                // Severity badge
                Text(incident.severity.displayName)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(incident.severity.color, in: Capsule())
                
                Image(systemName: "chevron.right")
                    .foregroundStyle(.tertiary)
            }
            .padding(14)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(.plain)
    }
}
