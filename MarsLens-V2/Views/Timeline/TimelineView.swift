//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import NukeUI

struct TimelineView: View {

    @EnvironmentObject var store: TimelineStore
    @State private var scale: CGFloat = 1.0

    var body: some View {
        ZStack {
            StarBackground()
                .ignoresSafeArea()
                .allowsHitTesting(false)

            ScrollView(.horizontal, showsIndicators: false) {
                timelineContent
                    .padding(.horizontal, 60)
                    .padding(.vertical, 50)
            }
            .scrollBounceBehavior(.basedOnSize)

            zoomControls
        }
        .navigationTitle("Mission Timeline")
        .onAppear { store.load() }
    }
}

private extension TimelineView {

    
    var timelineContent: some View {
        HStack(alignment: .center, spacing: 20) {
            ForEach(Array(store.items.enumerated()), id: \.element.id) { index, item in
                
                
                timelineCard(item)

                
                if index < store.items.count - 1 {
                    timelineConnector(for: item)
                        .padding(.horizontal, 10)
                }
            }
        }
        
        
        .scaleEffect(scale, anchor: .leading)
        
        
        
        
        .frame(width: (CGFloat(store.items.count) * 360) * scale, alignment: .leading)
    }

    
    func timelineCard(_ item: TimelineItem) -> some View {
        NavigationLink {
            TimelineDetailView(item: item)
        } label: {
            VStack(spacing: 0) {
                TimelineNode(item: item)
                    .frame(width: 260)
                    .contentShape(Rectangle())
            }
            .padding(.vertical, 4)
            
        }
        .buttonStyle(.plain)
    }

    
    func timelineConnector(for item: TimelineItem) -> some View {
        VStack(spacing: 6) {
            Image(systemName: "arrow.right")
                .foregroundColor(.white.opacity(0.7))
                .font(.title2)

            Text("Sol \(item.solLabel)")
                .foregroundColor(.white.opacity(0.6))
                .font(.caption)
        }
        .frame(width: 40)
    }

    
    var zoomControls: some View {
        VStack {
            Spacer()
            HStack(spacing: 20) {
                
                Button {
                    
                    withAnimation { scale = max(0.2, scale - 0.2) }
                } label: { zoomButton("minus.magnifyingglass") }

               
                Button {
                    withAnimation { scale = min(2.0, scale + 0.2) }
                } label: { zoomButton("plus.magnifyingglass") }
            }
            .padding(.bottom, 24)
        }
    }

    func zoomButton(_ icon: String) -> some View {
        Image(systemName: icon)
            .font(.title2)
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(Circle())
    }
}
