//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

@main
struct MarsLens_V2App: App {

    @StateObject private var photosStore = PhotosStore()
    @StateObject private var favoritesStore = FavoritesStore()
    @StateObject private var timelineStore = TimelineStore()
    @StateObject private var learnStore = LearnStore()

    @State private var showLaunchScreen = true

    init() {
        UINavigationBar.appearance().largeTitleTextAttributes = [
            .foregroundColor: UIColor.white
        ]
        UINavigationBar.appearance().titleTextAttributes = [
            .foregroundColor: UIColor.white
        ]

        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = UIColor.clear
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().standardAppearance = appearance

        UITabBar.appearance().barTintColor = UIColor.black
        UITabBar.appearance().backgroundColor = UIColor.black
        UITabBar.appearance().unselectedItemTintColor = UIColor.gray
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                RootTabView()
                    .opacity(showLaunchScreen ? 0 : 1)

                if showLaunchScreen {
                    LaunchScreen()
                        .transition(.opacity)
                }
            }
            .environmentObject(photosStore)
            .environmentObject(favoritesStore)
            .environmentObject(timelineStore)
            .environmentObject(learnStore)
            .background(Theme.spaceBlack)
            .environment(\.colorScheme, .dark)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation(.easeInOut(duration: 0.7)) {
                        showLaunchScreen = false
                    }
                }
            }
        }
    }
}
