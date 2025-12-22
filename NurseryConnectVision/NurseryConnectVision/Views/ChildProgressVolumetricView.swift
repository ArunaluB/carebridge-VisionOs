//
//  ChildProgressVolumetricView.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI
import RealityKit

struct ChildProgressVolumetricView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    
    var body: some View {
        Group {
            if let selectedChild = viewModel.selectedChild {
                // MARK: - Child Selected: Show Visualization
                VStack(spacing: 20) {
                    // MARK: - Header
                    childHeader(for: selectedChild)
                    
                    // MARK: - 3D Bar Chart
                    developmentBarChart(for: selectedChild)
                    
                    // MARK: - Legend
                    legendSection
                }
                .padding(24)
            } else {
                // MARK: - No Child Selected
                ContentUnavailableView {
                    Label("No Child Selected", systemImage: "person.crop.circle.badge.questionmark")
                } description: {
                    Text("Select a child from the Operations Hub to view their EYFS development progress in 3D.")
                }
            }
        }
        .glassBackgroundEffect()
    }
    
    // MARK: - Child Header
    private func childHeader(for child: VisionChildProfile) -> some View {
        HStack(spacing: 14) {
            // Initials circle
            Circle()
                .fill(Color(red: 0.31, green: 0.80, blue: 0.77).opacity(0.25))
                .frame(width: 52, height: 52)
                .overlay {
                    Text(child.initials)
                        .font(.title3.bold())
                        .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
                }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(child.fullName)
                    .font(.title2.bold())
                Text(child.roomAssignment)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("EYFS Development")
                    .font(.caption.bold())
                    .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
                Text("7 Prime & Specific Areas")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .accessibilityLabel("Development progress for \(child.fullName), \(child.roomAssignment)")
    }
    
    // MARK: - 3D Bar Chart
    private func developmentBarChart(for child: VisionChildProfile) -> some View {
        RealityView { content in
            let records = viewModel.developmentRecords(for: child.id)
            let areas = EYFSArea.allCases
            let totalAreas = Float(areas.count)
            let spacing: Float = 0.08
            let startX = -((totalAreas - 1) * spacing) / 2.0
            
            // MARK: - Base Platform
            let baseMesh = MeshResource.generateBox(width: totalAreas * spacing + 0.06, height: 0.005, depth: 0.1)
            var baseMaterial = SimpleMaterial()
            baseMaterial.color = .init(tint: UIColor(white: 0.5, alpha: 0.3))
            let baseEntity = ModelEntity(mesh: baseMesh, materials: [baseMaterial])
            baseEntity.position = SIMD3<Float>(0, -0.01, 0)
            content.add(baseEntity)
            
            // MARK: - Bars for Each EYFS Area
            for (index, area) in areas.enumerated() {
                let matchingRecord = records.first { $0.area == area }
                let level = matchingRecord?.level
                let barHeight: Float = level != nil ? level!.numericValue * 0.3 : 0.02
                
                // Bar mesh
                let barMesh = MeshResource.generateBox(width: 0.06, height: barHeight, depth: 0.06)
                var barMaterial = SimpleMaterial()
                barMaterial.color = .init(tint: area.uiColor)
                let barEntity = ModelEntity(mesh: barMesh, materials: [barMaterial])
                
                // Position bar so bottom sits on platform
                let xPos = startX + Float(index) * spacing
                barEntity.position = SIMD3<Float>(xPos, barHeight / 2.0, 0)
                
                // Add collision and hover
                barEntity.components.set(CollisionComponent(shapes: [.generateBox(width: 0.06, height: barHeight, depth: 0.06)]))
                barEntity.components.set(HoverEffectComponent())
                
                content.add(barEntity)
                
                // MARK: - Text Labels
                let textMesh = MeshResource.generateText(
                    area.shortName,
                    extrusionDepth: 0.002,
                    font: .systemFont(ofSize: 0.018),
                    containerFrame: .zero,
                    alignment: .center,
                    lineBreakMode: .byTruncatingTail
                )
                var textMaterial = SimpleMaterial()
                textMaterial.color = .init(tint: .white)
                let textEntity = ModelEntity(mesh: textMesh, materials: [textMaterial])
                
                // Position text below the bar
                let textBounds = textEntity.visualBounds(relativeTo: nil)
                let textWidth = textBounds.extents.x
                textEntity.position = SIMD3<Float>(xPos - textWidth / 2.0, -0.03, 0.04)
                
                content.add(textEntity)
            }
        }
        .frame(minHeight: 280)
    }
    
    // MARK: - Legend
    private var legendSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Development Levels")
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            
            HStack(spacing: 16) {
                ForEach(DevelopmentLevel.allCases, id: \.self) { level in
                    HStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(level.color)
                            .frame(width: 14, height: 14)
                        Text(level.displayName)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding(12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
    }
}
