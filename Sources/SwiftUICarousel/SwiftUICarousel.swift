//
//  SwiftUICarousel.swift
//  SwiftUICarousel
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//
//  Licensed under the MIT License (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      https://opensource.org/licenses/MIT
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//

import SwiftUI
import Combine

// MARK: - Auto Scroll Configuration

/// Defines the auto-scroll behavior of the carousel
public enum SwiftUICarouselAutoScroll: Equatable {
    /// No automatic scrolling
    case inactive
    /// Automatic scrolling with specified interval in seconds
    case active(TimeInterval)
}

// MARK: - Main Carousel View

@available(iOS 15.0, macOS 12.0, tvOS 15.0, *)
public struct SwiftUICarousel<Data, ID, Content>: View where Data: RandomAccessCollection, ID: Hashable, Content: View {
    
    @StateObject var viewModel: SwiftUICarouselViewModel<Data, ID>
    let content: (Data.Element) -> Content
    let showIndicators: Bool
    let indicatorActiveColor: Color
    let indicatorInactiveColor: Color
    let indicatorSpacing: CGFloat
    let indicatorSize: CGFloat
    
    public var body: some View {
        VStack(spacing: 8) {
            TabView(selection: $viewModel.currentIndex) {
                ForEach(Array(viewModel.data.enumerated()), id: \.offset) { index, item in
                    content(item)
                        .scaleEffect(viewModel.currentIndex == index ? 1 : viewModel.sidesScaling, anchor: .center)
                        .animation(.smooth)
                        .padding(.horizontal, viewModel.spacing)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .padding(.horizontal, viewModel.headspace) // Apply headspace as side margins
            .allowsHitTesting(viewModel.canMove)
            .onChange(of: viewModel.currentIndex) { newValue in
                // Sync index changes from manual swipes
                viewModel.handleManualIndexChange(to: newValue)
            }
            
            if showIndicators && viewModel.data.count > 1 {
                HStack(spacing: indicatorSpacing) {
                    ForEach(0..<viewModel.data.count, id: \.self) { index in
                        Circle()
                            .fill(index == viewModel.currentIndex ? indicatorActiveColor : indicatorInactiveColor)
                            .frame(width: indicatorSize, height: indicatorSize)
                            .animation(.easeInOut, value: viewModel.currentIndex)
                    }
                }
            }
        }
    }
}

// MARK: - Initializers with Custom ID

@available(iOS 15.0, macOS 12.0, tvOS 15.0, *)
extension SwiftUICarousel {
    
    /// Creates an instance that uniquely identifies and creates views across
    /// updates based on the identity of the underlying data.
    ///
    /// - Parameters:
    ///   - data: The data that the ``SwiftUICarousel`` instance uses to create views
    ///     dynamically.
    ///   - id: The key path to the provided data's identifier.
    ///   - index: The index of currently active.
    ///   - spacing: The horizontal padding around each carousel item, default is 10.
    ///   - headspace: The horizontal margin on the sides of the carousel to expose adjacent items, default is 10.
    ///   - sidesScaling: The scale factor for non-active items (0...1), default is 0.8.
    ///   - isWrap: Define views to scroll through in a loop, default is false.
    ///   - autoScroll: A enum that define view to scroll automatically. See
    ///     ``SwiftUICarouselAutoScroll``. default is `inactive`.
    ///   - canMove: Whether user can manually scroll the carousel, default is true.
    ///   - showIndicators: Whether to show page indicator dots, default is false.
    ///   - indicatorActiveColor: The color for the active indicator dot, default is primary color.
    ///   - indicatorInactiveColor: The color for inactive indicator dots, default is gray with opacity.
    ///   - indicatorSpacing: The spacing between indicator dots, default is 8.
    ///   - indicatorSize: The size of each indicator dot, default is 8.
    ///   - content: The view builder that creates views dynamically.
    public init(
        _ data: Data,
        id: KeyPath<Data.Element, ID>,
        index: Binding<Int> = .constant(0),
        spacing: CGFloat = 10,
        headspace: CGFloat = 10,
        sidesScaling: CGFloat = 0.8,
        isWrap: Bool = false,
        autoScroll: SwiftUICarouselAutoScroll = .inactive,
        canMove: Bool = true,
        showIndicators: Bool = false,
        indicatorActiveColor: Color = .primary,
        indicatorInactiveColor: Color = Color.gray.opacity(0.5),
        indicatorSpacing: CGFloat = 8,
        indicatorSize: CGFloat = 8,
        @ViewBuilder content: @escaping (Data.Element) -> Content
    ) {
        _viewModel = StateObject(wrappedValue: SwiftUICarouselViewModel(
            data,
            id: id,
            index: index,
            spacing: spacing,
            headspace: headspace,
            sidesScaling: sidesScaling,
            isWrap: isWrap,
            autoScroll: autoScroll,
            canMove: canMove
        ))
        self.content = content
        self.showIndicators = showIndicators
        self.indicatorActiveColor = indicatorActiveColor
        self.indicatorInactiveColor = indicatorInactiveColor
        self.indicatorSpacing = indicatorSpacing
        self.indicatorSize = indicatorSize
    }
}

// MARK: - Initializers for Identifiable Elements

@available(iOS 15.0, macOS 12.0, tvOS 15.0, *)
extension SwiftUICarousel where ID == Data.Element.ID, Data.Element: Identifiable {
    
    /// Creates an instance that uniquely identifies and creates views across
    /// updates based on the identity of the underlying data.
    ///
    /// - Parameters:
    ///   - data: The identified data that the ``SwiftUICarousel`` instance uses to
    ///     create views dynamically.
    ///   - index: The index of currently active.
    ///   - spacing: The horizontal padding around each carousel item, default is 10.
    ///   - headspace: The horizontal margin on the sides of the carousel to expose adjacent items, default is 10.
    ///   - sidesScaling: The scale factor for non-active items (0...1), default is 0.8.
    ///   - isWrap: Define views to scroll through in a loop, default is false.
    ///   - autoScroll: A enum that define view to scroll automatically. See
    ///     ``SwiftUICarouselAutoScroll``. default is `inactive`.
    ///   - canMove: Whether user can manually scroll the carousel, default is true.
    ///   - showIndicators: Whether to show page indicator dots, default is false.
    ///   - indicatorActiveColor: The color for the active indicator dot, default is primary color.
    ///   - indicatorInactiveColor: The color for inactive indicator dots, default is gray with opacity.
    ///   - indicatorSpacing: The spacing between indicator dots, default is 8.
    ///   - indicatorSize: The size of each indicator dot, default is 8.
    ///   - content: The view builder that creates views dynamically.
    public init(
        _ data: Data,
        index: Binding<Int> = .constant(0),
        spacing: CGFloat = 10,
        headspace: CGFloat = 10,
        sidesScaling: CGFloat = 0.8,
        isWrap: Bool = false,
        autoScroll: SwiftUICarouselAutoScroll = .inactive,
        canMove: Bool = true,
        showIndicators: Bool = false,
        indicatorActiveColor: Color = .primary,
        indicatorInactiveColor: Color = Color.gray.opacity(0.5),
        indicatorSpacing: CGFloat = 8,
        indicatorSize: CGFloat = 8,
        @ViewBuilder content: @escaping (Data.Element) -> Content
    ) {
        _viewModel = StateObject(wrappedValue: SwiftUICarouselViewModel(
            data,
            index: index,
            spacing: spacing,
            headspace: headspace,
            sidesScaling: sidesScaling,
            isWrap: isWrap,
            autoScroll: autoScroll,
            canMove: canMove
        ))
        self.content = content
        self.showIndicators = showIndicators
        self.indicatorActiveColor = indicatorActiveColor
        self.indicatorInactiveColor = indicatorInactiveColor
        self.indicatorSpacing = indicatorSpacing
        self.indicatorSize = indicatorSize
    }
}

// MARK: - Preview Support

public struct CarouselItem: Identifiable {
    public let id: Int
    public let title: String
    public let color: Color
    
    public init(id: Int, title: String, color: Color = .blue) {
        self.id = id
        self.title = title
        self.color = color
    }
}

struct Card: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let color: Color
}


struct SwiftUICarousel_Previews: PreviewProvider {
    
    
    @State static var spacing: CGFloat = 10
    @State static var headspace: CGFloat = 10
    @State static var sidesScaling: CGFloat = 0.8
    @State static var isWrap: Bool = false
    @State static var autoScroll: Bool = false
    @State static var duration: Double = 3
    @State static var showIndicators: Bool = true
    
    
    static var previews: some View {
        
        let colors: [Color] = [.blue, .purple, .pink, .orange, .green, .red, .cyan]
        let icons = ["star.fill", "heart.fill", "bolt.fill", "leaf.fill", "flame.fill"]
        
        VStack(spacing: 20) {
            // Title
            Text("SwiftUICarousel Preview")
                .font(.title)
                .fontWeight(.bold)
                .padding(.top)
            
            // Carousel Preview
            SwiftUICarousel(
                colors,
                id: \.self,
                spacing: spacing,
                headspace: headspace,
                sidesScaling: sidesScaling,
                isWrap: isWrap,
                autoScroll: autoScroll ? .active(duration) : .inactive,
                showIndicators: showIndicators
            ) { color in
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(
                            LinearGradient(
                                colors: [color, color.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(radius: 10)
                    
                    VStack(spacing: 12) {
                        Image(systemName: icons.randomElement() ?? "star.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.white)
                        
                        Text("Swipe Me!")
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                }
            }
            .frame(height: 280)
            .padding(.horizontal)
            
            // Controls
            ScrollView {
                VStack(spacing: 20) {
                    // Spacing Control
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("spacing:")
                                .font(.subheadline)
                                .frame(width: 100, alignment: .trailing)
                            
                            Text("\(Int(spacing))")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(width: 30, alignment: .leading)
                            
                            Slider(value: $spacing, in: 0...30, step: 1)
                            
                            Text("30")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    // Headspace Control
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("headspace:")
                                .font(.subheadline)
                                .frame(width: 100, alignment: .trailing)
                            
                            Text("\(Int(headspace))")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(width: 30, alignment: .leading)
                            
                            Slider(value: $headspace, in: 0...30, step: 1)
                            
                            Text("30")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    // Sides Scaling Control
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("sidesScaling:")
                                .font(.subheadline)
                                .frame(width: 100, alignment: .trailing)
                            
                            Text(String(format: "%.2f", sidesScaling))
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(width: 30, alignment: .leading)
                            
                            Slider(value: $sidesScaling, in: 0...1, step: 0.01)
                            
                            Text("1")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Divider()
                    
                    // Toggle Controls
                    VStack(spacing: 16) {
                        Toggle("wrap:", isOn: $isWrap)
                            .font(.subheadline)
                        
                        Toggle("autoScroll:", isOn: $autoScroll)
                            .font(.subheadline)
                        
                        Toggle("showIndicators:", isOn: $showIndicators)
                            .font(.subheadline)
                        
                        // Duration slider (only shown when autoScroll is on)
                        if autoScroll {
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("duration:")
                                        .font(.subheadline)
                                        .frame(width: 100, alignment: .trailing)
                                    
                                    Text("\(Int(duration))s")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                        .frame(width: 40, alignment: .leading)
                                    
                                    Slider(value: $duration, in: 1...10, step: 1)
                                    
                                    Text("10")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    
                    Divider()
                    
                    // Reset Button
                    Button(action: {
                        withAnimation {
                            spacing = 10
                            headspace = 10
                            sidesScaling = 0.8
                            isWrap = false
                            autoScroll = false
                            duration = 3
                            showIndicators = true
                        }
                    }) {
                        Text("Reset to Defaults")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 20)
            }
        }
    }
}

