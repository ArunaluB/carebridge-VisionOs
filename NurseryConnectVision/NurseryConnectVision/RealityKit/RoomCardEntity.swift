import RealityKit
import SwiftUI

/// Convenience wrapper for creating room card entities with standardized styling
enum RoomCardEntity {
    
    /// Creates a complete room card entity with status indicators
    static func create(
        room: NurseryRoom,
        position: SIMD3<Float>,
        rotation: Float = 0.0
    ) async -> ModelEntity {
        return await SpatialEntityBuilder.buildRoomCard(
            for: room,
            at: position,
            yRotation: rotation
        )
    }
    
    /// Creates a mini room status indicator (smaller, for secondary displays)
    static func createMiniIndicator(
        room: NurseryRoom,
        at position: SIMD3<Float>
    ) async -> ModelEntity {
        let mesh = MeshResource.generateBox(
            size: SIMD3<Float>(0.08, 0.08, 0.008),
            cornerRadius: 0.004
        )
        
        var material = SimpleMaterial()
        material.color = .init(tint: room.ratioStatusUIColor)
        material.roughness = .float(0.5)
        
        let indicator = ModelEntity(mesh: mesh, materials: [material])
        indicator.position = position
        indicator.name = "mini-room-\(room.id.uuidString)"
        indicator.generateCollisionShapes(recursive: false)
        indicator.components.set(InputTargetComponent())
        indicator.components.set(HoverEffectComponent())
        
        return indicator
    }
}
