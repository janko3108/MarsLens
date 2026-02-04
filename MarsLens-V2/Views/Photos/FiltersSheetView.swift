//
//  FiltersSheetView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI

struct FiltersSheetView: View {
    @EnvironmentObject var photosStore: PhotosStore
    @Binding var showFilters: Bool
    @State private var showRangeWarning = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {

                    roverSection
                    modeSection
                    inputSection
                    sortSection

                }
                .padding(.horizontal, 22)
                .padding(.top, 12)
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        Task {
                            switch photosStore.dateMode {

                            case .earthDate:
                                await photosStore.refresh()

                            case .sol:
                                await photosStore.refresh()

                            case .earthRange:
                                let days = photosStore.rangeStart.daysBetween(photosStore.rangeEnd)
                                if days > 10 {
                                    showRangeWarning = true
                                    return
                                }
                                await photosStore.fetchRange()
                            }

                            showFilters = false
                        }
                    }
                }
            }

            .alert("Range too large", isPresented: $showRangeWarning) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Please select a range of 10 days or fewer.")
            }
        }.background(
            Color.black.opacity(0.92)
                .ignoresSafeArea()
        )
    }

    
    private var roverSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Rover")
                .font(.headline)

            HStack {
                ForEach(Rover.allCases) { rover in
                    Button {
                        photosStore.currentRover = rover
                    } label: {
                        Text(rover.displayName)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 14)
                            .background(
                                Capsule().fill(
                                    photosStore.currentRover == rover
                                    ? Color.blue.opacity(0.35)
                                    : Color.white.opacity(0.08)
                                )
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    
    private var modeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Mode")
                .font(.headline)

            HStack {
                modeButton(.earthDate, label: "Earth", icon: "globe")
                modeButton(.sol, label: "Sol", icon: "sun.max")
                modeButton(.earthRange, label: "Range", icon: "calendar")
            }
        }
    }

    private func modeButton(_ mode: PhotosStore.DateMode, label: String, icon: String) -> some View {
        Button {
            photosStore.dateMode = mode
            photosStore.resetPhotos()
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon)
                Text(label)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 14)
            .background(
                Capsule().fill(
                    photosStore.dateMode == mode
                    ? Color.blue.opacity(0.35)
                    : Color.white.opacity(0.08)
                )
            )
        }
        .buttonStyle(.plain)
    }

    
    @ViewBuilder
    private var inputSection: some View {
        switch photosStore.dateMode {

        case .earthDate:
            VStack(alignment: .leading, spacing: 8) {
                Text("Earth Date")
                    .font(.headline)

                DatePicker(
                    "Select date",
                    selection: $photosStore.selectedEarthDate,
                    displayedComponents: .date
                )
            }

        case .sol:
            VStack(alignment: .leading, spacing: 8) {
                Text("Sol")
                    .font(.headline)

                Stepper("Sol \(photosStore.selectedSol)", value: $photosStore.selectedSol, in: 0...5000)
            }

        case .earthRange:
            VStack(alignment: .leading, spacing: 12) {
                Text("Earth Range")
                    .font(.headline)

                DatePicker("Start", selection: $photosStore.rangeStart, displayedComponents: .date)
                DatePicker("End", selection: $photosStore.rangeEnd, displayedComponents: .date)
            }
        }
    }


    
    @ViewBuilder
    private var sortSection: some View {
        if photosStore.dateMode == .earthRange {
            VStack(alignment: .leading, spacing: 12) {
                Text("Sort")
                    .font(.headline)

                HStack {
                    Button("Newest first") {
                        photosStore.sortOrder = .newestFirst
                    }
                    .padding(.vertical, 6)
                    .padding(.horizontal, 12)
                    .background(
                        Capsule().fill(
                            photosStore.sortOrder == .newestFirst
                            ? Color.blue.opacity(0.35)
                            : Color.white.opacity(0.08)
                        )
                    )

                    Button("Oldest first") {
                        photosStore.sortOrder = .oldestFirst
                    }
                    .padding(.vertical, 6)
                    .padding(.horizontal, 12)
                    .background(
                        Capsule().fill(
                            photosStore.sortOrder == .oldestFirst
                            ? Color.blue.opacity(0.35)
                            : Color.white.opacity(0.08)
                        )
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }
}
