//
//  NurseryConnectVisionApp.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI

@main
struct NurseryConnectVisionApp: App {
    
    @State private var viewModel = SettingManagerViewModel()
    @State private var immersionStyle: ImmersionStyle = .mixed
    
    var body: some Scene {
        
        // MARK: - Main Operations Window
        WindowGroup("Operations Hub", id: "operations-hub") {
            OperationsHubView()
                .environment(viewModel)
                .onAppear { viewModel.loadData() }
        }
        .defaultSize(width: 900, height: 650)
        .windowResizability(.contentMinSize)
        
        // MARK: - Incident Detail Window (opened on demand)
        WindowGroup("Incident Detail", id: "incident-detail") {
            SpatialIncidentDetailView()
                .environment(viewModel)
        }
        .defaultSize(width: 700, height: 500)
        
        // MARK: - Spatial Control Panel (opened when in immersive space)
        WindowGroup("Spatial Controls", id: "spatial-controls") {
            SpatialControlsView()
                .environment(viewModel)
        }
        .defaultSize(width: 350, height: 180)
        
        // MARK: - Room Detail Window (opened on demand)
        WindowGroup("Room Detail", id: "room-detail") {
            SpatialRoomDetailView()
                .environment(viewModel)
        }
        .defaultSize(width: 650, height: 480)
        
        // MARK: - Meal Planner Window
        WindowGroup("Meal Planner", id: "meal-planner") {
            MealPlannerView()
                .environment(viewModel)
        }
        .defaultSize(width: 700, height: 520)
        
        // MARK: - Create Incident Window
        WindowGroup("Create Incident", id: "create-incident") {
            CreateIncidentView()
                .environment(viewModel)
        }
        .defaultSize(width: 550, height: 650)
        
        // MARK: - Attendance Detail Window (wires existing view)
        WindowGroup("Attendance Detail", id: "attendance-detail") {
            AttendanceOverviewView()
                .environment(viewModel)
                .glassBackgroundEffect()
        }
        .defaultSize(width: 600, height: 480)
        
        // MARK: - Child Progress Volumetric Window
        WindowGroup("Child Progress", id: "child-progress") {
            ChildProgressVolumetricView()
                .environment(viewModel)
        }
        .windowStyle(.volumetric)
        .defaultSize(width: 0.6, height: 0.5, depth: 0.6, in: .meters)
        
        // MARK: - ImmersiveSpace (3D Nursery Overview)
        // .mixed keeps passthrough camera + overlays 3D entities
        // CRITICAL: DO NOT USE .full — it hides content in simulator
        ImmersiveSpace(id: "nursery-overview") {
            NurseryOverviewImmersiveView()
                .environment(viewModel)
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed)
    }
}
