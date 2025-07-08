import SwiftUI
import RealityKit

// MARK: - NurseryRoom

struct NurseryRoom: Codable, Identifiable, Sendable {
    let id: UUID
    var name: String
    var ageGroup: AgeGroup
    var capacity: Int
    var currentChildCount: Int
    var presentStaffCount: Int
    
    enum AgeGroup: String, Codable, CaseIterable, Sendable {
        case babies      // 0-2 years, ratio 1:3
        case toddlers    // 2-3 years, ratio 1:4
        case preschool   // 3-5 years, ratio 1:8
        
        var requiredRatio: Int {
            switch self {
            case .babies:    return 3
            case .toddlers:  return 4
            case .preschool: return 8
            }
        }
        
        var displayName: String {
            switch self {
            case .babies:    return "Babies (0–2)"
            case .toddlers:  return "Toddlers (2–3)"
            case .preschool: return "Preschool (3–5)"
            }
        }
    }
    
    var maxChildrenAllowed: Int { presentStaffCount * ageGroup.requiredRatio }
    
    var isRatioCompliant: Bool { currentChildCount <= maxChildrenAllowed }
    
    var ratioStatusColor: Color {
        if !isRatioCompliant { return Color(red: 1.0, green: 0.42, blue: 0.42) }
        if currentChildCount >= maxChildrenAllowed - 1 { return Color(red: 1.0, green: 0.70, blue: 0.28) }
        return Color(red: 0.31, green: 0.80, blue: 0.77)
    }
    
    var ratioStatusUIColor: UIColor {
        if !isRatioCompliant { return UIColor(red: 1.0, green: 0.42, blue: 0.42, alpha: 1.0) }
        if currentChildCount >= maxChildrenAllowed - 1 { return UIColor(red: 1.0, green: 0.70, blue: 0.28, alpha: 1.0) }
        return UIColor(red: 0.31, green: 0.80, blue: 0.77, alpha: 1.0)
    }
    
    var ratioText: String { "\(presentStaffCount) staff : \(currentChildCount) children" }
    
    var utilizationPercent: Double {
        guard maxChildrenAllowed > 0 else { return 1.0 }
        return Double(currentChildCount) / Double(maxChildrenAllowed)
    }
}

// MARK: - VisionChildProfile

struct VisionChildProfile: Codable, Identifiable, Sendable {
    let id: UUID
    var fullName: String
    var dateOfBirth: Date
    var roomAssignment: String
    var roomId: UUID
    var assignedKeyworkerName: String
    var allergies: [AllergenRecord]
    var attendanceStatus: AttendanceStatus
    
    var age: Int {
        Calendar.current.dateComponents([.year], from: dateOfBirth, to: Date()).year ?? 0
    }
    
    var hasAllergies: Bool { !allergies.isEmpty }
    
    var hasSevereAllergy: Bool {
        allergies.contains { $0.severity == .anaphylactic }
    }
    
    var initials: String {
        let parts = fullName.split(separator: " ")
        return parts.prefix(2).compactMap { $0.first }.map(String.init).joined()
    }
}

// MARK: - AllergenRecord

struct AllergenRecord: Codable, Identifiable, Sendable {
    let id: UUID
    var allergenName: String
    var severity: AllergenSeverity
    
    enum AllergenSeverity: String, Codable, Sendable {
        case intolerance, allergy, anaphylactic
        
        var displayName: String {
            switch self {
            case .intolerance:  return "Intolerance"
            case .allergy:      return "Allergy"
            case .anaphylactic: return "Anaphylactic ⚠️"
            }
        }
        
        var color: Color {
            switch self {
            case .intolerance:  return .yellow
            case .allergy:      return .orange
            case .anaphylactic: return Color(red: 1.0, green: 0.42, blue: 0.42)
            }
        }
    }
}

// MARK: - AttendanceStatus

enum AttendanceStatus: String, Codable, CaseIterable, Sendable {
    case expected, checkedIn, checkedOut, absent
    
    var displayName: String {
        switch self {
        case .expected:   return "Expected"
        case .checkedIn:  return "Checked In"
        case .checkedOut: return "Checked Out"
        case .absent:     return "Absent"
        }
    }
    
    var color: Color {
        switch self {
        case .expected:   return .blue
        case .checkedIn:  return Color(red: 0.31, green: 0.80, blue: 0.77)
        case .checkedOut: return .gray
        case .absent:     return Color(red: 1.0, green: 0.42, blue: 0.42)
        }
    }
}

// MARK: - VisionIncident

struct VisionIncident: Codable, Identifiable, Sendable {
    let id: UUID
    var childId: UUID
    var childName: String
    var keyworkerName: String
    var category: IncidentCategory
    var status: IncidentStatus
    var dateTime: Date
    var description: String
    var location: String
    var severity: IncidentSeverity
    var witnessNames: [String]
    var bodyMapDescription: String
    
    var submittedAt: Date?
    var reviewedAt: Date?
    var countersignedAt: Date?
    var reviewerName: String?
    var parentNotifiedAt: Date?
    var acknowledgedAt: Date?
    
    var hoursSinceSubmission: Double {
        guard let submitted = submittedAt else { return 0 }
        return Date().timeIntervalSince(submitted) / 3600.0
    }
    
    var isOverdue: Bool { status == .submitted && hoursSinceSubmission > 2.0 }
    var isCriticallyOverdue: Bool { status == .submitted && hoursSinceSubmission > 4.0 }
    
    var overdueLabel: String {
        if isCriticallyOverdue { return "CRITICAL — \(Int(hoursSinceSubmission))h overdue" }
        if isOverdue { return "OVERDUE — \(Int(hoursSinceSubmission))h" }
        return ""
    }
    
    var canCountersign: Bool {
        status == .submitted || status == .underReview
    }
    
    var timeAgoText: String {
        let mins = Int(Date().timeIntervalSince(dateTime) / 60)
        if mins < 60 { return "\(mins) min ago" }
        let hrs = mins / 60
        if hrs < 24 { return "\(hrs)h ago" }
        return "\(hrs / 24)d ago"
    }
}

// MARK: - IncidentCategory

enum IncidentCategory: String, Codable, CaseIterable, Sendable {
    case minorAccident, firstAidRequired, safeguardingConcern,
         nearMiss, allergicReaction, medicalIncident
    
    var displayName: String {
        switch self {
        case .minorAccident:       return "Minor Accident"
        case .firstAidRequired:    return "First Aid Required"
        case .safeguardingConcern: return "Safeguarding Concern"
        case .nearMiss:            return "Near Miss"
        case .allergicReaction:    return "Allergic Reaction"
        case .medicalIncident:     return "Medical Incident"
        }
    }
    
    var derivedSeverity: IncidentSeverity {
        switch self {
        case .safeguardingConcern, .medicalIncident, .allergicReaction: return .high
        case .firstAidRequired, .nearMiss: return .medium
        case .minorAccident: return .low
        }
    }
    
    var iconName: String {
        switch self {
        case .minorAccident:       return "bandage.fill"
        case .firstAidRequired:    return "cross.case.fill"
        case .safeguardingConcern: return "shield.fill"
        case .nearMiss:            return "exclamationmark.triangle.fill"
        case .allergicReaction:    return "allergens"
        case .medicalIncident:     return "stethoscope"
        }
    }
}

// MARK: - IncidentSeverity

enum IncidentSeverity: String, Codable, CaseIterable, Sendable {
    case low, medium, high
    
    var displayName: String { rawValue.capitalized }
    
    var color: Color {
        switch self {
        case .low:    return Color(red: 0.66, green: 0.90, blue: 0.81)
        case .medium: return Color(red: 1.0, green: 0.70, blue: 0.28)
        case .high:   return Color(red: 1.0, green: 0.42, blue: 0.42)
        }
    }
    
    var uiColor: UIColor {
        switch self {
        case .low:    return UIColor(red: 0.66, green: 0.90, blue: 0.81, alpha: 1.0)
        case .medium: return UIColor(red: 1.0, green: 0.70, blue: 0.28, alpha: 1.0)
        case .high:   return UIColor(red: 1.0, green: 0.42, blue: 0.42, alpha: 1.0)
        }
    }
    
    var orbRadius: Float {
        switch self { case .low: return 0.04; case .medium: return 0.06; case .high: return 0.08 }
    }
}

// MARK: - IncidentStatus

enum IncidentStatus: String, Codable, CaseIterable, Sendable {
    case draft, submitted, underReview, countersigned, parentNotified, acknowledged
    
    var displayName: String {
        switch self {
        case .draft:           return "Draft"
        case .submitted:       return "Submitted"
        case .underReview:     return "Under Review"
        case .countersigned:   return "Countersigned"
        case .parentNotified:  return "Parent Notified"
        case .acknowledged:    return "Acknowledged"
        }
    }
    
    var color: Color {
        switch self {
        case .draft:           return .gray
        case .submitted:       return .blue
        case .underReview:     return Color(red: 1.0, green: 0.70, blue: 0.28)
        case .countersigned:   return Color(red: 0.31, green: 0.80, blue: 0.77)
        case .parentNotified:  return Color(red: 0.66, green: 0.90, blue: 0.81)
        case .acknowledged:    return .green
        }
    }
    
    var iconName: String {
        switch self {
        case .draft:           return "pencil.circle"
        case .submitted:       return "paperplane.fill"
        case .underReview:     return "eye.fill"
        case .countersigned:   return "checkmark.seal.fill"
        case .parentNotified:  return "bell.fill"
        case .acknowledged:    return "checkmark.circle.fill"
        }
    }
}

// MARK: - StaffMember

struct StaffMember: Codable, Identifiable, Sendable {
    let id: UUID
    var name: String
    var role: String
    var roomId: UUID
    var roomName: String
    var isPresent: Bool
}

// MARK: - NurseryStats

struct NurseryStats: Sendable {
    var totalChildren: Int
    var checkedInCount: Int
    var absentCount: Int
    var expectedCount: Int
    var pendingIncidentCount: Int
    var ratioBreach: Bool
    var overdueNotificationCount: Int
    
    var attendancePercent: Double {
        guard totalChildren > 0 else { return 0 }
        return Double(checkedInCount) / Double(totalChildren)
    }
}

// MARK: - MealPlan

struct MealPlan: Codable, Identifiable, Sendable {
    let id: UUID
    var mealType: MealType
    var menuItem: String
    var allergenFlags: [String]
    var servingTime: String
    var roomNames: [String]
    var notes: String
}

// MARK: - MealType

enum MealType: String, Codable, CaseIterable, Sendable {
    case breakfast, morningSnack, lunch, afternoonSnack, tea
    
    var displayName: String {
        switch self {
        case .breakfast: return "Breakfast"
        case .morningSnack: return "Morning Snack"
        case .lunch: return "Lunch"
        case .afternoonSnack: return "Afternoon Snack"
        case .tea: return "Tea"
        }
    }
    
    var iconName: String {
        switch self {
        case .breakfast: return "sunrise.fill"
        case .morningSnack: return "cup.and.saucer.fill"
        case .lunch: return "fork.knife"
        case .afternoonSnack: return "carrot.fill"
        case .tea: return "mug.fill"
        }
    }
    
    var scheduledTime: String {
        switch self {
        case .breakfast: return "08:00"
        case .morningSnack: return "10:00"
        case .lunch: return "12:00"
        case .afternoonSnack: return "14:30"
        case .tea: return "16:00"
        }
    }
}

// MARK: - ChildDevelopmentRecord

struct ChildDevelopmentRecord: Codable, Identifiable, Sendable {
    let id: UUID
    var childId: UUID
    var childName: String
    var area: EYFSArea
    var level: DevelopmentLevel
    var observation: String
    var date: Date
}

// MARK: - EYFSArea

enum EYFSArea: String, Codable, CaseIterable, Sendable {
    case communicationLanguage
    case physicalDevelopment
    case personalSocialEmotional
    case literacy
    case mathematics
    case understandingWorld
    case expressiveArtsDesign
    
    var displayName: String {
        switch self {
        case .communicationLanguage:    return "Communication & Language"
        case .physicalDevelopment:       return "Physical Development"
        case .personalSocialEmotional:  return "Personal, Social & Emotional"
        case .literacy:                 return "Literacy"
        case .mathematics:              return "Mathematics"
        case .understandingWorld:        return "Understanding the World"
        case .expressiveArtsDesign:     return "Expressive Arts & Design"
        }
    }
    
    var shortName: String {
        switch self {
        case .communicationLanguage:    return "Comm"
        case .physicalDevelopment:       return "Phys"
        case .personalSocialEmotional:  return "PSE"
        case .literacy:                 return "Lit"
        case .mathematics:              return "Math"
        case .understandingWorld:        return "World"
        case .expressiveArtsDesign:     return "Arts"
        }
    }
    
    var iconName: String {
        switch self {
        case .communicationLanguage:    return "bubble.left.and.bubble.right.fill"
        case .physicalDevelopment:       return "figure.run"
        case .personalSocialEmotional:  return "heart.fill"
        case .literacy:                 return "book.fill"
        case .mathematics:              return "number.circle.fill"
        case .understandingWorld:        return "globe.europe.africa.fill"
        case .expressiveArtsDesign:     return "paintpalette.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .communicationLanguage:    return .nurseryTeal
        case .physicalDevelopment:       return .nurseryAmber
        case .personalSocialEmotional:  return .nurseryRed
        case .literacy:                 return Color.blue
        case .mathematics:              return Color.purple
        case .understandingWorld:        return .nurseryGreen
        case .expressiveArtsDesign:     return Color.pink
        }
    }
    
    var uiColor: UIColor {
        switch self {
        case .communicationLanguage:    return .nurseryTeal
        case .physicalDevelopment:       return .nurseryAmber
        case .personalSocialEmotional:  return .nurseryRed
        case .literacy:                 return .systemBlue
        case .mathematics:              return .systemPurple
        case .understandingWorld:        return .nurseryGreen
        case .expressiveArtsDesign:     return .systemPink
        }
    }
}

// MARK: - DevelopmentLevel

enum DevelopmentLevel: String, Codable, CaseIterable, Sendable {
    case emerging, developing, secure, exceeding
    
    var displayName: String { rawValue.capitalized }
    
    var numericValue: Float {
        switch self {
        case .emerging:   return 0.25
        case .developing: return 0.5
        case .secure:     return 0.75
        case .exceeding:  return 1.0
        }
    }
    
    var color: Color {
        switch self {
        case .emerging:   return .nurseryRed
        case .developing: return .nurseryAmber
        case .secure:     return .nurseryTeal
        case .exceeding:  return .nurseryGreen
        }
    }
}
