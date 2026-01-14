# SwiftUICarousel Examples

Simple examples showing how to use SwiftUICarousel in your SwiftUI apps.

## 📁 Files

### 1. BasicExample.swift
The simplest possible carousel - just colors and swipe gestures.

**What it shows:**
- Basic carousel setup
- Using simple data (colors)
- Minimal configuration

**Code:**
```swift
SwiftUICarousel(colors, id: \.self) { color in
    RoundedRectangle(cornerRadius: 16)
        .fill(color)
}
```

---

### 2. AutoScrollExample.swift
Carousel that automatically scrolls every few seconds.

**What it shows:**
- Auto-scroll feature
- Page indicators (dots)
- SF Symbols as content

**Code:**
```swift
SwiftUICarousel(
    items,
    id: \.self,
    autoScroll: .active(3),
    showIndicators: true
) { item in
    // Your view
}
```

---

### 3. InfiniteLoopExample.swift
Carousel that loops infinitely - never reaches the end.

**What it shows:**
- Infinite loop (wrap-around)
- Auto-scroll + infinite loop
- Custom indicator colors

**Code:**
```swift
SwiftUICarousel(
    items,
    id: \.self,
    isWrap: true,
    autoScroll: .active(3)
) { item in
    // Your view
}
```

---

### 4. CustomDataExample.swift
Using your own data models with the carousel.

**What it shows:**
- Custom `Identifiable` data structures
- Tracking current page with `@State`
- Dynamic indicator colors
- Custom spacing

**Code:**
```swift
struct Card: Identifiable {
    let id: Int
    let title: String
}

SwiftUICarousel(
    cards,
    index: $currentIndex,
    spacing: 15
) { card in
    // Your view
}
```

---

## 🚀 How to Use These Examples

### Method 1: Copy-Paste (Easiest)

1. Copy any example file
2. Paste into your SwiftUI project
3. Import SwiftUICarousel:
   ```swift
   import SwiftUICarousel
   ```
4. Run!

### Method 2: Learn & Customize

1. Read through each example
2. Understand the parameters
3. Modify for your needs
4. Build something amazing!

---

## 📖 Parameter Quick Reference

| Parameter | What It Does | Example |
|-----------|--------------|---------|
| `autoScroll: .active(3)` | Auto-scroll every 3 seconds | `.active(5)` for 5 sec |
| `isWrap: true` | Enable infinite loop | `true` or `false` |
| `showIndicators: true` | Show page dots | `true` or `false` |
| `index: $currentIndex` | Track current page | Bind to `@State var` |
| `spacing: 15` | Space between items | Any `CGFloat` value |
| `indicatorActiveColor: .blue` | Active dot color | Any `Color` |

---

## 💡 Tips

1. **Start Simple**: Begin with `BasicExample.swift`
2. **One Feature at a Time**: Add features gradually
3. **Customize Colors**: Make it match your app's theme
4. **Test on Device**: Try swiping on a real device
5. **Read Comments**: Each file has helpful comments

---

## 🎯 Next Steps

After trying these examples:

1. Check the main README for all features
2. Read the API documentation
3. Build your own carousel!
4. Share what you create

---

## ❓ Questions?

- See the main README.md
- Check the API Reference
- Open a GitHub issue

---

**Copyright © 2026 Ferdous Mahmud Akash**

SwiftUICarousel™ is a trademark of Ferdous Mahmud Akash.

