# NSColorCrayola
==============

A Swift package providing `NSColor` extensions for Crayola colors. Because everybody loves Crayola!

- 273 Crayola colors.

The Crayola color list is the property of Crayola Inc. Usage in a commercial application is at your own risk and I accept no liability. `NSColorCrayola` is written as a programming exercise and not intended for profit.

Requirements
------------

- macOS 12 or later
- Swift 6.4 or later

Usage
-----

Add the package to your `Package.swift`:

```swift
dependencies: [
	.package(url: "https://github.com/CaptainRedmuff/NSColor-Crayola.git", from: "1.0.0"),
],
```

and add `NSColorCrayola to your target's dependencies. Then:

```swift
import NSColorCrayola

// Create a color from a Crayola color.
let crayolaColor = NSColor(.bigDipORuby)

// Create a color from a hexadecimal color string.
let customColor = NSColor(hex: "#f4ed47")
```

The `NSColor.Crayola` enum is `CaseIterable`, and the raw value of each case is the color's hex code:

```swift
NSColor.Crayola.boogerBuster.rawValue // "#dde26a"
NSColor.Crayola.allCases.count  // 273
```

Color Data
----------

The color lists are stored as JSON in `Sources/Resources/Crayola.json`. The `NSColor` extensions in `Sources/Extensions/NSColor` are generated from these files; each entry has a `name` (lower camel case) and a six digit lowercase `hex` value.

License
-------

See [LICENSE](LICENSE).
