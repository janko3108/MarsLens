// RootTabView.swift
//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {

            PhotosTabView()
                .tabItem {
                    Label("Photos", systemImage: "photo.on.rectangle")
                }

            NavigationStack {
                TimelineView()
            }
            .tabItem {
                Label("Timeline", systemImage: "clock")
            }

            NavigationStack {
                LearnView()          
            }
            .tabItem {
                Label("Learn", systemImage: "book.fill")
            }

            FavoritesTabView()
                .tabItem {
                    Image(systemName: "heart.fill")
                    Text("Favorites")
                }
            
            QuizTabView()
                .tabItem {
                    Label("Quiz", systemImage: "questionmark.circle")
                }
        }
    }
}
