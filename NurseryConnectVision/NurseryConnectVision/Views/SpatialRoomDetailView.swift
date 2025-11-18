import SwiftUI

/// A dedicated, beautiful visionOS glass window displaying detailed information about a Nursery Room.
/// Shows checked-in children, present staff members, and statutory EYFS 2024 compliance ratios.
struct SpatialRoomDetailView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    @Environment(\.openWindow) private var openWindow
    
    var body: some View {
        ZStack {
            if let room = viewModel.selectedRoom {
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        
                        // MARK: - Header
                        HStack(spacing: 16) {
                            Circle()
                                .fill(room.ratioStatusColor.opacity(0.2))
                                .frame(width: 56, height: 56)
                                .overlay {
                                    Image(systemName: "door.left.hand.open")
                                        .font(.title)
                                        .foregroundStyle(room.ratioStatusColor)
                                }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(room.name)
                                    .font(.title.bold())
                                Text(room.ageGroup.displayName)
                                    .font(.headline)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                            
                            // Ratio compliance badge
                            Text(room.isRatioCompliant ? "COMPLIANT" : "RATIO BREACH")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 6)
                                .background(room.ratioStatusColor, in: Capsule())
                                .accessibilityLabel(room.isRatioCompliant ? "Room is ratio compliant" : "Room has a ratio breach")
                        }
                        
                        Divider()
                        
                        // MARK: - Stats Grid
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            DetailField(label: "Checked In", value: "\(room.currentChildCount) Children", icon: "person.2.fill")
                            DetailField(label: "Staff Present", value: "\(room.presentStaffCount) Staff", icon: "person.fill")
                            DetailField(label: "Statutory Ratio", value: "1:\(room.ageGroup.requiredRatio)", icon: "checkmark.seal.fill")
                        }
                        
                        Divider()
                        
                        // MARK: - Present Staff Section
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "person.badge.key.fill")
                                    .foregroundStyle(Color.nurseryTeal)
                                Text("Present Staff (\(room.presentStaffCount))")
                                    .font(.headline)
                            }
                            
                            let staffList = viewModel.staff(in: room)
                            if staffList.isEmpty {
                                Text("No staff currently assigned to this room")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .padding()
                            } else {
                                ForEach(staffList) { member in
                                    HStack {
                                        Image(systemName: "person.crop.circle.fill")
                                            .foregroundStyle(.secondary)
                                        VStack(alignment: .leading) {
                                            Text(member.name)
                                                .font(.subheadline.bold())
                                            Text(member.role)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        Text("Present")
                                            .font(.caption2.bold())
                                            .foregroundStyle(.green)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 2)
                                            .background(.green.opacity(0.15), in: Capsule())
                                    }
                                    .padding(10)
                                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                                }
                            }
                        }
                        
                        Divider()
                        
                        // MARK: - Checked-In Children Section
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "figure.and.child.holdinghands")
                                    .foregroundStyle(Color.nurseryTeal)
                                Text("Checked-In Children (\(room.currentChildCount))")
                                    .font(.headline)
                            }
                            
                            let childrenList = viewModel.children(in: room)
                            if childrenList.isEmpty {
                                Text("No children checked in")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .padding()
                            } else {
                                ForEach(childrenList) { child in
                                    HStack {
                                        Circle()
                                            .fill(Color.nurseryTeal.opacity(0.15))
                                            .frame(width: 32, height: 32)
                                            .overlay {
                                                Text(child.initials)
                                                    .font(.caption.bold())
                                                    .foregroundStyle(Color.nurseryTeal)
                                            }
                                        
                                        VStack(alignment: .leading) {
                                            Text(child.fullName)
                                                .font(.subheadline.bold())
                                            Text("Keyworker: \(child.assignedKeyworkerName)")
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        
                                        Spacer()
                                        
                                        if child.hasSevereAllergy {
                                            Text("ALLERGY ALERT ⚠️")
                                                .font(.caption2.bold())
                                                .foregroundStyle(.white)
                                                .padding(.horizontal, 8)
                                                .padding(.vertical, 3)
                                                .background(Color.nurseryRed, in: Capsule())
                                        } else {
                                            Text("Present")
                                                .font(.caption2)
                                                .foregroundStyle(.secondary)
                                        }
                                        
                                        Button {
                                            viewModel.selectedChild = child
                                            openWindow(id: "child-progress")
                                        } label: {
                                            Label("View Progress", systemImage: "chart.bar.fill")
                                                .font(.caption2)
                                        }
                                        .buttonStyle(.bordered)
                                        .tint(Color.nurseryTeal)
                                        .hoverEffect()
                                    }
                                    .padding(10)
                                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                                }
                            }
                        }
                    }
                    .padding(28)
                }
            } else {
                ContentUnavailableView(
                    "No Room Selected",
                    systemImage: "door.left.hand.closed",
                    description: Text("Select a room card in the 3D space to view occupancy details")
                )
            }
        }
        .glassBackgroundEffect()
    }
}
