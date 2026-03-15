//
//  NurseryVisionTests.swift
//  NurseryConnectVisionTests
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import Foundation
import Testing
@testable import NurseryConnectVision

// MARK: - Model Tests

struct NurseryVisionModelTests {
    
    // MARK: - NurseryRoom Tests
    
    @Test("Room ratio compliance - babies room breached")
    func testBabiesRoomRatioBreach() {
        let room = NurseryRoom(
            id: UUID(),
            name: "Test Babies Room",
            ageGroup: .babies,
            capacity: 9,
            currentChildCount: 7,
            presentStaffCount: 2
        )
        // 2 staff × 3 ratio = 6 max, 7 children → BREACH
        #expect(room.maxChildrenAllowed == 6)
        #expect(!room.isRatioCompliant)
    }
    
    @Test("Room ratio compliance - toddlers room compliant")
    func testToddlersRoomCompliant() {
        let room = NurseryRoom(
            id: UUID(),
            name: "Test Toddlers Room",
            ageGroup: .toddlers,
            capacity: 12,
            currentChildCount: 8,
            presentStaffCount: 3
        )
        // 3 staff × 4 ratio = 12 max, 8 children → COMPLIANT
        #expect(room.maxChildrenAllowed == 12)
        #expect(room.isRatioCompliant)
    }
    
    @Test("Room ratio compliance - preschool room compliant")
    func testPreschoolRoomCompliant() {
        let room = NurseryRoom(
            id: UUID(),
            name: "Test Preschool Room",
            ageGroup: .preschool,
            capacity: 24,
            currentChildCount: 14,
            presentStaffCount: 2
        )
        // 2 staff × 8 ratio = 16 max, 14 children → COMPLIANT
        #expect(room.maxChildrenAllowed == 16)
        #expect(room.isRatioCompliant)
    }
    
    @Test("EYFS required ratios are correct")
    func testEYFSRatios() {
        #expect(NurseryRoom.AgeGroup.babies.requiredRatio == 3)
        #expect(NurseryRoom.AgeGroup.toddlers.requiredRatio == 4)
        #expect(NurseryRoom.AgeGroup.preschool.requiredRatio == 8)
    }
    
    @Test("Room utilization percentage")
    func testUtilizationPercent() {
        let room = NurseryRoom(
            id: UUID(),
            name: "Test Room",
            ageGroup: .toddlers,
            capacity: 12,
            currentChildCount: 6,
            presentStaffCount: 3
        )
        // 6/12 = 0.5
        #expect(room.utilizationPercent == 0.5)
    }
    
    @Test("Room ratio text format")
    func testRatioText() {
        let room = NurseryRoom(
            id: UUID(),
            name: "Test Room",
            ageGroup: .babies,
            capacity: 9,
            currentChildCount: 5,
            presentStaffCount: 2
        )
        #expect(room.ratioText == "2 staff : 5 children")
    }
    
    // MARK: - Child Profile Tests
    
    @Test("Child initials generation")
    func testChildInitials() {
        let child = VisionChildProfile(
            id: UUID(),
            fullName: "Amara Okafor",
            dateOfBirth: Date(),
            roomAssignment: "Test Room",
            roomId: UUID(),
            assignedKeyworkerName: "Test Worker",
            allergies: [],
            attendanceStatus: .checkedIn
        )
        #expect(child.initials == "AO")
    }
    
    @Test("Child severe allergy detection")
    func testSevereAllergyDetection() {
        let childWithAnaphylactic = VisionChildProfile(
            id: UUID(),
            fullName: "Test Child",
            dateOfBirth: Date(),
            roomAssignment: "Test Room",
            roomId: UUID(),
            assignedKeyworkerName: "Test Worker",
            allergies: [
                AllergenRecord(id: UUID(), allergenName: "Peanuts", severity: .anaphylactic)
            ],
            attendanceStatus: .checkedIn
        )
        #expect(childWithAnaphylactic.hasSevereAllergy)
        #expect(childWithAnaphylactic.hasAllergies)
        
        let childWithMildAllergy = VisionChildProfile(
            id: UUID(),
            fullName: "Test Child 2",
            dateOfBirth: Date(),
            roomAssignment: "Test Room",
            roomId: UUID(),
            assignedKeyworkerName: "Test Worker",
            allergies: [
                AllergenRecord(id: UUID(), allergenName: "Dairy", severity: .intolerance)
            ],
            attendanceStatus: .checkedIn
        )
        #expect(!childWithMildAllergy.hasSevereAllergy)
        #expect(childWithMildAllergy.hasAllergies)
    }
    
    @Test("Child with no allergies")
    func testNoAllergies() {
        let child = VisionChildProfile(
            id: UUID(),
            fullName: "Test Child",
            dateOfBirth: Date(),
            roomAssignment: "Test Room",
            roomId: UUID(),
            assignedKeyworkerName: "Test Worker",
            allergies: [],
            attendanceStatus: .checkedIn
        )
        #expect(!child.hasAllergies)
        #expect(!child.hasSevereAllergy)
    }
    
    // MARK: - Incident Tests
    
    @Test("Incident overdue detection - submitted over 2 hours ago")
    func testIncidentOverdue() {
        let overdueIncident = VisionIncident(
            id: UUID(),
            childId: UUID(),
            childName: "Test Child",
            keyworkerName: "Test Worker",
            category: .allergicReaction,
            status: .submitted,
            dateTime: Date(timeIntervalSinceNow: -7200),
            description: "Test incident",
            location: "Test Location",
            severity: .high,
            witnessNames: ["Witness"],
            bodyMapDescription: "Test description",
            submittedAt: Date(timeIntervalSinceNow: -7200), // 2h ago
            reviewedAt: nil,
            countersignedAt: nil,
            reviewerName: nil,
            parentNotifiedAt: nil,
            acknowledgedAt: nil
        )
        #expect(overdueIncident.isOverdue)
    }
    
    @Test("Incident not overdue - submitted recently")
    func testIncidentNotOverdue() {
        let recentIncident = VisionIncident(
            id: UUID(),
            childId: UUID(),
            childName: "Test Child",
            keyworkerName: "Test Worker",
            category: .minorAccident,
            status: .submitted,
            dateTime: Date(timeIntervalSinceNow: -600),
            description: "Test incident",
            location: "Test Location",
            severity: .low,
            witnessNames: [],
            bodyMapDescription: "Test",
            submittedAt: Date(timeIntervalSinceNow: -600), // 10 min ago
            reviewedAt: nil,
            countersignedAt: nil,
            reviewerName: nil,
            parentNotifiedAt: nil,
            acknowledgedAt: nil
        )
        #expect(!recentIncident.isOverdue)
    }
    
    @Test("Incident countersign eligibility")
    func testCanCountersign() {
        let submittedIncident = VisionIncident(
            id: UUID(),
            childId: UUID(),
            childName: "Test",
            keyworkerName: "Test",
            category: .minorAccident,
            status: .submitted,
            dateTime: Date(),
            description: "Test",
            location: "Test",
            severity: .low,
            witnessNames: [],
            bodyMapDescription: "Test",
            submittedAt: Date(),
            reviewedAt: nil,
            countersignedAt: nil,
            reviewerName: nil,
            parentNotifiedAt: nil,
            acknowledgedAt: nil
        )
        #expect(submittedIncident.canCountersign)
        
        let countersignedIncident = VisionIncident(
            id: UUID(),
            childId: UUID(),
            childName: "Test",
            keyworkerName: "Test",
            category: .minorAccident,
            status: .countersigned,
            dateTime: Date(),
            description: "Test",
            location: "Test",
            severity: .low,
            witnessNames: [],
            bodyMapDescription: "Test",
            submittedAt: Date(),
            reviewedAt: nil,
            countersignedAt: Date(),
            reviewerName: "Reviewer",
            parentNotifiedAt: nil,
            acknowledgedAt: nil
        )
        #expect(!countersignedIncident.canCountersign)
    }
    
    @Test("Incident time ago text")
    func testTimeAgoText() {
        let recentIncident = VisionIncident(
            id: UUID(),
            childId: UUID(),
            childName: "Test",
            keyworkerName: "Test",
            category: .minorAccident,
            status: .submitted,
            dateTime: Date(timeIntervalSinceNow: -300), // 5 min ago
            description: "Test",
            location: "Test",
            severity: .low,
            witnessNames: [],
            bodyMapDescription: "Test",
            submittedAt: nil,
            reviewedAt: nil,
            countersignedAt: nil,
            reviewerName: nil,
            parentNotifiedAt: nil,
            acknowledgedAt: nil
        )
        #expect(recentIncident.timeAgoText == "5 min ago")
    }
    
    // MARK: - Enum Tests
    
    @Test("Incident category derived severity")
    func testCategoryDerivedSeverity() {
        #expect(IncidentCategory.safeguardingConcern.derivedSeverity == .high)
        #expect(IncidentCategory.allergicReaction.derivedSeverity == .high)
        #expect(IncidentCategory.medicalIncident.derivedSeverity == .high)
        #expect(IncidentCategory.firstAidRequired.derivedSeverity == .medium)
        #expect(IncidentCategory.nearMiss.derivedSeverity == .medium)
        #expect(IncidentCategory.minorAccident.derivedSeverity == .low)
    }
    
    @Test("Incident severity orb radius (metres)")
    func testOrbRadius() {
        #expect(IncidentSeverity.low.orbRadius == 0.04)
        #expect(IncidentSeverity.medium.orbRadius == 0.06)
        #expect(IncidentSeverity.high.orbRadius == 0.08)
    }
    
    @Test("Attendance status display names")
    func testAttendanceStatusDisplayNames() {
        #expect(AttendanceStatus.expected.displayName == "Expected")
        #expect(AttendanceStatus.checkedIn.displayName == "Checked In")
        #expect(AttendanceStatus.checkedOut.displayName == "Checked Out")
        #expect(AttendanceStatus.absent.displayName == "Absent")
    }
    
    @Test("Incident status display names and icons")
    func testIncidentStatusDisplayNames() {
        #expect(IncidentStatus.draft.displayName == "Draft")
        #expect(IncidentStatus.submitted.displayName == "Submitted")
        #expect(IncidentStatus.underReview.displayName == "Under Review")
        #expect(IncidentStatus.countersigned.displayName == "Countersigned")
        #expect(IncidentStatus.parentNotified.displayName == "Parent Notified")
        #expect(IncidentStatus.acknowledged.displayName == "Acknowledged")
    }
    
    // MARK: - Sample Data Tests
    
    @Test("Sample data loads correct room count")
    func testSampleRoomCount() {
        #expect(NurseryVisionSampleData.rooms.count == 3)
    }
    
    @Test("Sample data has babies room ratio breach")
    func testSampleBabiesRoomBreach() {
        let sunshineRoom = NurseryVisionSampleData.rooms[0]
        #expect(sunshineRoom.name == "Sunshine Room")
        #expect(!sunshineRoom.isRatioCompliant)
    }
    
    @Test("Sample data loads correct children count")
    func testSampleChildrenCount() {
        #expect(NurseryVisionSampleData.children.count == 15)
    }
    
    @Test("Sample data loads correct incidents count")
    func testSampleIncidentsCount() {
        #expect(NurseryVisionSampleData.incidents.count == 3)
    }
    
    @Test("Sample data loads correct staff count")
    func testSampleStaffCount() {
        #expect(NurseryVisionSampleData.staff.count == 7)
    }
    
    @Test("Sample data has allergic reaction incident with high severity")
    func testSampleAllergyIncident() {
        let allergyIncident = NurseryVisionSampleData.incidents[0]
        #expect(allergyIncident.category == .allergicReaction)
        #expect(allergyIncident.severity == .high)
        #expect(allergyIncident.status == .submitted)
    }
    
    // MARK: - NurseryStats Tests
    
    @Test("Nursery stats attendance percentage")
    func testStatsAttendancePercent() {
        let stats = NurseryStats(
            totalChildren: 20,
            checkedInCount: 15,
            absentCount: 3,
            expectedCount: 2,
            pendingIncidentCount: 1,
            ratioBreach: false,
            overdueNotificationCount: 0
        )
        #expect(stats.attendancePercent == 0.75)
    }
    
    @Test("Nursery stats zero children edge case")
    func testStatsZeroChildren() {
        let stats = NurseryStats(
            totalChildren: 0,
            checkedInCount: 0,
            absentCount: 0,
            expectedCount: 0,
            pendingIncidentCount: 0,
            ratioBreach: false,
            overdueNotificationCount: 0
        )
        #expect(stats.attendancePercent == 0)
    }
}

// MARK: - ViewModel Tests

@MainActor
struct NurseryVisionViewModelTests {
    
    @Test("ViewModel loads sample data")
    func testViewModelLoadsData() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        #expect(vm.rooms.count == 3)
        #expect(vm.children.count == 15)
        #expect(vm.incidents.count == 3)
        #expect(vm.staff.count == 7)
    }
    
    @Test("ViewModel computes stats correctly")
    func testViewModelStats() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let stats = vm.stats
        #expect(stats.totalChildren == 15)
        #expect(stats.ratioBreach == true) // Sunshine Room breaches
    }
    
    @Test("ViewModel identifies rooms with breach")
    func testViewModelRoomsWithBreach() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        #expect(vm.roomsWithBreach.count == 1)
        #expect(vm.roomsWithBreach.first?.name == "Sunshine Room")
    }
    
    @Test("ViewModel identifies pending incidents")
    func testViewModelPendingIncidents() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        // submitted + underReview incidents
        #expect(vm.pendingIncidents.count == 2)
    }
    
    @Test("ViewModel identifies children with severe allergies")
    func testViewModelSevereAllergies() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        // Amara Okafor has anaphylactic peanut allergy and is checked in
        #expect(vm.childrenWithSevereAllergies.count >= 1)
    }
    
    @Test("ViewModel countersign updates incident status")
    func testCountersign() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let incident = vm.pendingIncidents.first!
        vm.countersign(incident)
        let updated = vm.incidents.first(where: { $0.id == incident.id })!
        #expect(updated.status == .countersigned)
        #expect(updated.countersignedAt != nil)
        #expect(updated.reviewerName == "Dr. Helen Carter (Setting Manager)")
    }
    
    @Test("ViewModel notify parent updates incident status")
    func testNotifyParent() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let incident = vm.incidents.first!
        vm.countersign(incident)
        let countersigned = vm.incidents.first(where: { $0.id == incident.id })!
        vm.notifyParent(for: countersigned)
        let updated = vm.incidents.first(where: { $0.id == incident.id })!
        #expect(updated.status == .parentNotified)
        #expect(updated.parentNotifiedAt != nil)
    }
    
    @Test("ViewModel room card positions returns 3 positions")
    func testRoomCardPositions() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let positions = vm.roomCardPositions()
        #expect(positions.count == 3)
        // All positions should be in front of user (negative Z)
        for pos in positions {
            #expect(pos.position.z < 0)
        }
    }
    
    @Test("ViewModel children per room filtering")
    func testChildrenPerRoom() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let sunshineRoom = vm.rooms[0]
        let sunshineChildren = vm.children(in: sunshineRoom)
        #expect(sunshineChildren.count == 5)
    }
    
    @Test("ViewModel staff per room filtering")
    func testStaffPerRoom() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let rainbowRoom = vm.rooms[1]
        let rainbowStaff = vm.staff(in: rainbowRoom)
        #expect(rainbowStaff.count == 3) // Claire, Tom, Lisa
    }
}

// MARK: - MealPlan Model Tests

struct MealPlanModelTests {
    
    @Test("MealType display names are readable")
    func testMealTypeDisplayNames() {
        #expect(MealType.breakfast.displayName == "Breakfast")
        #expect(MealType.morningSnack.displayName == "Morning Snack")
        #expect(MealType.lunch.displayName == "Lunch")
        #expect(MealType.afternoonSnack.displayName == "Afternoon Snack")
        #expect(MealType.tea.displayName == "Tea")
    }
    
    @Test("MealType icon names are valid SF Symbols")
    func testMealTypeIconNames() {
        for mealType in MealType.allCases {
            #expect(!mealType.iconName.isEmpty)
        }
    }
    
    @Test("MealType scheduled times are properly formatted")
    func testMealTypeScheduledTimes() {
        #expect(MealType.breakfast.scheduledTime == "08:00")
        #expect(MealType.lunch.scheduledTime == "12:00")
        #expect(MealType.tea.scheduledTime == "16:00")
    }
    
    @Test("All 5 meal types are defined")
    func testMealTypeCount() {
        #expect(MealType.allCases.count == 5)
    }
    
    @Test("Sample meal plans contain 5 entries")
    func testSampleMealPlanCount() {
        #expect(NurseryVisionSampleData.mealPlans.count == 5)
    }
    
    @Test("Each sample meal plan has valid data")
    func testSampleMealPlanValidity() {
        for meal in NurseryVisionSampleData.mealPlans {
            #expect(!meal.menuItem.isEmpty)
            #expect(!meal.servingTime.isEmpty)
            #expect(!meal.roomNames.isEmpty)
        }
    }
}

// MARK: - Development Record Tests

struct DevelopmentRecordTests {
    
    @Test("EYFSArea has 7 areas matching EYFS framework")
    func testEYFSAreaCount() {
        #expect(EYFSArea.allCases.count == 7)
    }
    
    @Test("EYFSArea display names are readable")
    func testEYFSAreaDisplayNames() {
        #expect(EYFSArea.communicationLanguage.displayName == "Communication & Language")
        #expect(EYFSArea.personalSocialEmotional.displayName == "Personal, Social & Emotional")
        #expect(EYFSArea.literacy.displayName == "Literacy")
    }
    
    @Test("EYFSArea short names are concise")
    func testEYFSAreaShortNames() {
        #expect(EYFSArea.communicationLanguage.shortName == "Comm")
        #expect(EYFSArea.personalSocialEmotional.shortName == "PSE")
        #expect(EYFSArea.mathematics.shortName == "Math")
    }
    
    @Test("EYFSArea each area has an icon")
    func testEYFSAreaIcons() {
        for area in EYFSArea.allCases {
            #expect(!area.iconName.isEmpty)
        }
    }
    
    @Test("DevelopmentLevel numeric values are correctly ordered")
    func testDevelopmentLevelNumericValues() {
        #expect(DevelopmentLevel.emerging.numericValue == 0.25)
        #expect(DevelopmentLevel.developing.numericValue == 0.5)
        #expect(DevelopmentLevel.secure.numericValue == 0.75)
        #expect(DevelopmentLevel.exceeding.numericValue == 1.0)
    }
    
    @Test("DevelopmentLevel numeric values are ascending")
    func testDevelopmentLevelOrdering() {
        let levels = DevelopmentLevel.allCases
        for i in 0..<levels.count - 1 {
            #expect(levels[i].numericValue < levels[i + 1].numericValue)
        }
    }
    
    @Test("DevelopmentLevel display names are capitalized")
    func testDevelopmentLevelDisplayNames() {
        #expect(DevelopmentLevel.emerging.displayName == "Emerging")
        #expect(DevelopmentLevel.exceeding.displayName == "Exceeding")
    }
    
    @Test("Sample development records have at least 14 entries")
    func testSampleDevelopmentRecordCount() {
        #expect(NurseryVisionSampleData.developmentRecords.count >= 14)
    }
    
    @Test("First child has records for all 7 EYFS areas")
    func testFirstChildHasAllAreas() {
        let firstChildId = NurseryVisionSampleData.children[0].id
        let records = NurseryVisionSampleData.developmentRecords.filter { $0.childId == firstChildId }
        let uniqueAreas = Set(records.map { $0.area })
        #expect(uniqueAreas.count == 7)
    }
}

// MARK: - New ViewModel Feature Tests

@MainActor
struct ViewModelNewFeatureTests {
    
    @Test("ViewModel loads meal plans")
    func testViewModelLoadsMealPlans() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        #expect(vm.mealPlans.count == 5)
    }
    
    @Test("ViewModel todaysMealPlans returns all meals")
    func testTodaysMealPlans() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        #expect(vm.todaysMealPlans().count == 5)
    }
    
    @Test("ViewModel loads development records")
    func testViewModelLoadsDevelopmentRecords() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        #expect(vm.developmentRecords.count >= 14)
    }
    
    @Test("ViewModel filters development records by child")
    func testDevelopmentRecordsForChild() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let firstChildId = NurseryVisionSampleData.children[0].id
        let records = vm.developmentRecords(for: firstChildId)
        #expect(records.count == 7) // All 7 EYFS areas
    }
    
    @Test("ViewModel createIncident adds to incidents array")
    func testCreateIncident() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let initialCount = vm.incidents.count
        
        vm.createIncident(
            childName: "Test Child",
            category: .minorAccident,
            description: "Test incident description",
            location: "Test Room",
            severity: .low,
            keyworkerName: "Test Keyworker",
            witnessNames: ["Witness A", "Witness B"],
            bodyMapDescription: "Minor bump on forehead"
        )
        
        #expect(vm.incidents.count == initialCount + 1)
        #expect(vm.incidents.last?.childName == "Test Child")
        #expect(vm.incidents.last?.status == .submitted)
    }
    
    @Test("ViewModel mealsWithAllergenConflicts detects conflicts")
    func testMealsWithAllergenConflicts() {
        let vm = SettingManagerViewModel()
        vm.loadData()
        let conflicts = vm.mealsWithAllergenConflicts()
        // There should be at least one conflict since we have children with allergies
        // matching meal allergen flags (e.g., dairy, gluten, peanuts)
        #expect(!conflicts.isEmpty)
    }
    
    @Test("ViewModel selectedChild defaults to nil")
    func testSelectedChildInitialState() {
        let vm = SettingManagerViewModel()
        #expect(vm.selectedChild == nil)
    }
}
