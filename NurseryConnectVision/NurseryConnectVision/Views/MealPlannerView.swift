//
//  MealPlannerView.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI

struct MealPlannerView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // MARK: - Header
                headerSection
                
                // MARK: - Meal Cards
                mealCardsSection
                
                // MARK: - Allergen Conflict Alerts
                allergenConflictSection
            }
            .padding(32)
        }
        .glassBackgroundEffect()
    }
    
    // MARK: - Header
    private var headerSection: some View {
        HStack(alignment: .center, spacing: 10) {
            Image(systemName: "fork.knife")
                .font(.title)
                .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Today's Meal Plan")
                    .font(.largeTitle.bold())
                Text(Date().formatted(date: .complete, time: .omitted))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .accessibilityLabel("Today's meal plan for \(Date().formatted(date: .complete, time: .omitted))")
    }
    
    // MARK: - Meal Cards Section
    private var mealCardsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(viewModel.todaysMealPlans()) { meal in
                mealCard(for: meal)
                    .hoverEffect()
            }
        }
    }
    
    // MARK: - Individual Meal Card
    private func mealCard(for meal: MealPlan) -> some View {
        HStack(alignment: .top, spacing: 16) {
            // Leading: Icon and time
            VStack(spacing: 6) {
                Image(systemName: meal.mealType.iconName)
                    .font(.title2)
                    .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
                Text(meal.servingTime)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(width: 50)
            .accessibilityLabel("\(meal.mealType.displayName) at \(meal.servingTime)")
            
            // Content
            VStack(alignment: .leading, spacing: 8) {
                // Meal type label
                Text(meal.mealType.displayName)
                    .font(.caption.bold())
                    .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
                
                // Menu item
                Text(meal.menuItem)
                    .font(.headline)
                    .accessibilityLabel("Menu item: \(meal.menuItem)")
                
                // Allergen flags
                if !meal.allergenFlags.isEmpty {
                    HStack(spacing: 6) {
                        ForEach(meal.allergenFlags, id: \.self) { allergen in
                            HStack(spacing: 4) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.caption2)
                                Text(allergen)
                                    .font(.caption2.bold())
                            }
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                allergenBadgeColor(for: allergen),
                                in: Capsule()
                            )
                            .accessibilityLabel("Allergen: \(allergen)")
                        }
                    }
                }
                
                // Room names
                if !meal.roomNames.isEmpty {
                    Text("Rooms: \(meal.roomNames.joined(separator: ", "))")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                // Notes
                if !meal.notes.isEmpty {
                    Text(meal.notes)
                        .font(.caption)
                        .italic()
                        .foregroundStyle(.tertiary)
                }
            }
            
            Spacer()
        }
        .padding(16)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
    
    // MARK: - Allergen Conflict Alerts Section
    private var allergenConflictSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(Color(red: 1.0, green: 0.42, blue: 0.42))
                Text("⚠️ Allergen Conflict Alerts")
                    .font(.title2.bold())
            }
            .accessibilityLabel("Allergen conflict alerts")
            
            let conflicts = viewModel.mealsWithAllergenConflicts()
            
            if conflicts.isEmpty {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                    Text("No allergen conflicts detected — all clear")
                        .foregroundStyle(.secondary)
                }
                .padding()
            } else {
                ForEach(conflicts, id: \.meal.id) { conflict in
                    conflictCard(meal: conflict.meal, affectedChildren: conflict.affectedChildren)
                        .hoverEffect()
                }
            }
        }
    }
    
    // MARK: - Conflict Card
    private func conflictCard(meal: MealPlan, affectedChildren: [VisionChildProfile]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            // Meal header
            HStack(spacing: 8) {
                Image(systemName: "allergens")
                    .foregroundStyle(Color(red: 1.0, green: 0.42, blue: 0.42))
                Text(meal.menuItem)
                    .font(.headline.bold())
                    .foregroundStyle(Color(red: 1.0, green: 0.42, blue: 0.42))
                Spacer()
                Text(meal.mealType.displayName)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color(red: 1.0, green: 0.42, blue: 0.42), in: Capsule())
            }
            
            Divider()
            
            // Affected children
            ForEach(affectedChildren) { child in
                HStack(spacing: 12) {
                    Circle()
                        .fill(Color(red: 1.0, green: 0.42, blue: 0.42).opacity(0.2))
                        .frame(width: 36, height: 36)
                        .overlay {
                            Text(child.initials)
                                .font(.caption2.bold())
                                .foregroundStyle(Color(red: 1.0, green: 0.42, blue: 0.42))
                        }
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(child.fullName)
                            .font(.subheadline.bold())
                        Text(child.roomAssignment)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    
                    Spacer()
                    
                    // Child's allergens
                    ForEach(child.allergies) { allergy in
                        HStack(spacing: 4) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .font(.caption2)
                            Text(allergy.allergenName)
                                .font(.caption2.bold())
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(allergy.severity.color, in: Capsule())
                    }
                }
                .accessibilityLabel("\(child.fullName) has allergy conflicts with \(meal.menuItem)")
            }
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 1.0, green: 0.42, blue: 0.42).opacity(0.08))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color(red: 1.0, green: 0.42, blue: 0.42).opacity(0.3), lineWidth: 1)
                }
        }
    }
    
    // MARK: - Helpers
    private func allergenBadgeColor(for allergen: String) -> Color {
        let severe = ["peanuts", "tree nuts", "shellfish", "eggs"]
        if severe.contains(where: { allergen.localizedCaseInsensitiveContains($0) }) {
            return Color(red: 1.0, green: 0.42, blue: 0.42)
        }
        return Color(red: 1.0, green: 0.70, blue: 0.28)
    }
}
