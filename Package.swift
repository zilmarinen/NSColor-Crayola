// swift-tools-version: 6.4

import PackageDescription

let package = Package(name: "NSColor-Crayola",
                      platforms: [.macOS(.v12)],
                      products: [.library(name: "NSColorCrayola",
                                          targets: ["NSColorCrayola"])],
                      targets: [.target(name: "NSColorCrayola",
                                        path: "Sources")])
