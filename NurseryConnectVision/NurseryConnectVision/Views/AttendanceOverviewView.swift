import SwiftUI

struct AttendanceOverviewView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "person.3.fill")
                    .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
                Text("Attendance Overview")
                    .font(.title2.bold())
                Spacer()
                Text(Date(), style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            // Summary stats
            HStack(spacing: 20) {
                AttendanceStatBubble(label: "Checked In", count: viewModel.stats.checkedInCount, color: Color(red: 0.31, green: 0.80, blue: 0.77))
                AttendanceStatBubble(label: "Expected", count: viewModel.stats.expectedCount, color: .blue)
                AttendanceStatBubble(label: "Absent", count: viewModel.stats.absentCount, color: Color(red: 1.0, green: 0.42, blue: 0.42))
            }
            
            Divider()
            
            // Per-room breakdown
            ForEach(viewModel.rooms) { room in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(room.name)
                            .font(.headline)
                        Spacer()
                        Text(room.ageGroup.displayName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    
                    let roomChildren = viewModel.children(in: room)
                    let checkedIn = roomChildren.filter { $0.attendanceStatus == .checkedIn }.count
                    
                    HStack(spacing: 4) {
                        ForEach(roomChildren) { child in
                            Circle()
                                .fill(child.attendanceStatus.color)
                                .frame(width: 10, height: 10)
                        }
                        Spacer()
                        Text("\(checkedIn)/\(roomChildren.count) present")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(12)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding(20)
    }
}

struct AttendanceStatBubble: View {
    let label: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Text("\(count)")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(color)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(12)
        .background(color.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
    }
}
