//
//  CustomDataExample.swift
//  SwiftUICarousel Examples
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//

import SwiftUI
import SwiftUICarousel

// MARK: - Custom Data Model

struct Card: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let color: Color
}

// MARK: - Custom Data Carousel Example

struct CustomDataExample: View {
    // Sample data
    let cards = [
        Card(id: 1, title: "Welcome", subtitle: "SwiftUICarousel", color: .blue),
        Card(id: 2, title: "Easy Setup", subtitle: "Just a few lines", color: .green),
        Card(id: 3, title: "Customizable", subtitle: "Make it yours", color: .orange),
        Card(id: 4, title: "Multi-Platform", subtitle: "iOS, macOS & more", color: .purple)
    ]
    
    @State private var currentIndex = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Custom Data Carousel")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Page \(currentIndex + 1) of \(cards.count)")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Carousel with custom data
            SwiftUICarousel(
                cards,
                index: $currentIndex,          // Track current page
                spacing: 15,
                autoScroll: .active(4),
                showIndicators: true,
                indicatorActiveColor: cards[currentIndex].color
            ) { card in
                VStack(spacing: 16) {
                    Text(card.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(card.subtitle)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(card.color.opacity(0.2))
                .cornerRadius(16)
            }
            .frame(height: 250)
            .padding()
        }
    }
}

// MARK: - Preview
// This preview works when SwiftUICarousel package is available

#if DEBUG
@available(iOS 15.0, *)
struct CustomDataExample_Previews: PreviewProvider {
    static var previews: some View {
        CustomDataExample()
    }
}
#endif

