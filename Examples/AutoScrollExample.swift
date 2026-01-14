//
//  AutoScrollExample.swift
//  SwiftUICarousel Examples
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//

import SwiftUI
import SwiftUICarousel

// MARK: - Auto-Scroll Carousel Example

struct AutoScrollExample: View {
    // Sample images (replace with your own)
    let imageNames = ["photo.fill", "star.fill", "heart.fill", "bolt.fill", "leaf.fill"]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Auto-Scroll Carousel")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Scrolls automatically every 3 seconds")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Auto-scrolling carousel with indicators
            SwiftUICarousel(
                imageNames,
                id: \.self,
                autoScroll: .active(3),        // Auto-scroll every 3 seconds
                showIndicators: true           // Show page dots
            ) { imageName in
                ZStack {
                    Color.blue.opacity(0.2)
                    
                    Image(systemName: imageName)
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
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
struct AutoScrollExample_Previews: PreviewProvider {
    static var previews: some View {
        AutoScrollExample()
    }
}
#endif

