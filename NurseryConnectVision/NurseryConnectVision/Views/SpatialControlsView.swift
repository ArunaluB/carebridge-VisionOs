import SwiftUI

/// A small, elegant floating control panel that appears when the user is in Immersive Space.
/// This allows the main Operations Hub to close, giving a clean 3D cinematic feeling,
/// and reopens the main dashboard once the user exits the space.
struct SpatialControlsView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace
    @Environment(\.openWindow) private var openWindow
    @Environment(\.dismissWindow) private var dismissWindow
    
    @State private var showMealPlanner = false
    @State private var showAttendance = false
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: "view.3d")
                    .font(.title2)
                    .foregroundStyle(Color.nurseryTeal)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Nursery Spatial Hub")
                        .font(.headline)
                    Text("Immersive Overview Active")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            
            Divider()
            
            VStack(spacing: 8) {
                // Short stats to help the manager inside spatial view
                HStack {
                    Label("\(viewModel.stats.checkedInCount) Present", systemImage: "person.fill.checkmark")
                    Spacer()
                    Label("\(viewModel.stats.pendingIncidentCount) Incidents", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(viewModel.stats.pendingIncidentCount > 0 ? Color.nurseryAmber : .secondary)
                }
                .font(.caption)
                
                HStack(spacing: 8) {
                    Button {
                        showMealPlanner = true
                    } label: {
                        Label("Meals", systemImage: "fork.knife")
                            .frame(maxWidth: .infinity)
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
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .hoverEffect()
                    .popover(isPresented: $showAttendance) {
                        AttendanceOverviewView()
                            .environment(viewModel)
                            .glassBackgroundEffect()
                            .frame(width: 600, height: 480)
                    }
                }
                
                Button(role: .cancel) {
                    Task {
                        await dismissImmersiveSpace()
                        viewModel.isImmersiveSpaceOpen = false
                        openWindow(id: "operations-hub")
                        dismissWindow(id: "spatial-controls")
                    }
                } label: {
                    HStack {
                        Image(systemName: "xmark.circle.fill")
                        Text("Exit Immersive Space")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.nurseryRed)
                .hoverEffect()
            }
        }
        .padding(20)
    }
}
