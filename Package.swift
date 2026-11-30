// swift-tools-version: 6.0
// Modified by Prizair. Original copyright and Apache-2.0 license apply.
import PackageDescription

let package = Package(
    name: "Cicada",
    platforms: [.macOS("14.4")],
    targets: [
        .executableTarget(name: "Cicada", dependencies: ["PrizairBrand"], path: "Sources/Cicada"),
        .executableTarget(name: "CicadaIcon", dependencies: ["PrizairBrand"], path: "Sources/CicadaIcon"),
        .target(name: "PrizairBrand"),
        .testTarget(name: "CicadaTests", dependencies: ["Cicada"], path: "Tests/CicadaTests"),
    ],
    swiftLanguageModes: [.v5]
)
