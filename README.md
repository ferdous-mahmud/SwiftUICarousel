# SwiftUICarousel

A flexible and customizable carousel component for SwiftUI that works across iOS, macOS, tvOS, and visionOS.

[![Swift](https://img.shields.io/badge/Swift-5.9+-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/platform-iOS%2015%20%7C%20macOS%2012%20%7C%20tvOS%2015%20%7C%20visionOS%201-lightgrey.svg)](https://developer.apple.com)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![SPM](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)](https://swift.org/package-manager)

## Demo

![SwiftUICarousel Demo](Demo/SwiftUICarouselDemo.gif)

## Features

- Horizontal scrolling carousel with smooth animations
- Auto-scroll with configurable intervals
- Infinite loop scrolling (wrap-around)
- Customizable page indicators
- Side item scaling effects
- Support for any data type (Identifiable or custom ID)
- Configurable spacing and layout
- Native swipe gestures
- Multi-platform support

## Installation

### Swift Package Manager

Add SwiftUICarousel to your project using Xcode:

1. Open your project in Xcode
2. Go to File → Add Package Dependencies
3. Enter the repository URL:
   ```
   https://github.com/YourGitHubUsername/SwiftUICarousel.git
   ```
4. Select the version and click Add Package

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/YourGitHubUsername/SwiftUICarousel.git", from: "1.0.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: ["SwiftUICarousel"]
    )
]
```

## Requirements

- iOS 15.0+ / macOS 12.0+ / tvOS 15.0+ / visionOS 1.0+
- Swift 5.9+
- Xcode 15.0+

## Usage

### Basic Example

Here's a simple carousel with just a few lines:

```swift
import SwiftUI
import SwiftUICarousel

struct ContentView: View {
    let items = [
        CarouselItem(id: 0, title: "First", color: .blue),
        CarouselItem(id: 1, title: "Second", color: .green),
        CarouselItem(id: 2, title: "Third", color: .orange)
    ]
    
    var body: some View {
        SwiftUICarousel(items) { item in
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(item.color)
                
                Text(item.title)
                    .font(.title)
                    .foregroundColor(.white)
            }
        }
        .frame(height: 200)
    }
}

struct CarouselItem: Identifiable {
    let id: Int
    let title: String
    let color: Color
}
```

### Real-World Example

Here's a more complete example showing an image carousel with auto-scroll and indicators:

```swift
import SwiftUI
import SwiftUICarousel

struct CarouselDemoView: View {
    
    private struct Item: Identifiable {
        let id = UUID()
        let imageURL: String
    }
    
    private let items: [Item] = (1...5).map { i in
        Item(imageURL: "https://cataas.com/cat?width=800&height=600&\(i)")
    }
    
    @State private var currentIndex: Int = 0
    
    var body: some View {
        VStack {
            SwiftUICarousel(
                items,
                index: $currentIndex,
                spacing: 4,
                headspace: 0,
                sidesScaling: 0.85,
                isWrap: true,
                autoScroll: .active(5),
                canMove: true,
                showIndicators: true,
                indicatorActiveColor: Color.init(hex: "#8C8CA1"),
                indicatorInactiveColor: Color.init(hex: "#D8D8D8"),
                indicatorSpacing: 8,
                indicatorSize: 8
            ) { item in
                ImageLoader(urlString: item.imageURL)
                    .cornerRadius(12)
            }
            .frame(height: 173)
            .contentShape(Rectangle())
            .clipped()
            .padding(.horizontal, 5)
            
        }
    }
}

#Preview {
    CarouselDemoView()
}
```

### Auto-Scroll with Indicators

```swift
@State private var currentIndex = 0

SwiftUICarousel(
    items,
    index: $currentIndex,
    spacing: 10,
    headspace: 20,
    sidesScaling: 0.8,
    isWrap: true,
    autoScroll: .active(3),
    showIndicators: true,
    indicatorActiveColor: .blue,
    indicatorInactiveColor: .gray.opacity(0.3)
) { item in
    CustomCardView(item: item)
}
.frame(height: 250)
```

### Infinite Loop

```swift
SwiftUICarousel(
    items,
    isWrap: true,
    autoScroll: .active(3),
    showIndicators: true
) { item in
    YourCustomView(item: item)
}
```

### Custom ID KeyPath

For types that don't conform to Identifiable:

```swift
struct Product {
    let sku: String
    let name: String
}

let products = [
    Product(sku: "A001", name: "Product 1"),
    Product(sku: "A002", name: "Product 2")
]

SwiftUICarousel(products, id: \.sku) { product in
    ProductCard(product: product)
}
```

## API Reference

### SwiftUICarousel Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `data` | `RandomAccessCollection` | Required | The data source for the carousel |
| `id` | `KeyPath` | `\.id` | Key path to the element's identifier |
| `index` | `Binding<Int>` | `.constant(0)` | Binding to track/control current page |
| `spacing` | `CGFloat` | `10` | Distance between adjacent items |
| `headspace` | `CGFloat` | `10` | Width of exposed side views |
| `sidesScaling` | `CGFloat` | `0.8` | Scale factor for side items (0...1) |
| `isWrap` | `Bool` | `false` | Enable infinite loop scrolling |
| `autoScroll` | `SwiftUICarouselAutoScroll` | `.inactive` | Auto-scroll configuration |
| `canMove` | `Bool` | `true` | Allow user interaction |
| `showIndicators` | `Bool` | `false` | Show page indicator dots |
| `indicatorActiveColor` | `Color` | `.primary` | Color for active dot |
| `indicatorInactiveColor` | `Color` | `.gray.opacity(0.5)` | Color for inactive dots |
| `indicatorSpacing` | `CGFloat` | `8` | Spacing between dots |
| `indicatorSize` | `CGFloat` | `8` | Size of each dot |
| `content` | `ViewBuilder` | Required | View builder for each item |

### SwiftUICarouselAutoScroll

```swift
public enum SwiftUICarouselAutoScroll: Equatable {
    case inactive                    // No auto-scrolling
    case active(TimeInterval)        // Auto-scroll with interval in seconds
}
```

## Examples

Check out the [Examples](Examples/) folder for complete, ready-to-use examples including:

- BasicExample.swift - Simple color carousel
- AutoScrollExample.swift - Auto-scrolling with indicators
- InfiniteLoopExample.swift - Infinite wrap-around
- CustomDataExample.swift - Using custom data models

## Common Use Cases

- Image galleries and photo sliders
- Product showcases in e-commerce apps
- Onboarding screens and tutorials
- Promotional banners and ads
- Content highlights and featured cards
- Portfolio and work samples
- Story viewers and media galleries

## Contributing

Contributions are welcome! Feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

SwiftUICarousel is available under the MIT License. See the [LICENSE](LICENSE) file for more info.

```
MIT License

Copyright (c) 2026 Ferdous Mahmud Akash

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

## Author

Ferdous Mahmud Akash

- Email: ferdous.webdev@gmail.com
- LinkedIn: [linkedin.com/in/ferdous19](https://www.linkedin.com/in/ferdous19)

## Acknowledgments

Special thanks to [ACarousel](https://github.com/JWAutumn/ACarousel) for inspiration on some of the design patterns used in this library.

## Trademark Notice

SwiftUICarousel is a trademark of Ferdous Mahmud Akash. All rights reserved.
