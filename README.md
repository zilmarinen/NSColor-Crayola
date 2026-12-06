# NSColor-Crayola

A Swift package for macOS 26 that adds named [Crayola](https://en.wikipedia.org/wiki/Crayola_colors) colors to AppKit's `NSColor`.

Each color is a case on a `String` enum — e.g. `NSColor.Crayola.absoluteZero` — whose raw value is the color's hex code, and can be turned into an `NSColor` with a single convenience initialiser. The color list is generated once from the bundled JSON resource and compiled into the package, so nothing is read from disk at runtime.

## Requirements

| Requirement | Version  |
| ----------- | -------- |
| macOS       | 26.0+    |
| Swift       | 6.2+     |

## Installation

### Swift Package Manager

Add the package to the `dependencies` of your `Package.swift`:

```swift
dependencies: [
	.package(url: "https://github.com/zilmarinen/NSColor-Crayola.git", from: "1.0")
]
```

and the product to your target:

```swift
.target(
	name: "MyApp",
	dependencies: [
		.product(name: "NSColorCrayola", package: "NSColor-Crayola")
	]
)
```

### Xcode

Choose **File → Add Package Dependencies…**, enter `https://github.com/zilmarinen/NSColor-Crayola.git`, and add the `NSColorCrayola` library to your target.

## Usage

```swift
import AppKit
import NSColorCrayola

//A Crayola color.
let absoluteZero = NSColor(crayola: .absoluteZero)

//Any color from a hex string, with or without the leading "#".
let custom = NSColor(hex: "#f4ed47")
let customAgain = NSColor("f4ed47")
```

Because the enums are `String` enums whose raw value is the hex code, you can also build a color straight from the raw value:

```swift
let rawValue = NSColor.Crayola.banana.rawValue //"#ffd12a"
let banana = NSColor(hex: rawValue)
```

## Available colors

- `NSColor.Crayola` — 273 Crayola colors.

The full list lives in `Sources/Resources/crayola.json`.

## License

MIT — see [LICENSE](LICENSE). The Crayola color list is the property of Crayola LLC; usage in a commercial application is at your own risk.
