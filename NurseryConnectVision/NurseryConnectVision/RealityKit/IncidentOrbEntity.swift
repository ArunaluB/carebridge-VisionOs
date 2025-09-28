import RealityKit
import SwiftUI

/// Convenience wrapper for creating incident severity orb entities
enum IncidentOrbEntity {
    
    /// Creates a complete incident orb with severity indicators
    static func create(
        incident: VisionIncident,
        position: SIMD3<Float>
    ) async -> ModelEntity {
        return await SpatialEntityBuilder.buildIncidentOrb(
            for: incident,
            at: position
        )
    }
    
    /// Creates a small severity dot indicator
    static func createSeverityDot(
        severity: IncidentSeverity,
        at position: SIMD3<Float>
    ) async -> ModelEntity {
        let radius: Float = 0.015
        let mesh = MeshResource.generateSphere(radius: radius)
        
        var material = SimpleMaterial()
        material.color = .init(tint: severity.uiColor.withAlphaComponent(0.9))
        material.roughness = .float(0.3)
        material.metallic = .float(0.1)
        
        let dot = ModelEntity(mesh: mesh, materials: [material])
        dot.position = position
        dot.name = "severity-dot-\(severity.rawValue)"
        dot.components.set(HoverEffectComponent())
        
        return dot
    }
}
