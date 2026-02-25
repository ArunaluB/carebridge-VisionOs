//
//  NurseryOverviewImmersiveView.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI
import RealityKit

/// 3D ImmersiveSpace showing nursery room cards, incident orbs,
/// and attendance arc floating in the user's environment.
///
/// SIMULATOR FIXES APPLIED:
/// - Uses .mixed immersion (not .full) so content is visible
/// - All entities positioned in front of camera (negative Z)
/// - Uses SimpleMaterial for reliable rendering
/// - Async entity generation to prevent watchdog timeout
/// - World-anchored entities at human-scale (metres)
///
/// SPATIAL COMPUTING ENHANCEMENTS:
/// - RealityView with SwiftUI attachments for room info labels
/// - SpatialTapGesture for entity selection
/// - DragGesture for repositioning entities in 3D space
/// - LongPressGesture for visual highlight feedback
/// - AnimationSystem integration for floating, rotating, pulsing entities
struct NurseryOverviewImmersiveView: View {
    
    @Environment(SettingManagerViewModel.self) private var viewModel
    @Environment(\.openWindow) private var openWindow
    @Environment(\.dismissWindow) private var dismissWindow
    
    @State private var sceneEntities: [Entity] = []
    
    var body: some View {
        RealityView { content, attachments in
            // Create a world-anchored root entity as per FIX 4
            let worldAnchor = AnchorEntity(world: SIMD3<Float>(0, 0, 0))
            worldAnchor.name = "nursery-world-anchor"
            content.add(worldAnchor)
            
            // Build entities asynchronously to prevent watchdog timeout
            Task { @MainActor in
                let entities = await SpatialEntityBuilder.buildNurseryScene(viewModel: viewModel)
                for entity in entities {
                    worldAnchor.addChild(entity)
                }
                sceneEntities = entities
                
                // After building entities, also add SwiftUI attachments for room cards
                for item in viewModel.roomCardPositions() {
                    if let attachment = attachments.entity(for: "room-att-\(item.room.id.uuidString)") {
                        attachment.position = item.position + SIMD3<Float>(0, -0.17, 0.02)
                        worldAnchor.addChild(attachment)
                    }
                }
            }
        } update: { content, attachments in
            // Lightweight updates only — no new entity creation
        } attachments: {
            ForEach(viewModel.rooms) { room in
                Attachment(id: "room-att-\(room.id.uuidString)") {
                    RoomAttachmentLabel(room: room)
                }
            }
        }
        // MARK: - SpatialTapGesture (existing — entity selection)
        .gesture(
            SpatialTapGesture()
                .targetedToAnyEntity()
                .onEnded { value in
                    handleEntityTap(value.entity)
                }
        )
        // MARK: - Background Tap Gesture (new — close details when tapping empty space)
        .gesture(
            SpatialTapGesture()
                .onEnded { _ in
                    dismissWindow(id: "room-detail")
                    dismissWindow(id: "incident-detail")
                }
        )
        // MARK: - DragGesture (new — repositioning entities in 3D space)
        .gesture(
            DragGesture()
                .targetedToAnyEntity()
                .onChanged { value in
                    guard let parent = value.entity.parent else { return }
                    let newPos = value.convert(value.location3D, from: .local, to: parent)
                    value.entity.position = SIMD3<Float>(Float(newPos.x), Float(newPos.y), Float(newPos.z))
                }
        )
        // MARK: - LongPressGesture (new — visual highlight feedback)
        .gesture(
            LongPressGesture(minimumDuration: 0.5)
                .targetedToAnyEntity()
                .onEnded { value in
                    handleLongPress(value.entity)
                }
        )
        .accessibilityLabel("Nursery immersive overview with 3D room cards and incident indicators")
    }
    
    // MARK: - Entity Tap Handler
    private func handleEntityTap(_ entity: Entity) {
        let name = entity.name
        
        // Check if it's a room card
        if name.hasPrefix("room-") {
            let uuidString = String(name.dropFirst("room-".count))
            if let room = viewModel.rooms.first(where: { $0.id.uuidString == uuidString }) {
                viewModel.selectedRoom = room
                openWindow(id: "room-detail")
            }
        }
        
        // Check if it's an incident orb
        if name.hasPrefix("incident-") {
            let uuidString = String(name.dropFirst("incident-".count))
            if let incident = viewModel.incidents.first(where: { $0.id.uuidString == uuidString }) {
                viewModel.selectedIncident = incident
                openWindow(id: "incident-detail")
            }
        }
    }
    
    // MARK: - Long Press Handler (visual highlight feedback)
    private func handleLongPress(_ entity: Entity) {
        // Visual feedback - briefly scale up the entity
        let originalScale = entity.scale
        var scaleUp = entity.transform
        scaleUp.scale = originalScale * 1.3
        entity.move(to: scaleUp, relativeTo: entity.parent, duration: 0.2, timingFunction: .easeOut)
        
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(0.3))
            var scaleBack = entity.transform
            scaleBack.scale = originalScale
            entity.move(to: scaleBack, relativeTo: entity.parent, duration: 0.3, timingFunction: .easeInOut)
        }
    }
}

// MARK: - Room Attachment Label (SwiftUI in 3D space)

/// A SwiftUI view rendered as a RealityKit attachment below each room card,
/// displaying room name, child/staff counts, and ratio breach warnings.
private struct RoomAttachmentLabel: View {
    let room: NurseryRoom
    
    var body: some View {
        VStack(spacing: 6) {
            Text(room.name)
                .font(.headline.bold())
            HStack(spacing: 8) {
                Label("\(room.currentChildCount) children", systemImage: "person.2.fill")
                Label("\(room.presentStaffCount) staff", systemImage: "person.fill")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            
            if !room.isRatioCompliant {
                Text("⚠ RATIO BREACH")
                    .font(.caption2.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color(red: 1.0, green: 0.42, blue: 0.42), in: Capsule())
            }
        }
        .padding(12)
        .frame(width: 220)
        .glassBackgroundEffect()
    }
}
