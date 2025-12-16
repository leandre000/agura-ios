//
//  CardView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct CardView<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(Theme.Spacing.md)
            .background(Theme.cardBackground)
            .cornerRadius(Theme.CornerRadius.large)
            .shadow(color: Theme.cardShadow, radius: 8, x: 0, y: 4)
    }
}

struct EventCardView: View {
    let event: Event
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 0) {
                // Event Image
                ZStack {
                    RoundedRectangle(cornerRadius: Theme.CornerRadius.large)
                        .fill(Theme.primaryGradient)
                        .frame(height: 200)
                    
                    if let imageUrl = event.imageUrl, !imageUrl.isEmpty {
                        AsyncImage(url: URL(string: imageUrl)) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Image(systemName: "photo")
                                .font(.system(size: 50))
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .frame(height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: Theme.CornerRadius.large))
                    } else {
                        Image(systemName: "calendar")
                            .font(.system(size: 50))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    
                    // Category Badge
                    VStack {
                        HStack {
                            Spacer()
                            Text(event.category.uppercased())
                                .font(Theme.Typography.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding(.horizontal, Theme.Spacing.sm)
                                .padding(.vertical, Theme.Spacing.xs)
                                .background(Theme.accentColor.opacity(0.9))
                                .cornerRadius(Theme.CornerRadius.small)
                        }
                        Spacer()
                    }
                    .padding(Theme.Spacing.md)
                }
                
                // Event Info
                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    Text(event.title)
                        .font(Theme.Typography.title3)
                        .fontWeight(.bold)
                        .foregroundColor(Theme.textPrimary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    
                    HStack(spacing: Theme.Spacing.sm) {
                        Image(systemName: "location.fill")
                            .font(.system(size: 12))
                            .foregroundColor(Theme.textSecondary)
                        Text(event.venue.name)
                            .font(Theme.Typography.subheadline)
                            .foregroundColor(Theme.textSecondary)
                            .lineLimit(1)
                    }
                    
                    HStack(spacing: Theme.Spacing.sm) {
                        Image(systemName: "calendar")
                            .font(.system(size: 12))
                            .foregroundColor(Theme.primaryColor)
                        Text(event.formattedStartDate)
                            .font(Theme.Typography.subheadline)
                            .foregroundColor(Theme.primaryColor)
                            .fontWeight(.semibold)
                    }
                }
                .padding(Theme.Spacing.md)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(Theme.cardBackground)
            .cornerRadius(Theme.CornerRadius.large)
            .shadow(color: Theme.cardShadow, radius: 12, x: 0, y: 6)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

