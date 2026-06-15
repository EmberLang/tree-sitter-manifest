// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterPeeperManifest",
    products: [
        .library(name: "TreeSitterPeeperManifest", targets: ["TreeSitterPeeperManifest"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterPeeperManifest",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterPeeperManifestTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterPeeperManifest",
            ],
            path: "bindings/swift/TreeSitterPeeperManifestTests"
        )
    ],
    cLanguageStandard: .c11
)
