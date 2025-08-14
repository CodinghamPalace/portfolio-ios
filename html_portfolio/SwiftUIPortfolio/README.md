SwiftUI Portfolio

Simple SwiftUI app that mirrors the sections of your HTML portfolio using VStack, HStack, and ZStack. Open the Xcode project file and run on iOS 16+.

Features
- Animated gradient background (ZStack)
- Profile section with avatar, name, title, buttons (VStack, HStack)
- About, Skills, Projects, Contact sections with responsive-ish layout

How to run
1) On macOS, open Xcode 14+.
2) In Finder, copy this folder to your Mac if created on Windows.
3) Open SwiftUIPortfolio.xcodeproj (or SwiftUIPortfolio.xcworkspace if you add packages later).
4) Select an iPhone Simulator (e.g., iPhone 15) and press Run.

Project structure
- SwiftUIPortfolio.xcodeproj: Xcode project
- Sources/: Swift files
- Assets/: images (place your PNGs here, add to Assets in Xcode)

Notes
- Replace placeholder images with your own. In Xcode, add them to the Asset Catalog named according to Image("...").
- You can map your existing PNGs from resources/ folder by dragging them into the Asset Catalog.
