//
//  NurseryDataService.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import Foundation

// MARK: - Service Protocol

protocol NurseryDataServiceProtocol: Sendable {
    func loadRooms() async -> [NurseryRoom]
    func loadChildren() async -> [VisionChildProfile]
    func loadIncidents() async -> [VisionIncident]
    func loadStaff() async -> [StaffMember]
    func loadMealPlans() async -> [MealPlan]
    func loadDevelopmentRecords() async -> [ChildDevelopmentRecord]
}

// MARK: - Mock Service

final class MockNurseryDataService: NurseryDataServiceProtocol {
    func loadRooms() async -> [NurseryRoom] { NurseryVisionSampleData.rooms }
    func loadChildren() async -> [VisionChildProfile] { NurseryVisionSampleData.children }
    func loadIncidents() async -> [VisionIncident] { NurseryVisionSampleData.incidents }
    func loadStaff() async -> [StaffMember] { NurseryVisionSampleData.staff }
    func loadMealPlans() async -> [MealPlan] { NurseryVisionSampleData.mealPlans }
    func loadDevelopmentRecords() async -> [ChildDevelopmentRecord] { NurseryVisionSampleData.developmentRecords }
}
