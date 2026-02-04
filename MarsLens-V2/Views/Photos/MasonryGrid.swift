//
//  MasonryGrid.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic



import SwiftUI

struct MasonryGrid<Content: View, T: Identifiable>: View {
    let items: [T]
    let numberOfColumns: Int
    let spacing: CGFloat
    let content: (T) -> Content

    private func assignItemsToColumns() -> [[T]] {
        var columns = Array(repeating: [T](), count: numberOfColumns)
        var heights = Array(repeating: CGFloat.zero, count: numberOfColumns)

        for item in items {
           
            let shortest = heights.enumerated().min(by: { $0.element < $1.element })!.offset
            columns[shortest].append(item)
            heights[shortest] += 1
        }
        return columns
    }

    var body: some View {
        let columns = assignItemsToColumns()

        HStack(alignment: .top, spacing: spacing) {
            ForEach(0..<numberOfColumns, id: \.self) { idx in
                VStack(spacing: spacing) {
                    ForEach(columns[idx]) { item in
                        content(item)
                    }
                }
            }
        }
    }
}
