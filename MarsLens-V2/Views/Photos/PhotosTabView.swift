//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct PhotosTabView: View {
    @EnvironmentObject var photosStore: PhotosStore
    @State private var showFilters = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {

                PhotosGrid()
                    .navigationTitle("MarsLens")
                    .toolbarTitleDisplayMode(.inline)
                    .alert("Error", isPresented: .constant(photosStore.errorMessage != nil)) {
                        Button("OK", role: .cancel) {
                            photosStore.errorMessage = nil
                        }
                    } message: {
                        Text(photosStore.errorMessage ?? "")
                    }

               
                Button {
                    showFilters = true
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue.opacity(0.85))
                        .clipShape(Circle())
                        .shadow(radius: 10)
                }
                .padding(.bottom, 28)
                .padding(.trailing, 22)
            }
            .sheet(isPresented: $showFilters) {
                FiltersSheetView(showFilters: $showFilters)
                    .environmentObject(photosStore)
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
        }
        .background(
            LinearGradient(
                colors: [Theme.spaceBlack, Theme.deepSpace],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}
