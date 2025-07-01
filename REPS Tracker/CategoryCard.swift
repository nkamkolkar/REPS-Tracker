//
//  CategoryCard.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI

struct CategoryCard: View {
    let category: REPSCategoryTag
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: category.iconName)
                .font(.headline)

            Text(category.name)
                .font(.subheadline)
                .fontWeight(isSelected ? .bold : .regular)
                .lineLimit(1)
        }
        .foregroundColor(isSelected ? .white : .primary)
        .padding(.vertical, 10)
        .padding(.horizontal, 14)
        .background(isSelected ? Color.accentColor : Color(.secondarySystemBackground))
        .cornerRadius(12)
        .shadow(color: isSelected ? .accentColor.opacity(0.4) : .clear, radius: 4, x: 0, y: 2)
    }
}
