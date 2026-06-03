# SE4020 - Mobile Application Design & Development
## Assignment 02 Part B - NurseryConnectVision

> Submission Instructions: This README is completed as the full assignment report document, as required.

### Demo Video
[Watch the Application Demo Video](https://drive.google.com/file/d/1Ycv39zQfRbaib58l7x9X3M-0bfEGQWdF/view?usp=sharing)

---

## Student Details

| Field | Details |
|---|---|
| **Student ID** | IT22515612 |
| **Student Name** | Bamunusinghe S A N |
| **Chosen User Role** | Setting Manager |
| **Selected Feature 1** | Operations Hub Window (Dashboard, Ratio Monitor, Incident Queue) |
| **Selected Feature 2** | NurseryOverview ImmersiveSpace (Holographic columns, 3D dioramas, incident orbs) |

---

## 01. Feature Selection & Role Justification

### Chosen User Role
**Setting Manager** - requires a holistic operational view across all rooms, staff, children, incidents, and compliance metrics simultaneously.

### Selected Features
1. **Operations Hub Window**: A persistent dashboard with stats, EYFS ratio monitoring, incident queue, and allergen alerts.
2. **NurseryOverview ImmersiveSpace**: A spatial 3D representation of the nursery using holographic columns, dioramas, and severity orbs.
3. **Spatial Incident Detail View**: Features a RIDDOR-aligned countersign workflow.
4. **Child Progress Volumetric View**: A 3D EYFS developmental progress viewer.
5. **Meal Planner View**: A UK FSA-compliant meal planner with allergen conflict detection.

### Justification
- **Operational overview requirement**: The Setting Manager requires simultaneous visibility of attendance, staff-to-child ratio compliance, pending incidents, and meal service status. A spatial multi-window environment is ideal for this.
- **EYFS and Ofsted compliance criticality**: Real-time 3D visualisation of ratio breaches provides immediate situational awareness that flat interfaces cannot match.
- **Incident countersign authority**: Under the EYFS/RIDDOR workflow, the Setting Manager must countersign all incident reports before parent notification is dispatched.

---

## 02. App Functionality

### Overview
NurseryConnect Vision is a multi-window spatial dashboard that enables Setting Managers to oversee nursery operations in an immersive environment.

### Screen Descriptions
- **Operations Hub Window**: Opens at 900x650 points with a glass background. Displays dashboard stats, EYFS ratio monitor, incident queue, and allergen alerts.
- **NurseryOverview ImmersiveSpace**: Uses mixed immersion style. Displays room pedestals encoding ratio compliance (teal/amber/red), floating incident orbs based on severity, and 3D room dioramas.
- **Meal Planner View**: Presents the weekly meal plan with a TabView selector and allergen conflict detection.
- **Create Incident View**: A spatial form for RIDDOR-aligned incident creation.
- **Child Progress Volumetric View**: Uses `.windowStyle(.volumetric)` to display genuine 3D arc geometry for EYFS development levels.
- **Spatial Room and Incident Detail Windows**: Detail views tied to spatial entities for context.

### Navigation
Implements a multi-window architecture native to visionOS. Uses `openWindow(id)` to spawn secondary windows and spatial gestures (tap, drag, long press) within the immersive space. Features an ornament toolbar outside the window chrome for key actions.

### Data Persistence
The app uses in-memory state models initialized from `NurseryVisionSampleData`. Models conform to `Codable`, `Identifiable`, and `Sendable` for multi-window concurrent access safety.

### Error Handling
Includes fallback UI materials (`SimpleMaterial` instead of `PhysicallyBasedMaterial`) for reliable simulator rendering, and async entity construction via `Task { @MainActor in }` to prevent watchdog timeouts during scene setup.

---

## 03. User Interface Design

### Visual Design
Follows Apple's HIG for visionOS:
- **Glass materials**: Uses `.glassBackgroundEffect()` for the signature visionOS translucent appearance.
- **3D semantic encoding**: Column height and colour encode ratio compliance. Orb size, colour, and pulsing animations encode incident severity.
- **Simultaneous spatial awareness**: Elements are spatially arranged so the Setting Manager can assess the entire nursery at a glance.

### Usability
- **Mixed immersion for context**: Keeps the physical environment visible, maintaining spatial awareness and preventing disorientation.
- **Hover effects**: Every tappable element uses `.hoverEffect()` for spatial feedback.
- **Multi-Window Coexistence**: Carefully positioned entities to avoid overlapping with flat windows in the user's visual field.

### UI Components Used
- SwiftUI declarative windows, ornaments, attachments, and volumetric styles.
- RealityKit for 3D entities (`ModelEntity`), `ImmersiveSpace`, and `RealityView`.
- SF Symbols 5 for vector-scalable, spatial context-aware iconography.

---

## 04. Swift & SwiftUI Knowledge

### Code Quality
Follows the MVVM architectural pattern extended for visionOS's multi-window paradigm. Features strict concurrency (`Swift 6`) and comprehensive unit testing using the Swift Testing framework.

### Code Examples - Best Practices
- Uses `@Observable` macro for compiler-enforced reactive updates. The `SettingManagerViewModel` is injected as `@Environment` to sync state across all windows.
- Models conform to `Sendable` to ensure safe concurrent data access across multiple windows.
- Asynchronous task dispatching (`Task { @MainActor in }`) for complex scene construction.

### Advanced Concepts
- **RealityKit Integration**: Deep integration using Entity hierarchy, `MeshResource` primitives, and a custom `AnimationSystem` for floating, rotating, pulsing, and shimmering effects.
- **Spatial Gestures**: Implementation of `SpatialTapGesture`, `DragGesture`, and `LongPressGesture` with proper 3D coordinate space conversion (`value.convert(_:from:to:)`).
- **Hybrid UI**: SwiftUI attachments positioned relative to 3D entities via `RealityView`.

---

## 05. Testing & Debugging

### Testing
Implemented 57 pure unit tests using the Swift Testing framework (`@Test` macro).
- **Test Suites**: NurseryRoom ratio tests, VisionChildProfile tests, VisionIncident tests, Sample data integrity tests, SettingManagerViewModel tests, MealPlan tests, and EYFS Development tests.
- **Coverage Focus**: Verifies `isRatioCompliant`, incident `isOverdue` 2-hour window logic, allergen conflict detection (`mealsWithAllergenConflicts`), countersign workflow, and model data formatting.
- RealityKit entity construction and 3D behaviours were validated through manual testing and visual inspection in the visionOS simulator.

---

## 06. Regulatory Compliance Report

- **UK GDPR**: Adheres to Data Minimisation (allergen alerts only expose necessary data to staff without unnecessary PII), Accuracy (system-locked ISO 8601 timestamps), and Integrity & Confidentiality (spatial computing device worn only by Setting Manager).
- **EYFS Framework 2024**: Enforces staff-to-child ratios, tracks same-day parent notification (2-hour limit), and manages incident countersignatures.
- **Ofsted Inspection Readiness**: Provides immediate visual representation of ratio compliance, an immutable incident audit trail, and active allergen management evidence.
- **Children Act 1989 Safeguarding**: Supports DSL responsibilities with permanently timestamped safeguarding records and visibility of authorised collectors.
- **FSA and Nutrition**: Implements UK FSA Voluntary Food and Drink Guidelines with robust allergen conflict detection spanning 14 major allergens.

---

## 07. Documentation

### (a) Design Choices
- Chose `.mixed` immersion style over `.full` to keep the manager aware of the real physical environment.
- Used physical 3D metaphors (holographic columns for ratios, floating orbs for incidents) to justify the spatial medium.
- Applied progressive disclosure to the Operations Hub to prevent information overload.

### (b) Implementation Decisions
- Centralized all selection state (`selectedIncident`, `selectedRoom`) in an `@Observable` `SettingManagerViewModel` injected into the environment to synchronize across multiple windows.
- Utilized `SimpleMaterial` for 3D entities to ensure compatibility with the visionOS simulator, which lacks environment lighting data (IBL probes).

### (c) Challenges
- **Entity Visibility in Simulator**: `PhysicallyBasedMaterial` rendered black; solved by falling back to `SimpleMaterial`.
- **Watchdog Timeouts**: Synchronous RealityKit scene construction caused timeouts; solved by offloading to async `Task { @MainActor in }`.
- **Coordinate Space Confusion**: Moving dragged entities required understanding coordinate space conversion (`value.convert(_:from:to:)`).
- **Volumetric Clipping**: 3D arcs clipped outside the bounds; solved by appropriately scaling all geometry.

### (d) Submission Quality Checklist
- [x] Functional MVP
- [x] Multi-Window UI
- [x] RealityKit Integration
- [x] Unit Tests (57 tests)
- [x] Report Documented in README

---

## 08. Reflection

### What went well?
- The integration of SwiftUI attachments within RealityKit scenes provided excellent readability for labels.
- The multi-window architecture effectively demonstrated a dashboard tailored for concurrent operational oversight.
- `@Observable` provided seamless synchronization of state across multiple detached spatial windows.

### What would you do differently?
- Default to `SimpleMaterial` from the very start of development to avoid simulator rendering issues.
- Plan spatial entity positions on paper before coding, as adjusting 3D layout coordinates iteratively in the simulator is time-consuming.

### AI Tool Usage
AI assistance (Claude) was used for approximately 45% of the codebase, primarily for:
- Writing `SpatialEntityBuilder` column and diorama construction patterns.
- Diagnosing the RealityView make closure watchdog timeout.
- Assisting in the formulation of the Chapter 6 regulatory analysis.
All AI-generated code was reviewed, understood, tested, and modified before inclusion.

---

*SE4020 - Mobile Application Design & Development | Semester 1, 2026 | SLIIT*
