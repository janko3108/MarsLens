//
//  LearnView.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI

struct LearnView: View {

    @EnvironmentObject var store: LearnStore

    var body: some View {
        ZStack {
            StarBackground()
                .ignoresSafeArea()
                .allowsHitTesting(false)

            ScrollView {
                VStack(spacing: 18) {

                    searchBar

                    VStack(spacing: 14) {
                        ForEach(store.filteredCards) { card in
                            NavigationLink {
                                LearnDetailView(card: card)
                            } label: {
                                LearnCardView(card: card)
                            }
                            .buttonStyle(.plain)
                        }

                        if store.filteredCards.isEmpty {
                            Text("No topics match your search.")
                                .foregroundColor(.white.opacity(0.7))
                                .padding(.top, 40)
                        }
                    }
                }
                .padding(.horizontal, 18)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
        }
        .navigationTitle("Learn")
        .onAppear { store.load() }
    }

    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.7))

            TextField("Search topics (e.g. cameras, sol, radio)", text: $store.searchQuery)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .foregroundColor(.white)
        }
        .padding(10)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
