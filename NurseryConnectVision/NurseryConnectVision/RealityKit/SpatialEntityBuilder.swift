import RealityKit
import SwiftUI

enum SpatialEntityBuilder {
    
    // MARK: - Holographic Column rising from floor
    static func buildHolographicColumn(
        for room: NurseryRoom,
        at position: SIMD3<Float>
    ) -> Entity {
        let root = Entity()
        root.name = "pedestal-\(room.id.uuidString)"
        
        // Floor Ring Anchor Pad
        let ringMesh = MeshResource.generateCylinder(height: 0.002, radius: 0.18)
        var ringMat = SimpleMaterial()
        ringMat.color = .init(tint: room.ratioStatusUIColor.withAlphaComponent(0.4))
        let ring = ModelEntity(mesh: ringMesh, materials: [ringMat])
        ring.position = SIMD3<Float>(position.x, 0.001, position.z)
        root.addChild(ring)
        
        // Light Beam Column Cylinder
        let colMesh = MeshResource.generateCylinder(height: position.y, radius: 0.012)
        var colMat = SimpleMaterial()
        colMat.color = .init(tint: room.ratioStatusUIColor.withAlphaComponent(0.18))
        let column = ModelEntity(mesh: colMesh, materials: [colMat])
        column.position = SIMD3<Float>(position.x, position.y / 2.0, position.z)
        root.addChild(column)
        
        return root
    }
    
    // MARK: - Mini 3D Diorama
    static func buildDiorama(for room: NurseryRoom) async -> Entity {
        let root = Entity()
        root.name = "diorama-\(room.id.uuidString)"
        
        switch room.ageGroup {
        case .babies:
            // Sunshine Room: Mini baby crib diorama
            let cribBase = MeshResource.generateBox(size: SIMD3<Float>(0.08, 0.008, 0.05), cornerRadius: 0.002)
            var woodMat = SimpleMaterial()
            woodMat.color = .init(tint: UIColor.brown)
            let base = ModelEntity(mesh: cribBase, materials: [woodMat])
            base.position = SIMD3<Float>(0, 0, 0)
            root.addChild(base)
            
            // Posts
            let postMesh = MeshResource.generateCylinder(height: 0.06, radius: 0.003)
            var whiteMat = SimpleMaterial()
            whiteMat.color = .init(tint: UIColor.white)
            
            let offsets = [
                SIMD3<Float>(-0.038, 0.03, -0.023),
                SIMD3<Float>( 0.038, 0.03, -0.023),
                SIMD3<Float>(-0.038, 0.03,  0.023),
                SIMD3<Float>( 0.038, 0.03,  0.023)
            ]
            for offset in offsets {
                let post = ModelEntity(mesh: postMesh, materials: [whiteMat])
                post.position = offset
                root.addChild(post)
            }
            
            // Bars
            let barMesh = MeshResource.generateCylinder(height: 0.05, radius: 0.001)
            for j in -2...2 {
                if j == 0 { continue }
                let xOff = Float(j) * 0.015
                let leftBar = ModelEntity(mesh: barMesh, materials: [whiteMat])
                leftBar.position = SIMD3<Float>(xOff, 0.025, -0.023)
                let rightBar = ModelEntity(mesh: barMesh, materials: [whiteMat])
                rightBar.position = SIMD3<Float>(xOff, 0.025,  0.023)
                root.addChild(leftBar)
                root.addChild(rightBar)
            }
            
        case .toddlers:
            // Rainbow Room: Mini stacked block tower
            let colors: [UIColor] = [.systemRed, .systemOrange, .systemYellow, .systemGreen, .systemBlue]
            for i in 0..<5 {
                let size = Float(0.05 - Double(i) * 0.008)
                let blockMesh = MeshResource.generateBox(size: SIMD3<Float>(size, 0.012, size), cornerRadius: 0.002)
                var blockMat = SimpleMaterial()
                blockMat.color = .init(tint: colors[i])
                let block = ModelEntity(mesh: blockMesh, materials: [blockMat])
                block.position = SIMD3<Float>(0, Float(i) * 0.013, 0)
                root.addChild(block)
            }
            
        case .preschool:
            // Star Room: Mini desk and chairs diorama
            let tableMesh = MeshResource.generateCylinder(height: 0.004, radius: 0.035)
            var blueMat = SimpleMaterial()
            blueMat.color = .init(tint: UIColor.systemTeal)
            let table = ModelEntity(mesh: tableMesh, materials: [blueMat])
            table.position = SIMD3<Float>(0, 0.025, 0)
            root.addChild(table)
            
            // Table legs
            let legMesh = MeshResource.generateCylinder(height: 0.025, radius: 0.002)
            var legMat = SimpleMaterial()
            legMat.color = .init(tint: UIColor.lightGray)
            let legOffsets = [
                SIMD3<Float>(-0.02, 0.0125, -0.02),
                SIMD3<Float>( 0.02, 0.0125, -0.02),
                SIMD3<Float>(-0.02, 0.0125,  0.02),
                SIMD3<Float>( 0.02, 0.0125,  0.02)
            ]
            for offset in legOffsets {
                let leg = ModelEntity(mesh: legMesh, materials: [legMat])
                leg.position = offset
                root.addChild(leg)
            }
        }
        
        return root
    }
    
    // MARK: - Cinematic Sparkles Dust Field
    static func buildCinematicSparkles() -> [Entity] {
        var sparkles: [Entity] = []
        let colors: [UIColor] = [.systemTeal, .systemBlue, .white, .systemOrange]
        
        for i in 0..<35 {
            let x = Float.random(in: -2.0...2.0)
            let y = Float.random(in: 0.5...2.5)
            let z = Float.random(in: -2.5 ... -1.0)
            
            let radius = Float.random(in: 0.003...0.008)
            let mesh = MeshResource.generateSphere(radius: radius)
            
            var material = SimpleMaterial()
            let randomColor = colors.randomElement() ?? .white
            material.color = .init(tint: randomColor.withAlphaComponent(CGFloat.random(in: 0.4...0.8)))
            material.roughness = .float(0.1)
            material.metallic = .float(0.9)
            
            let sparkle = ModelEntity(mesh: mesh, materials: [material])
            sparkle.position = SIMD3<Float>(x, y, z)
            sparkle.name = "sparkle-\(i)"
            sparkles.append(sparkle)
        }
        return sparkles
    }

    // MARK: - Room Card Entity
    static func buildRoomCard(
        for room: NurseryRoom,
        at position: SIMD3<Float>,
        yRotation: Float = 0.0
    ) async -> ModelEntity {
        let mesh = MeshResource.generateBox(
            size: SIMD3<Float>(0.40, 0.25, 0.015),
            cornerRadius: 0.008
        )
        
        var material = SimpleMaterial()
        material.color = .init(tint: room.ratioStatusUIColor.withAlphaComponent(0.85))
        material.roughness = .float(0.6)
        material.metallic = .float(0.05)
        
        let cardEntity = ModelEntity(mesh: mesh, materials: [material])
        cardEntity.position = position
        cardEntity.transform.rotation = simd_quatf(angle: yRotation, axis: SIMD3<Float>(0, 1, 0))
        cardEntity.components.set(HoverEffectComponent())
        cardEntity.generateCollisionShapes(recursive: false)
        cardEntity.components.set(InputTargetComponent())
        cardEntity.name = "room-\(room.id.uuidString)"
        
        // Add text label above card
        let labelEntity = await buildTextLabel(
            line1: room.name,
            line2: room.ratioText,
            line3: room.isRatioCompliant ? "✓ Compliant" : "⚠ RATIO BREACH",
            color: room.isRatioCompliant ? UIColor.white : UIColor.yellow,
            position: SIMD3<Float>(0, 0, 0.012)
        )
        cardEntity.addChild(labelEntity)
        
        // Add Floating Programmatic 3D Diorama Model above the card face
        let diorama = await buildDiorama(for: room)
        diorama.position = SIMD3<Float>(0, 0.16, 0.02)
        cardEntity.addChild(diorama)
        
        // Breach indicator
        if !room.isRatioCompliant {
            let outlineMesh = MeshResource.generateBox(
                size: SIMD3<Float>(0.42, 0.27, 0.013),
                cornerRadius: 0.010
            )
            var outlineMaterial = SimpleMaterial()
            outlineMaterial.color = .init(tint: UIColor(red: 1.0, green: 0.2, blue: 0.2, alpha: 0.6))
            let outlineEntity = ModelEntity(mesh: outlineMesh, materials: [outlineMaterial])
            outlineEntity.position = SIMD3<Float>(0, 0, -0.001)
            outlineEntity.name = "breach-outline"
            cardEntity.addChild(outlineEntity)
        }
        
        return cardEntity
    }
    
    // MARK: - Incident Severity Orb
    static func buildIncidentOrb(
        for incident: VisionIncident,
        at position: SIMD3<Float>
    ) async -> ModelEntity {
        let radius = incident.severity.orbRadius
        let mesh = MeshResource.generateSphere(radius: radius)
        
        var material = SimpleMaterial()
        material.color = .init(tint: incident.severity.uiColor.withAlphaComponent(0.90))
        material.roughness = .float(0.3)
        material.metallic = .float(0.1)
        
        let orb = ModelEntity(mesh: mesh, materials: [material])
        orb.position = position
        orb.name = "incident-\(incident.id.uuidString)"
        orb.generateCollisionShapes(recursive: false)
        orb.components.set(InputTargetComponent())
        orb.components.set(HoverEffectComponent())
        
        // For high severity / overdue, add a glow ring around the orb
        if incident.severity == .high || incident.isOverdue {
            let glowMesh = MeshResource.generateSphere(radius: radius * 1.4)
            var glowMaterial = SimpleMaterial()
            glowMaterial.color = .init(tint: incident.severity.uiColor.withAlphaComponent(0.3))
            let glowEntity = ModelEntity(mesh: glowMesh, materials: [glowMaterial])
            glowEntity.name = "glow-ring"
            orb.addChild(glowEntity)
        }
        
        // Label below orb
        let labelEntity = await buildTextLabel(
            line1: incident.childName,
            line2: incident.category.displayName,
            line3: incident.isOverdue ? "OVERDUE" : incident.timeAgoText,
            color: incident.isOverdue ? UIColor.yellow : UIColor.white,
            position: SIMD3<Float>(0, -(radius + 0.04), 0)
        )
        orb.addChild(labelEntity)
        
        return orb
    }
    
    // MARK: - Attendance Arc
    static func buildAttendanceArc(
        stats: NurseryStats,
        at position: SIMD3<Float>
    ) async -> Entity {
        let arcRoot = Entity()
        arcRoot.position = position
        arcRoot.name = "attendance-arc"
        
        let total = max(stats.totalChildren, 1)
        let segments = [
            ("Checked In", stats.checkedInCount, UIColor(red: 0.31, green: 0.80, blue: 0.77, alpha: 1.0)),
            ("Expected", stats.expectedCount, UIColor.systemBlue),
            ("Absent", stats.absentCount, UIColor(red: 1.0, green: 0.42, blue: 0.42, alpha: 1.0))
        ]
        
        var xOffset: Float = -0.15
        for (label, count, color) in segments {
            let width: Float = Float(count) / Float(total) * 0.3
            guard width > 0.001 else { continue }
            
            let segMesh = MeshResource.generateBox(size: SIMD3<Float>(max(width, 0.02), 0.03, 0.01), cornerRadius: 0.005)
            var segMat = SimpleMaterial()
            segMat.color = .init(tint: color)
            let segEntity = ModelEntity(mesh: segMesh, materials: [segMat])
            segEntity.position = SIMD3<Float>(xOffset + width / 2, 0, 0)
            segEntity.name = "arc-\(label)"
            arcRoot.addChild(segEntity)
            xOffset += width + 0.005
        }
        
        // Title label
        let titleEntity = await buildTextLabel(
            line1: "Attendance Overview",
            line2: "\(stats.checkedInCount)/\(stats.totalChildren) Checked In",
            line3: "\(Int(stats.attendancePercent * 100))%",
            color: .white,
            position: SIMD3<Float>(0, 0.04, 0)
        )
        arcRoot.addChild(titleEntity)
        
        return arcRoot
    }
    
    // MARK: - Text Label Entity
    static func buildTextLabel(
        line1: String,
        line2: String,
        line3: String,
        color: UIColor,
        position: SIMD3<Float>
    ) async -> ModelEntity {
        let textMesh = MeshResource.generateText(
            "\(line1)\n\(line2)\n\(line3)",
            extrusionDepth: 0.001,
            font: .systemFont(ofSize: 0.018, weight: .semibold),
            containerFrame: CGRect(x: -0.15, y: -0.04, width: 0.30, height: 0.08),
            alignment: .center,
            lineBreakMode: .byTruncatingTail
        )
        
        var textMaterial = SimpleMaterial()
        textMaterial.color = .init(tint: color)
        
        let textEntity = ModelEntity(mesh: textMesh, materials: [textMaterial])
        textEntity.position = position
        textEntity.name = "label-\(line1)"
        
        return textEntity
    }
    
    // MARK: - Complete Nursery Scene Builder
    static func buildNurseryScene(viewModel: SettingManagerViewModel) async -> [Entity] {
        var entities: [Entity] = []
        
        // Holographic columns rising from floor for each card
        for item in viewModel.roomCardPositions() {
            let column = buildHolographicColumn(for: item.room, at: item.position)
            entities.append(column)
        }
        
        // Room cards
        for item in viewModel.roomCardPositions() {
            let card = await buildRoomCard(for: item.room, at: item.position, yRotation: item.rotation)
            entities.append(card)
        }
        
        // Incident orbs
        for item in viewModel.incidentOrbPositions() {
            let orb = await buildIncidentOrb(for: item.incident, at: item.position)
            entities.append(orb)
        }
        
        // Attendance arc below the 2D window
        let arc = await buildAttendanceArc(stats: viewModel.stats, at: SIMD3<Float>(0, 0.7, -1.5))
        entities.append(arc)
        
        // Cinematic sparkles dust field
        let sparkles = buildCinematicSparkles()
        entities.append(contentsOf: sparkles)
        
        // Apply spatial animations to all entities
        await MainActor.run {
            AnimationSystem.animateSceneEntities(entities)
        }
        
        return entities
    }
}
