//
//  BasicExample.swift
//  SwiftUICarousel Examples
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//

import SwiftUI
import SwiftUICarousel

// MARK: - Basic Carousel Example

struct BasicCarouselExample: View {
    // Simple data model
    let colors: [Color] = [.blue, .green, .orange, .purple, .pink]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Basic Carousel")
                .font(.title)
                .fontWeight(.bold)
            
            // Simple carousel with colors
            SwiftUICarousel(colors, id: \.self) { color in
                RoundedRectangle(cornerRadius: 16)
                    .fill(color)
                    .overlay(
                        Text("Swipe Me!")
                            .font(.headline)
                            .foregroundColor(.white)
                    )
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
struct BasicCarouselExample_Previews: PreviewProvider {
    static var previews: some View {
        BasicCarouselExample()
    }
}
#endif

