import Foundation

enum NurseryVisionSampleData {
    
    static let rooms: [NurseryRoom] = [
        NurseryRoom(
            id: UUID(uuidString: "A1000000-0000-0000-0000-000000000001")!,
            name: "Sunshine Room",
            ageGroup: .babies,
            capacity: 9,
            currentChildCount: 7,
            presentStaffCount: 2
        ),
        NurseryRoom(
            id: UUID(uuidString: "A1000000-0000-0000-0000-000000000002")!,
            name: "Rainbow Room",
            ageGroup: .toddlers,
            capacity: 12,
            currentChildCount: 8,
            presentStaffCount: 3
        ),
        NurseryRoom(
            id: UUID(uuidString: "A1000000-0000-0000-0000-000000000003")!,
            name: "Star Room",
            ageGroup: .preschool,
            capacity: 24,
            currentChildCount: 14,
            presentStaffCount: 2
        )
    ]
    
    static let children: [VisionChildProfile] = {
        let sunshineRoomId = UUID(uuidString: "A1000000-0000-0000-0000-000000000001")!
        let rainbowRoomId  = UUID(uuidString: "A1000000-0000-0000-0000-000000000002")!
        let starRoomId     = UUID(uuidString: "A1000000-0000-0000-0000-000000000003")!
        let cal = Calendar.current
        let now = Date()
        func dob(years: Int, months: Int = 0) -> Date {
            cal.date(byAdding: .month, value: -(years * 12 + months), to: now) ?? now
        }
        
        return [
            // Sunshine Room — babies
            VisionChildProfile(id: UUID(), fullName: "Amara Okafor", dateOfBirth: dob(years: 1, months: 2), roomAssignment: "Sunshine Room", roomId: sunshineRoomId, assignedKeyworkerName: "Sarah Mitchell", allergies: [AllergenRecord(id: UUID(), allergenName: "Peanuts", severity: .anaphylactic)], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Liam Patel", dateOfBirth: dob(years: 0, months: 10), roomAssignment: "Sunshine Room", roomId: sunshineRoomId, assignedKeyworkerName: "Sarah Mitchell", allergies: [], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Isla Campbell", dateOfBirth: dob(years: 1, months: 5), roomAssignment: "Sunshine Room", roomId: sunshineRoomId, assignedKeyworkerName: "James Owen", allergies: [AllergenRecord(id: UUID(), allergenName: "Milk", severity: .allergy)], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Noah Williams", dateOfBirth: dob(years: 1, months: 0), roomAssignment: "Sunshine Room", roomId: sunshineRoomId, assignedKeyworkerName: "James Owen", allergies: [], attendanceStatus: .absent),
            VisionChildProfile(id: UUID(), fullName: "Fatima Hassan", dateOfBirth: dob(years: 1, months: 8), roomAssignment: "Sunshine Room", roomId: sunshineRoomId, assignedKeyworkerName: "Sarah Mitchell", allergies: [AllergenRecord(id: UUID(), allergenName: "Eggs", severity: .intolerance)], attendanceStatus: .checkedIn),
            // Rainbow Room — toddlers
            VisionChildProfile(id: UUID(), fullName: "Oliver Thompson", dateOfBirth: dob(years: 2, months: 6), roomAssignment: "Rainbow Room", roomId: rainbowRoomId, assignedKeyworkerName: "Claire Johnson", allergies: [], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Sophia Chen", dateOfBirth: dob(years: 2, months: 9), roomAssignment: "Rainbow Room", roomId: rainbowRoomId, assignedKeyworkerName: "Claire Johnson", allergies: [AllergenRecord(id: UUID(), allergenName: "Dairy", severity: .intolerance)], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Elijah Adebayo", dateOfBirth: dob(years: 2, months: 3), roomAssignment: "Rainbow Room", roomId: rainbowRoomId, assignedKeyworkerName: "Tom Davies", allergies: [], attendanceStatus: .expected),
            VisionChildProfile(id: UUID(), fullName: "Grace O'Brien", dateOfBirth: dob(years: 2, months: 11), roomAssignment: "Rainbow Room", roomId: rainbowRoomId, assignedKeyworkerName: "Claire Johnson", allergies: [AllergenRecord(id: UUID(), allergenName: "Gluten", severity: .allergy)], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Mohammed Ali", dateOfBirth: dob(years: 2, months: 7), roomAssignment: "Rainbow Room", roomId: rainbowRoomId, assignedKeyworkerName: "Tom Davies", allergies: [], attendanceStatus: .checkedIn),
            // Star Room — preschool
            VisionChildProfile(id: UUID(), fullName: "Freya Andersen", dateOfBirth: dob(years: 4, months: 1), roomAssignment: "Star Room", roomId: starRoomId, assignedKeyworkerName: "Emma Walsh", allergies: [], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Muhammad Hassan", dateOfBirth: dob(years: 3, months: 8), roomAssignment: "Star Room", roomId: starRoomId, assignedKeyworkerName: "Emma Walsh", allergies: [], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Chloe Nguyen", dateOfBirth: dob(years: 4, months: 3), roomAssignment: "Star Room", roomId: starRoomId, assignedKeyworkerName: "David Reid", allergies: [AllergenRecord(id: UUID(), allergenName: "Sesame", severity: .allergy)], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Benjamin Clarke", dateOfBirth: dob(years: 3, months: 10), roomAssignment: "Star Room", roomId: starRoomId, assignedKeyworkerName: "David Reid", allergies: [], attendanceStatus: .checkedIn),
            VisionChildProfile(id: UUID(), fullName: "Aisha Musa", dateOfBirth: dob(years: 4, months: 6), roomAssignment: "Star Room", roomId: starRoomId, assignedKeyworkerName: "Emma Walsh", allergies: [], attendanceStatus: .expected)
        ]
    }()
    
    static let incidents: [VisionIncident] = {
        return [
            VisionIncident(
                id: UUID(),
                childId: children[0].id,
                childName: "Amara Okafor",
                keyworkerName: "Sarah Mitchell",
                category: .allergicReaction,
                status: .submitted,
                dateTime: Date(timeIntervalSinceNow: -5700),
                description: "Amara came into contact with peanut residue on the sensory table. She developed mild facial swelling and hives on her arms. EpiPen was NOT administered — swelling reduced after antihistamine. Parents were called immediately.",
                location: "Sunshine Room — Sensory Area",
                severity: .high,
                witnessNames: ["James Owen", "Reception desk volunteer"],
                bodyMapDescription: "Hives on both forearms; facial swelling around eyes",
                submittedAt: Date(timeIntervalSinceNow: -5400),
                reviewedAt: nil,
                countersignedAt: nil,
                reviewerName: nil,
                parentNotifiedAt: nil,
                acknowledgedAt: nil
            ),
            VisionIncident(
                id: UUID(),
                childId: children[5].id,
                childName: "Oliver Thompson",
                keyworkerName: "Claire Johnson",
                category: .firstAidRequired,
                status: .underReview,
                dateTime: Date(timeIntervalSinceNow: -1500),
                description: "Oliver tripped over a loose corner of the play mat during free play and hit his forehead on the edge of the wooden block shelf. A small cut approximately 1cm was cleaned and a dressing applied. He was fully conscious throughout.",
                location: "Rainbow Room — Free Play Area",
                severity: .medium,
                witnessNames: ["Tom Davies"],
                bodyMapDescription: "1cm cut to forehead — right side",
                submittedAt: Date(timeIntervalSinceNow: -1200),
                reviewedAt: Date(timeIntervalSinceNow: -600),
                countersignedAt: nil,
                reviewerName: nil,
                parentNotifiedAt: nil,
                acknowledgedAt: nil
            ),
            VisionIncident(
                id: UUID(),
                childId: children[11].id,
                childName: "Muhammad Hassan",
                keyworkerName: "Emma Walsh",
                category: .minorAccident,
                status: .countersigned,
                dateTime: Date(timeIntervalSinceNow: -86400),
                description: "Muhammad slipped on the wet outdoor decking after rain and grazed his right knee. No bleeding, surface graze only. He was upset briefly but settled quickly with comfort.",
                location: "Star Room — Outdoor Area",
                severity: .low,
                witnessNames: ["David Reid"],
                bodyMapDescription: "Surface graze right knee",
                submittedAt: Date(timeIntervalSinceNow: -86100),
                reviewedAt: Date(timeIntervalSinceNow: -84000),
                countersignedAt: Date(timeIntervalSinceNow: -82800),
                reviewerName: "Claire Johnson (Setting Manager)",
                parentNotifiedAt: Date(timeIntervalSinceNow: -82000),
                acknowledgedAt: nil
            )
        ]
    }()
    
    static let staff: [StaffMember] = [
        StaffMember(id: UUID(), name: "Sarah Mitchell", role: "Senior Keyworker", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000001")!, roomName: "Sunshine Room", isPresent: true),
        StaffMember(id: UUID(), name: "James Owen", role: "Keyworker", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000001")!, roomName: "Sunshine Room", isPresent: true),
        StaffMember(id: UUID(), name: "Claire Johnson", role: "Room Leader", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000002")!, roomName: "Rainbow Room", isPresent: true),
        StaffMember(id: UUID(), name: "Tom Davies", role: "Keyworker", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000002")!, roomName: "Rainbow Room", isPresent: true),
        StaffMember(id: UUID(), name: "Lisa Park", role: "Keyworker", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000002")!, roomName: "Rainbow Room", isPresent: false),
        StaffMember(id: UUID(), name: "Emma Walsh", role: "Senior Keyworker", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000003")!, roomName: "Star Room", isPresent: true),
        StaffMember(id: UUID(), name: "David Reid", role: "Keyworker", roomId: UUID(uuidString: "A1000000-0000-0000-0000-000000000003")!, roomName: "Star Room", isPresent: true)
    ]
    
    // MARK: - Meal Plans
    
    static let mealPlans: [MealPlan] = [
        MealPlan(
            id: UUID(),
            mealType: .breakfast,
            menuItem: "Porridge with Honey & Banana",
            allergenFlags: ["Oats", "Dairy"],
            servingTime: "08:00",
            roomNames: ["Sunshine Room", "Rainbow Room", "Star Room"],
            notes: "Ensure dairy-free alternative for Isla Campbell (Milk allergy) and Sophia Chen (Dairy intolerance). Serve honey only to children over 12 months."
        ),
        MealPlan(
            id: UUID(),
            mealType: .morningSnack,
            menuItem: "Rice Cakes & Sliced Apple",
            allergenFlags: [],
            servingTime: "10:00",
            roomNames: ["Sunshine Room", "Rainbow Room", "Star Room"],
            notes: "Allergen-free snack suitable for all children. Cut apple into age-appropriate sizes for babies room."
        ),
        MealPlan(
            id: UUID(),
            mealType: .lunch,
            menuItem: "Chicken & Vegetable Pasta Bake",
            allergenFlags: ["Gluten", "Dairy"],
            servingTime: "12:00",
            roomNames: ["Sunshine Room", "Rainbow Room", "Star Room"],
            notes: "Gluten-free pasta alternative for Grace O'Brien (Gluten allergy). Dairy-free cheese topping for Isla Campbell and Sophia Chen."
        ),
        MealPlan(
            id: UUID(),
            mealType: .afternoonSnack,
            menuItem: "Breadsticks & Hummus",
            allergenFlags: ["Gluten", "Sesame"],
            servingTime: "14:30",
            roomNames: ["Sunshine Room", "Rainbow Room", "Star Room"],
            notes: "Sesame-free hummus option for Chloe Nguyen (Sesame allergy). Provide rice cakes as gluten-free alternative for Grace O'Brien."
        ),
        MealPlan(
            id: UUID(),
            mealType: .tea,
            menuItem: "Cheese Sandwiches & Fruit",
            allergenFlags: ["Gluten", "Dairy"],
            servingTime: "16:00",
            roomNames: ["Sunshine Room", "Rainbow Room", "Star Room"],
            notes: "Gluten-free bread for Grace O'Brien. Dairy-free spread for Isla Campbell and Sophia Chen. Ensure peanut-free environment for Amara Okafor."
        )
    ]
    
    // MARK: - Development Records
    
    static let developmentRecords: [ChildDevelopmentRecord] = {
        let now = Date()
        let cal = Calendar.current
        func daysAgo(_ days: Int) -> Date {
            cal.date(byAdding: .day, value: -days, to: now) ?? now
        }
        
        let child0Id = children[0].id  // Amara Okafor
        let child5Id = children[5].id  // Oliver Thompson
        let child10Id = children[10].id // Freya Andersen
        
        return [
            // Amara Okafor — all 7 EYFS areas
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .communicationLanguage, level: .developing,
                observation: "Amara is beginning to use two-word phrases such as 'more milk' and 'bye bye'. She responds to her name consistently and follows simple instructions during circle time.",
                date: daysAgo(3)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .physicalDevelopment, level: .secure,
                observation: "Amara walks confidently and is beginning to climb small steps with support. She can pick up small objects using a pincer grip and enjoys stacking blocks.",
                date: daysAgo(5)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .personalSocialEmotional, level: .developing,
                observation: "Amara plays alongside other children but is beginning to show interest in parallel play. She can self-settle at nap time and shows empathy when peers are upset.",
                date: daysAgo(7)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .literacy, level: .emerging,
                observation: "Amara enjoys looking at picture books and will turn pages independently. She points to familiar images when named and babbles while 'reading'.",
                date: daysAgo(10)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .mathematics, level: .emerging,
                observation: "Amara is beginning to understand 'more' and 'all gone' concepts. She can sort large objects by colour with support and stacks up to 4 blocks.",
                date: daysAgo(12)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .understandingWorld, level: .developing,
                observation: "Amara shows curiosity about natural objects brought into the room. She explores sensory materials with enthusiasm and recognises her own reflection in the mirror.",
                date: daysAgo(14)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child0Id, childName: "Amara Okafor",
                area: .expressiveArtsDesign, level: .developing,
                observation: "Amara enjoys mark-making with chunky crayons and explores paint with her hands. She sways to music and attempts to clap along to familiar nursery rhymes.",
                date: daysAgo(2)
            ),
            
            // Oliver Thompson — selected areas
            ChildDevelopmentRecord(
                id: UUID(), childId: child5Id, childName: "Oliver Thompson",
                area: .communicationLanguage, level: .secure,
                observation: "Oliver uses three to four word sentences and is beginning to ask simple questions. He can retell a familiar story with prompts and enjoys singing nursery rhymes.",
                date: daysAgo(4)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child5Id, childName: "Oliver Thompson",
                area: .physicalDevelopment, level: .secure,
                observation: "Oliver runs confidently and can kick a ball with direction. He uses a fork independently at mealtimes and is beginning to attempt dressing himself.",
                date: daysAgo(6)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child5Id, childName: "Oliver Thompson",
                area: .mathematics, level: .developing,
                observation: "Oliver can count to 5 with one-to-one correspondence. He recognises basic shapes and can complete simple inset puzzles. Beginning to use size language ('big' and 'little').",
                date: daysAgo(8)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child5Id, childName: "Oliver Thompson",
                area: .personalSocialEmotional, level: .developing,
                observation: "Oliver is learning to share toys with peers and can wait for a short turn during group activities. He sometimes needs adult support to manage frustration during transitions.",
                date: daysAgo(1)
            ),
            
            // Freya Andersen — selected areas
            ChildDevelopmentRecord(
                id: UUID(), childId: child10Id, childName: "Freya Andersen",
                area: .literacy, level: .exceeding,
                observation: "Freya recognises all letters in her name and can write them independently. She blends simple CVC words and enjoys creating her own stories during free play, dictating to adults.",
                date: daysAgo(2)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child10Id, childName: "Freya Andersen",
                area: .mathematics, level: .secure,
                observation: "Freya counts reliably to 20 and can add two single-digit numbers using objects. She understands ordinal language and can describe positions using 'next to', 'between', and 'behind'.",
                date: daysAgo(9)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child10Id, childName: "Freya Andersen",
                area: .expressiveArtsDesign, level: .exceeding,
                observation: "Freya creates detailed drawings of people and scenes with recognisable features. She uses scissors confidently and can mix primary colours to create secondary colours intentionally.",
                date: daysAgo(11)
            ),
            ChildDevelopmentRecord(
                id: UUID(), childId: child10Id, childName: "Freya Andersen",
                area: .understandingWorld, level: .secure,
                observation: "Freya talks about past events in her life and recognises differences between her family and others. She uses the class tablet to navigate simple learning apps independently.",
                date: daysAgo(15)
            )
        ]
    }()
}
