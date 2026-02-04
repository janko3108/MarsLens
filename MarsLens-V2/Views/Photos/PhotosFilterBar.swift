//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct PhotosFilterBar: View {
    @EnvironmentObject var photosStore: PhotosStore
    @State private var showRangeWarning = false

    var body: some View {
        VStack(spacing: 18) {

            
            roverSelector

            
            modeSelector

            
            queryControls

            
            sortRow
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 16)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color.black.opacity(0.25))
                .overlay(
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )
        )
        .padding(.horizontal)
        .alert("Range too large", isPresented: $showRangeWarning) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Please select a range of 10 days or fewer.")
        }
        .onChange(of: photosStore.sortOrder) { _ in
            photosStore.applySortOrder()
        }
    }

    
    private var roverSelector: some View {
        HStack(spacing: 14) {
            ForEach(Rover.allCases) { rover in
                Button {
                    photosStore.currentRover = rover
                    
                } label: {
                    Text(rover.displayName)
                        .font(.subheadline.weight(.semibold))
                        .padding(.vertical, 6)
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

    
    private var modeSelector: some View {
        HStack(spacing: 12) {
            modeButton("Earth", mode: .earthDate, icon: "globe.europe.africa.fill")
            modeButton("Sol", mode: .sol, icon: "sun.max.fill")
            modeButton("Range", mode: .earthRange, icon: "calendar.badge.plus")
        }
    }

    private func modeButton(
        _ title: String,
        mode: PhotosStore.DateMode,
        icon: String
    ) -> some View {
        Button {
            photosStore.dateMode = mode
            
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon)
                Text(title)
            }
            .font(.subheadline.weight(.medium))
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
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
    private var queryControls: some View {
        switch photosStore.dateMode {

        case .earthDate:
            HStack {
                DatePicker(
                    "",
                    selection: $photosStore.selectedEarthDate,
                    displayedComponents: .date
                )
                .labelsHidden()

                Button("Done") {
                    Task { await photosStore.refresh() }
                }
                .buttonStyle(.borderedProminent)
            }

        case .sol:
            HStack {
                Stepper(
                    "Sol \(photosStore.selectedSol)",
                    value: $photosStore.selectedSol,
                    in: 0...5000
                )

                Button("Done") {
                    Task { await photosStore.refresh() }
                }
                .buttonStyle(.borderedProminent)
            }

        case .earthRange:
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    DatePicker(
                        "Start",
                        selection: $photosStore.rangeStart,
                        displayedComponents: .date
                    )
                    .labelsHidden()

                    DatePicker(
                        "End",
                        selection: $photosStore.rangeEnd,
                        displayedComponents: .date
                    )
                    .labelsHidden()
                }

                Spacer()

                Button {
                    let days = photosStore.rangeStart.daysBetween(photosStore.rangeEnd)
                    if days > 10 {
                        showRangeWarning = true
                    } else {
                        Task { await photosStore.fetchRange() }
                    }
                } label: {
                    Image(systemName: "binoculars.fill")
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding(10)
                        .background(Color.blue.opacity(0.4))
                        .clipShape(Circle())
                }
            }
        }
    }

    
    private var sortRow: some View {
        HStack {
            Spacer()
            Menu {
                Button("Newest first") { photosStore.sortOrder = .newestFirst }
                Button("Oldest first") { photosStore.sortOrder = .oldestFirst }
            } label: {
                Label("Sort", systemImage: "arrow.up.arrow.down")
            }
        }
    }
}
