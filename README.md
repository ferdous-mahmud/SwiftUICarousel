# SwiftUI Carousel - Modern Carousel View for SwiftUI

**The Ultimate SwiftUI Carousel Component** - A powerful, flexible, and highly customizable carousel view for SwiftUI. Build beautiful image carousels, card sliders, banner rotators, and page scrollers with auto-scroll, infinite loop, and smooth animations for iOS, macOS, tvOS, and visionOS.

[![Swift](https://img.shields.io/badge/Swift-5.9+-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/platform-iOS%2015%20%7C%20macOS%2012%20%7C%20tvOS%2015%20%7C%20visionOS%201-lightgrey.svg)](https://developer.apple.com)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![SPM](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)](https://swift.org/package-manager)

## 🎯 Perfect For

- **Image Carousel** - Photo galleries, product showcases, hero banners
- **Card Slider** - Feature cards, content highlights, onboarding screens
- **Page Scroller** - Multi-page views, tutorials, walkthroughs
- **Banner Rotator** - Promotional banners, announcements, ads
- **Testimonial Slider** - Customer reviews, quotes, feedback
- **Portfolio Gallery** - Work samples, case studies, projects

## ⭐ Why Choose SwiftUICarousel?

Looking for a **SwiftUI carousel view**, **image slider**, or **page indicator component**? SwiftUICarousel is the most comprehensive carousel solution for SwiftUI applications:

- 🚀 **Easy Integration** - Drop-in carousel component, works out of the box
- 🎨 **Fully Customizable** - Complete control over appearance and behavior
- ⚡ **High Performance** - Smooth scrolling and animations, optimized for all devices
- 📦 **Swift Package Manager** - Simple SPM installation
- 🎯 **Type-Safe** - Generic support with Swift's type system
- 🔧 **No Dependencies** - Pure SwiftUI implementation
- 📱 **Multi-Platform** - One codebase for iOS, macOS, tvOS, and visionOS

## ✨ Features

### Core Carousel Features
✨ **Horizontal Carousel** - Smooth horizontal scrolling carousel view  
🖼️ **Image Carousel** - Perfect for photo galleries and image sliders  
📄 **Page View** - Paginated content with smooth transitions  
🎨 **Customizable Design** - Full control over spacing, scaling, colors, and animations  
⏱️ **Auto-Scroll** - Automatic carousel rotation with configurable intervals  
🎯 **Page Indicators** - Customizable dot indicators for page tracking  
🔄 **Infinite Loop** - Seamless wrap-around scrolling (infinite carousel)  
👆 **Touch Gestures** - Native swipe and drag support  
🎭 **Generic Support** - Works with any data type (`Identifiable` or custom ID)  
📱 **Responsive** - Adapts to different screen sizes automatically  

### Platform Support
- ✅ iOS 15.0+ (iPhone, iPad)
- ✅ macOS 12.0+ (Mac)
- ✅ tvOS 15.0+ (Apple TV)
- ✅ visionOS 1.0+ (Apple Vision Pro)

## 📦 Installation

### Swift Package Manager (SPM)

SwiftUICarousel is available through Swift Package Manager. Add it to your project in Xcode or Package.swift:

#### Method 1: Xcode (Recommended)

1. Open your project in Xcode
2. Go to **File → Add Package Dependencies** (or **Add Packages** in older Xcode)
3. Enter the repository URL:
   ```
   https://github.com/YourGitHubUsername/SwiftUICarousel.git
   ```
4. Select the version you want to use
5. Click **Add Package**

#### Method 2: Package.swift

Add SwiftUICarousel as a dependency in your `Package.swift`:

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

Then import in your SwiftUI views:

```swift
import SwiftUI
import SwiftUICarousel
```

## Requirements

- iOS 15.0+ / macOS 12.0+ / tvOS 15.0+ / visionOS 1.0+
- Swift 5.9+
- Xcode 15.0+

## 🚀 Quick Start - SwiftUI Carousel in 5 Minutes

> 💡 **See the [Examples](Examples/) folder for complete, copy-paste ready examples!**

### Basic Carousel Example

Create a simple SwiftUI carousel with just a few lines of code:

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

### Auto-Scroll Image Carousel with Page Indicators

Create an automatic scrolling carousel with page dots:

```swift
@State private var currentIndex = 0

SwiftUICarousel(
    items,
    index: $currentIndex,              // Bind to track current page
    spacing: 10,                        // Space between items
    headspace: 20,                      // Side margins
    sidesScaling: 0.8,                  // Scale factor for side items
    isWrap: true,                       // Enable infinite loop
    autoScroll: .active(3),             // Auto-scroll every 3 seconds
    canMove: true,                      // Allow user interaction
    showIndicators: true,               // Show page dots
    indicatorActiveColor: .blue,        // Active dot color
    indicatorInactiveColor: .gray.opacity(0.3),
    indicatorSpacing: 8,                // Space between dots
    indicatorSize: 10                   // Dot size
) { item in
    // Your custom view
    CustomCardView(item: item)
}
.frame(height: 250)
```

### Infinite Loop Carousel

Create a seamless infinite scrolling carousel:

```swift
SwiftUICarousel(
    items,
    isWrap: true,                       // Enable infinite loop
    autoScroll: .active(3),             // Auto-scroll every 3 seconds
    showIndicators: true
) { item in
    YourCustomView(item: item)
}
```

### Custom ID Keypath

For data types that aren't `Identifiable`:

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

### SwiftUICarousel

#### Parameters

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
    case active(TimeInterval)        // Auto-scroll with interval
}
```

## 📖 Real-World Examples

> 💡 **Want ready-to-run code?** Check out the [Examples folder](Examples/) with 4+ complete examples you can copy and use!

### Photo Gallery / Image Slider

Build a beautiful image carousel for photo galleries:

```swift
let images = ["photo1", "photo2", "photo3"]

SwiftUICarousel(
    images,
    id: \.self,
    isWrap: true,
    autoScroll: .active(4),
    showIndicators: true
) { imageName in
    Image(imageName)
        .resizable()
        .scaledToFill()
        .clipped()
}
.frame(height: 300)
```

### Product Showcase Carousel

Perfect for e-commerce apps:

```swift
struct Product: Identifiable {
    let id: String
    let name: String
    let price: Double
    let imageName: String
}

SwiftUICarousel(
    products,
    spacing: 15,
    isWrap: true,
    showIndicators: true,
    indicatorActiveColor: .blue
) { product in
    VStack(alignment: .leading, spacing: 12) {
        Image(product.imageName)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(height: 200)
            .clipped()
            .cornerRadius(12)
        
        Text(product.name)
            .font(.headline)
        
        Text("$\(product.price, specifier: "%.2f")")
            .font(.subheadline)
            .foregroundColor(.green)
    }
    .padding()
}
```

### Onboarding Screen Carousel

Create beautiful onboarding experiences:

```swift
struct OnboardingPage: Identifiable {
    let id: Int
    let title: String
    let description: String
    let icon: String
}

@State private var currentPage = 0
let pages = [/* your onboarding pages */]

SwiftUICarousel(
    pages,
    index: $currentPage,
    showIndicators: true,
    indicatorActiveColor: .blue
) { page in
    VStack(spacing: 20) {
        Image(systemName: page.icon)
            .font(.system(size: 80))
            .foregroundColor(.blue)
        
        Text(page.title)
            .font(.title)
            .fontWeight(.bold)
        
        Text(page.description)
            .multilineTextAlignment(.center)
            .foregroundColor(.secondary)
    }
    .padding(40)
}
```

### Banner Rotator / Ad Carousel

Rotating promotional banners:

```swift
struct Banner: Identifiable {
    let id: UUID
    let imageName: String
    let url: URL?
}

SwiftUICarousel(
    banners,
    autoScroll: .active(5),
    isWrap: true,
    showIndicators: true
) { banner in
    Image(banner.imageName)
        .resizable()
        .scaledToFill()
        .frame(height: 150)
        .clipped()
        .cornerRadius(12)
        .onTapGesture {
            // Handle banner tap
        }
}
.frame(height: 150)
```

### Testimonial / Review Carousel

```swift
struct Testimonial: Identifiable {
    let id: UUID
    let text: String
    let author: String
}

SwiftUICarousel(
    testimonials,
    autoScroll: .active(5),
    showIndicators: true,
    indicatorActiveColor: .purple
) { testimonial in
    VStack(spacing: 16) {
        Text(testimonial.text)
            .multilineTextAlignment(.center)
            .font(.body)
        
        Text(testimonial.author)
            .font(.caption)
            .foregroundColor(.secondary)
    }
    .padding()
}
```

## ❓ FAQ - SwiftUI Carousel Questions

### How do I create a carousel in SwiftUI?

Simply import SwiftUICarousel and use the `SwiftUICarousel` view with your data:

```swift
SwiftUICarousel(items) { item in
    YourCustomView(item: item)
}
```

### How to make an image slider in SwiftUI?

Use SwiftUICarousel with your image array:

```swift
SwiftUICarousel(images, id: \.self) { imageName in
    Image(imageName)
        .resizable()
        .scaledToFill()
}
```

### How to create an infinite carousel in SwiftUI?

Set `isWrap: true` for infinite loop scrolling:

```swift
SwiftUICarousel(items, isWrap: true) { item in
    // Your view
}
```

### How to add auto-scroll to SwiftUI carousel?

Use the `autoScroll` parameter:

```swift
SwiftUICarousel(items, autoScroll: .active(3)) { item in
    // Automatically scrolls every 3 seconds
}
```

### How to customize page indicators in SwiftUI?

SwiftUICarousel provides full indicator customization:

```swift
SwiftUICarousel(
    items,
    showIndicators: true,
    indicatorActiveColor: .blue,
    indicatorInactiveColor: .gray.opacity(0.3),
    indicatorSize: 10
) { item in
    // Your view
}
```

### Is SwiftUICarousel compatible with iOS, macOS, and tvOS?

Yes! SwiftUICarousel supports iOS 15+, macOS 12+, tvOS 15+, and visionOS 1+.

### Does it work with Swift Package Manager?

Absolutely! SwiftUICarousel is distributed via SPM for easy installation.

## 🔑 Keywords

SwiftUI Carousel, SwiftUI Image Slider, SwiftUI Page View, Carousel SwiftUI, SwiftUI Banner, SwiftUI Gallery, Auto-Scroll Carousel, Infinite Carousel SwiftUI, SwiftUI Horizontal Scroll, SwiftUI Card Slider, SwiftUI Pager, iOS Carousel, macOS Carousel, Page Indicator SwiftUI, SwiftUI Onboarding, SwiftUI Product Carousel, Swift Carousel Component, SwiftUI Photo Gallery

## 🌟 Use Cases

- **E-commerce Apps**: Product carousels, featured items, deal banners
- **Media Apps**: Photo galleries, video thumbnails, content discovery
- **Marketing**: Promotional banners, ad rotators, campaign showcases
- **Onboarding**: Tutorial screens, feature highlights, app walkthroughs
- **Portfolio Apps**: Work samples, case studies, project showcases
- **News Apps**: Article carousels, story sliders, featured content
- **Social Media**: Story viewers, feed carousels, media galleries
- **Fitness Apps**: Workout carousels, exercise demos, routine sliders
- **Food Apps**: Recipe carousels, menu sliders, dish galleries
- **Travel Apps**: Destination carousels, hotel photos, activity showcases

## 🆚 Comparison with Other Solutions

| Feature | SwiftUICarousel | TabView | Custom ScrollView |
|---------|----------------|---------|-------------------|
| Auto-Scroll | ✅ Built-in | ❌ Manual | ❌ Complex |
| Infinite Loop | ✅ Yes | ❌ No | ⚠️ Difficult |
| Custom Indicators | ✅ Full Control | ⚠️ Limited | ✅ DIY |
| Side Scaling | ✅ Yes | ❌ No | ⚠️ Complex |
| Multi-Platform | ✅ All | ✅ All | ✅ All |
| Easy Setup | ✅ 2 lines | ✅ Simple | ❌ Complex |
| Type-Safe | ✅ Generic | ⚠️ Limited | ✅ DIY |

## 🎨 Customization Options

SwiftUICarousel offers extensive customization:

- **Spacing**: Control distance between items
- **Scaling**: Adjust side item scale effects
- **Colors**: Customize all color aspects
- **Animations**: Smooth built-in transitions
- **Indicators**: Full page dot customization
- **Timing**: Control auto-scroll intervals
- **Gestures**: Enable/disable user interaction
- **Layout**: Adjust margins and padding

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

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

**Ferdous Mahmud Akash**

SwiftUICarousel™ is created and maintained by Ferdous Mahmud Akash.

- Email: [Your Email]
- GitHub: [@YourGitHubUsername](https://github.com/YourGitHubUsername)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/your-profile)

Created with ❤️ for the SwiftUI community

## Trademark Notice

SwiftUICarousel™ is a trademark of Ferdous Mahmud Akash. All rights reserved.

## Acknowledgments

Built with SwiftUI and inspired by modern carousel implementations.

Special thanks to the following projects for inspiration:
- [ACarousel](https://github.com/JWAutumn/ACarousel) - A carousel view for SwiftUI that inspired some of the design patterns used in this library

