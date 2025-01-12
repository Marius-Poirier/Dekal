// swift-tools-version:5.8
import PackageDescription

let package: Package = Package(
    name: "projetpiscine",
    platforms: [
        .macOS(.v12),
        .iOS(.v15)
    ],
    products: [
        .executable(
            name: "projetpiscine",
            targets: ["projetpiscine"]),
    ],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "projetpiscine",
            dependencies: ["library"]),
        .target( 
            name: "library",
            dependencies: []),
        .testTarget(
            name: "projetpiscineTests",
            dependencies: ["projetpiscine"]),
    ]
)
