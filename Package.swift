// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
//  Package.swift
//  SwiftUICarousel
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//

import PackageDescription

let package = Package(
    name: "SwiftUICarousel",
    
    // Platforms supported by this package
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .visionOS(.v1)
    ],
    
    // Products define the executables and libraries a package produces
    products: [
        .library(
            name: "SwiftUICarousel",
            targets: ["SwiftUICarousel"]
        ),
    ],
    
    // Dependencies declare other packages that this package depends on
    dependencies: [
        // Add any external dependencies here
    ],
    
    // Targets are the basic building blocks of a package
    targets: [
        .target(
            name: "SwiftUICarousel",
            dependencies: [],
            path: "Sources/SwiftUICarousel"
        ),
        .testTarget(
            name: "SwiftUICarouselTests",
            dependencies: ["SwiftUICarousel"],
            path: "Tests/SwiftUICarouselTests"
        ),
    ],
    
    // Specify Swift language versions supported
    swiftLanguageVersions: [.v5, .version("6")]
)
