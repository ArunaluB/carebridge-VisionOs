//
//  CreateIncidentView.swift
//  NurseryConnectVision
//
//  SE4020 Assignment 2 — Part B
//  Bamunusinghe S A N | IT22515612
//

import SwiftUI

struct CreateIncidentView: View {
    @Environment(SettingManagerViewModel.self) private var viewModel
    @Environment(\.dismissWindow) private var dismissWindow
    
    // MARK: - Form State
    @State private var selectedChildIndex: Int = 0
    @State private var category: IncidentCategory = .minorAccident
    @State private var severity: IncidentSeverity = .low
    @State private var location: String = ""
    @State private var description: String = ""
    @State private var witnesses: String = ""
    @State private var bodyMapDescription: String = ""
    @State private var showValidationError: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // MARK: - Header
            headerSection
                .padding(.horizontal, 32)
                .padding(.top, 24)
                .padding(.bottom, 16)
            
            Divider()
                .padding(.horizontal, 32)
            
            // MARK: - Form Content
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // MARK: - Child Details Section
                    formSection(title: "Child Details", icon: "person.fill") {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Select Child")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Picker("Child", selection: $selectedChildIndex) {
                                ForEach(Array(viewModel.children.enumerated()), id: \.offset) { index, child in
                                    Text(child.fullName).tag(index)
                                }
                            }
                            .pickerStyle(.menu)
                            .accessibilityLabel("Select child involved in incident")
                        }
                    }
                    
                    // MARK: - Incident Classification Section
                    formSection(title: "Incident Classification", icon: "tag.fill") {
                        VStack(alignment: .leading, spacing: 14) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Category")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Picker("Category", selection: $category) {
                                    ForEach(IncidentCategory.allCases, id: \.self) { cat in
                                        Label(cat.displayName, systemImage: cat.iconName).tag(cat)
                                    }
                                }
                                .pickerStyle(.menu)
                                .accessibilityLabel("Select incident category")
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Severity")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Picker("Severity", selection: $severity) {
                                    ForEach(IncidentSeverity.allCases, id: \.self) { sev in
                                        HStack {
                                            Circle()
                                                .fill(sev.color)
                                                .frame(width: 10, height: 10)
                                            Text(sev.displayName)
                                        }
                                        .tag(sev)
                                    }
                                }
                                .pickerStyle(.segmented)
                                .accessibilityLabel("Select incident severity level")
                            }
                        }
                    }
                    
                    // MARK: - Details Section
                    formSection(title: "Details", icon: "doc.text.fill") {
                        VStack(alignment: .leading, spacing: 14) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Location")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                TextField("e.g. Rainbow Room — Free Play Area", text: $location)
                                    .textFieldStyle(.roundedBorder)
                                    .accessibilityLabel("Incident location")
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Description")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                TextEditor(text: $description)
                                    .frame(minHeight: 100)
                                    .padding(4)
                                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                                    .accessibilityLabel("Incident description")
                            }
                        }
                    }
                    
                    // MARK: - Witnesses & Evidence Section
                    formSection(title: "Witnesses & Evidence", icon: "eye.fill") {
                        VStack(alignment: .leading, spacing: 14) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Witnesses")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                TextField("Comma-separated names", text: $witnesses)
                                    .textFieldStyle(.roundedBorder)
                                    .accessibilityLabel("Witness names, comma separated")
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Body Map Description")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                TextEditor(text: $bodyMapDescription)
                                    .frame(minHeight: 80)
                                    .padding(4)
                                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                                    .accessibilityLabel("Body map description of injuries")
                            }
                        }
                    }
                    
                    // MARK: - Validation Error
                    if showValidationError {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.circle.fill")
                                .foregroundStyle(Color(red: 1.0, green: 0.42, blue: 0.42))
                            Text("Please fill in the required fields: Location and Description.")
                                .font(.subheadline)
                                .foregroundStyle(Color(red: 1.0, green: 0.42, blue: 0.42))
                        }
                        .padding(12)
                        .background(Color(red: 1.0, green: 0.42, blue: 0.42).opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
                        .transition(.opacity)
                    }
                    
                    // MARK: - Submit Button
                    HStack {
                        Spacer()
                        Button {
                            submitIncident()
                        } label: {
                            Label("Submit Incident Report", systemImage: "paperplane.fill")
                                .font(.headline)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 0.31, green: 0.80, blue: 0.77))
                        .hoverEffect()
                        .accessibilityLabel("Submit incident report")
                        Spacer()
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
                .padding(32)
            }
        }
        .glassBackgroundEffect()
        .animation(.easeInOut, value: showValidationError)
    }
    
    // MARK: - Header
    private var headerSection: some View {
        HStack(spacing: 10) {
            Image(systemName: "plus.circle.fill")
                .font(.title)
                .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Report New Incident")
                    .font(.largeTitle.bold())
                Text("EYFS Statutory Incident & Accident Recording")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
        }
        .accessibilityLabel("Report new incident form")
    }
    
    // MARK: - Form Section Builder
    private func formSection<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .foregroundStyle(Color(red: 0.31, green: 0.80, blue: 0.77))
                Text(title)
                    .font(.title3.bold())
            }
            
            content()
        }
        .padding(16)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
    
    // MARK: - Submit Logic
    private func submitIncident() {
        // Validate required fields
        guard !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            showValidationError = true
            return
        }
        
        showValidationError = false
        
        let selectedChild = viewModel.children.indices.contains(selectedChildIndex)
            ? viewModel.children[selectedChildIndex]
            : nil
        
        let witnessNames = witnesses
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        
        viewModel.createIncident(
            childName: selectedChild?.fullName ?? "Unknown",
            category: category,
            description: description,
            location: location,
            severity: severity,
            keyworkerName: selectedChild?.assignedKeyworkerName ?? "Unassigned",
            witnessNames: witnessNames,
            bodyMapDescription: bodyMapDescription
        )
        
        viewModel.showToast("Incident report submitted successfully")
        dismissWindow(id: "create-incident")
    }
}
