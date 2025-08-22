//
//  SettingManagerViewModel.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI
import Observation

@Observable
final class SettingManagerViewModel {
    
    // MARK: - Published State
    var rooms: [NurseryRoom] = []
    var children: [VisionChildProfile] = []
    var incidents: [VisionIncident] = []
    var staff: [StaffMember] = []
    var mealPlans: [MealPlan] = []
    var developmentRecords: [ChildDevelopmentRecord] = []
    var selectedChild: VisionChildProfile? = nil
    
    var selectedIncident: VisionIncident? = nil
    var selectedRoom: NurseryRoom? = nil
    var isImmersiveSpaceOpen: Bool = false
    var showCountersignConfirmation: Bool = false
    var toastMessage: String? = nil
    
    // MARK: - Computed: NurseryStats
    var stats: NurseryStats {
        let checked   = children.filter { $0.attendanceStatus == .checkedIn }.count
        let absent    = children.filter { $0.attendanceStatus == .absent }.count
        let expected  = children.filter { $0.attendanceStatus == .expected }.count
        let pending   = pendingIncidents.count
        let overdue   = incidents.filter { $0.isOverdue }.count
        let breach    = rooms.contains { !$0.isRatioCompliant }
        return NurseryStats(
            totalChildren: children.count,
            checkedInCount: checked,
            absentCount: absent,
            expectedCount: expected,
            pendingIncidentCount: pending,
            ratioBreach: breach,
            overdueNotificationCount: overdue
        )
    }
    
    // MARK: - Computed: Incidents
    var pendingIncidents: [VisionIncident] {
        incidents
            .filter { $0.canCountersign }
            .sorted { ($0.isOverdue ? 0 : 1) < ($1.isOverdue ? 0 : 1) }
    }
    
    var overdueIncidents: [VisionIncident] {
        incidents.filter { $0.isOverdue }
    }
    
    var highSeverityActiveIncidents: [VisionIncident] {
        incidents.filter { $0.severity == .high && $0.canCountersign }
    }
    
    // MARK: - Computed: Ratio
    var roomsWithBreach: [NurseryRoom] {
        rooms.filter { !$0.isRatioCompliant }
    }
    
    // MARK: - Computed: Allergens
    var childrenWithSevereAllergies: [VisionChildProfile] {
        children.filter { $0.hasSevereAllergy && $0.attendanceStatus == .checkedIn }
    }
    
    // MARK: - Children per room
    func children(in room: NurseryRoom) -> [VisionChildProfile] {
        children.filter { $0.roomId == room.id }
    }
    
    func staff(in room: NurseryRoom) -> [StaffMember] {
        staff.filter { $0.roomId == room.id }
    }
    
    // MARK: - Load Data
    func loadData() {
        rooms     = NurseryVisionSampleData.rooms
        children  = NurseryVisionSampleData.children
        incidents = NurseryVisionSampleData.incidents
        staff     = NurseryVisionSampleData.staff
        mealPlans = NurseryVisionSampleData.mealPlans
        developmentRecords = NurseryVisionSampleData.developmentRecords
    }
    
    // MARK: - Countersign Incident (RIDDOR workflow)
    func countersign(_ incident: VisionIncident) {
        guard let idx = incidents.firstIndex(where: { $0.id == incident.id }) else { return }
        incidents[idx].status = .countersigned
        incidents[idx].countersignedAt = Date()
        incidents[idx].reviewerName = "Dr. Helen Carter (Setting Manager)"
        selectedIncident = incidents[idx]
        showToast("Incident countersigned — parent notification pending")
    }
    
    // MARK: - Notify Parent
    func notifyParent(for incident: VisionIncident) {
        guard let idx = incidents.firstIndex(where: { $0.id == incident.id }) else { return }
        incidents[idx].status = .parentNotified
        incidents[idx].parentNotifiedAt = Date()
        selectedIncident = incidents[idx]
        showToast("Parent notified at \(Date().formatted(date: .omitted, time: .shortened))")
    }
    
    // MARK: - Toast
    func showToast(_ message: String) {
        toastMessage = message
        Task {
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            toastMessage = nil
        }
    }
    
    // MARK: - Meal Plans
    
    func todaysMealPlans() -> [MealPlan] { mealPlans }
    
    // MARK: - Development Records
    
    func developmentRecords(for childId: UUID) -> [ChildDevelopmentRecord] {
        developmentRecords.filter { $0.childId == childId }
    }
    
    // MARK: - Allergen Conflict Detection
    
    func mealsWithAllergenConflicts() -> [(meal: MealPlan, affectedChildren: [VisionChildProfile])] {
        todaysMealPlans().compactMap { meal in
            let affected = childrenWithSevereAllergies.filter { child in
                child.allergies.contains { allergy in
                    meal.allergenFlags.contains { flag in
                        flag.localizedCaseInsensitiveCompare(allergy.allergenName) == .orderedSame
                    }
                }
            }
            return affected.isEmpty ? nil : (meal, affected)
        }
    }
    
    // MARK: - Create Incident
    
    func createIncident(childName: String, category: IncidentCategory, description: String, location: String, severity: IncidentSeverity, keyworkerName: String, witnessNames: [String], bodyMapDescription: String) {
        let incident = VisionIncident(
            id: UUID(),
            childId: UUID(),
            childName: childName,
            keyworkerName: keyworkerName,
            category: category,
            status: .submitted,
            dateTime: Date(),
            description: description,
            location: location,
            severity: severity,
            witnessNames: witnessNames,
            bodyMapDescription: bodyMapDescription,
            submittedAt: Date(),
            reviewedAt: nil,
            countersignedAt: nil,
            reviewerName: nil,
            parentNotifiedAt: nil,
            acknowledgedAt: nil
        )
        incidents.append(incident)
        showToast("Incident created and submitted")
    }
    
    // MARK: - Severity Orb positions (for ImmersiveSpace)
    // Returns SIMD3 positions for pending incident orbs
    func incidentOrbPositions() -> [(incident: VisionIncident, position: SIMD3<Float>)] {
        let basePositions: [SIMD3<Float>] = [
            // Pushed high and wide to prevent overlapping with incident/room detail windows
            SIMD3<Float>(-0.9, 2.2, -1.6), 
            SIMD3<Float>( 0.0, 2.8, -2.1), 
            SIMD3<Float>( 0.9, 2.2, -1.6)  
        ]
        return zip(pendingIncidents.prefix(3), basePositions).map { ($0.0, $0.1) }
    }
    
    // Room card positions — semicircle 1.5m in front of user
    func roomCardPositions() -> [(room: NurseryRoom, position: SIMD3<Float>, rotation: Float)] {
        guard !rooms.isEmpty else { return [] }
        // Center card pushed higher and further back to avoid spawned details windows
        let positions: [(SIMD3<Float>, Float)] = [
            (SIMD3<Float>(-1.1, 1.3, -1.5), 0.35), 
            (SIMD3<Float>( 0.0, 2.4, -2.0), 0.0),  // Floating high above detail windows
            (SIMD3<Float>( 1.1, 1.3, -1.5), -0.35) 
        ]
        return zip(rooms, positions.prefix(rooms.count)).map { ($0.0, $0.1.0, $0.1.1) }
    }
}
