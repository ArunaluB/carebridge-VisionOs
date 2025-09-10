//
//  AnimationSystem.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import RealityKit
import Foundation

/// Manages spatial animations for 3D entities in the nursery immersive space.
/// Demonstrates genuine spatial computing through dynamic, living 3D environments.
enum AnimationSystem {
    
    // MARK: - Floating Animation (Y-axis oscillation)
    /// Makes an entity gently float up and down — used for incident orbs
    @MainActor
    static func startFloating(entity: Entity, amplitude: Float = 0.015, duration: TimeInterval = 2.0) {
        let originalPosition = entity.position
        Task {
            while !Task.isCancelled {
                // Float up
                var upTransform = entity.transform
                upTransform.translation.y = originalPosition.y + amplitude
                entity.move(to: upTransform, relativeTo: entity.parent, duration: duration, timingFunction: .easeInOut)
                try? await Task.sleep(for: .seconds(duration))
                
                // Float down
                var downTransform = entity.transform
                downTransform.translation.y = originalPosition.y - amplitude * 0.5
                entity.move(to: downTransform, relativeTo: entity.parent, duration: duration, timingFunction: .easeInOut)
                try? await Task.sleep(for: .seconds(duration))
            }
        }
    }
    
    // MARK: - Rotation Animation (Y-axis continuous rotation)
    /// Makes an entity slowly rotate — used for diorama models
    @MainActor
    static func startRotating(entity: Entity, duration: TimeInterval = 10.0) {
        Task {
            while !Task.isCancelled {
                var rotatedTransform = entity.transform
                let currentRotation = entity.transform.rotation
                let halfTurn = simd_quatf(angle: .pi, axis: SIMD3<Float>(0, 1, 0))
                rotatedTransform.rotation = halfTurn * currentRotation
                entity.move(to: rotatedTransform, relativeTo: entity.parent, duration: duration / 2, timingFunction: .linear)
                try? await Task.sleep(for: .seconds(duration / 2))
            }
        }
    }
    
    // MARK: - Pulse Animation (Scale oscillation)
    /// Makes an entity pulse in size — used for breach indicators and high-severity alerts
    @MainActor
    static func startPulsing(entity: Entity, scaleRange: ClosedRange<Float> = 0.9...1.15) {
        let originalScale = entity.scale
        Task {
            while !Task.isCancelled {
                // Scale up
                var scaleUp = entity.transform
                scaleUp.scale = originalScale * scaleRange.upperBound
                entity.move(to: scaleUp, relativeTo: entity.parent, duration: 0.8, timingFunction: .easeInOut)
                try? await Task.sleep(for: .seconds(0.8))
                
                // Scale down
                var scaleDown = entity.transform
                scaleDown.scale = originalScale * scaleRange.lowerBound
                entity.move(to: scaleDown, relativeTo: entity.parent, duration: 0.8, timingFunction: .easeInOut)
                try? await Task.sleep(for: .seconds(0.8))
            }
        }
    }
    
    // MARK: - Apply Animations to Scene
    /// Automatically applies appropriate animations based on entity naming convention
    @MainActor
    static func animateSceneEntities(_ entities: [Entity]) {
        for entity in entities {
            applyAnimation(to: entity)
            // Also animate children recursively
            for child in entity.children {
                applyAnimation(to: child)
            }
        }
    }
    
    @MainActor
    private static func applyAnimation(to entity: Entity) {
        let name = entity.name
        
        // Incident orbs float gently
        if name.hasPrefix("incident-") {
            startFloating(entity: entity, amplitude: 0.02, duration: 2.5)
        }
        
        // Diorama models rotate slowly
        if name.hasPrefix("diorama-") {
            startRotating(entity: entity, duration: 12.0)
        }
        
        // Breach outlines pulse urgently
        if name == "breach-outline" {
            startPulsing(entity: entity, scaleRange: 0.95...1.08)
        }
        
        // Glow rings pulse
        if name == "glow-ring" {
            startPulsing(entity: entity, scaleRange: 0.85...1.2)
        }
        
        // Sparkles float very gently
        if name.hasPrefix("sparkle-") {
            let randomAmplitude = Float.random(in: 0.005...0.02)
            let randomDuration = TimeInterval.random(in: 3.0...6.0)
            startFloating(entity: entity, amplitude: randomAmplitude, duration: randomDuration)
        }
    }
}
