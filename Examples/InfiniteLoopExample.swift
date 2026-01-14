//
//  InfiniteLoopExample.swift
//  SwiftUICarousel Examples
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//

import SwiftUI
import SwiftUICarousel

// MARK: - Infinite Loop Carousel Example

struct InfiniteLoopExample: View {
    let items = ["Item 1", "Item 2", "Item 3", "Item 4"]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Infinite Loop Carousel")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Swipe endlessly - it loops!")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Infinite loop carousel
            SwiftUICarousel(
                items,
                id: \.self,
                isWrap: true,                  // Enable infinite loop
                autoScroll: .active(3),
                showIndicators: true,
                indicatorActiveColor: .orange
            ) { item in
                ZStack {
                    LinearGradient(
                        colors: [.orange, .red],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    
                    Text(item)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .cornerRadius(16)
            }
            .frame(height: 200)
            .padding()
        }
    }
}

// MARK: - Preview
// This preview works when SwiftUICarousel package is available

#if DEBUG
@available(iOS 15.0, *)
struct InfiniteLoopExample_Previews: PreviewProvider {
    static var previews: some View {
        InfiniteLoopExample()
    }
}
#endif

