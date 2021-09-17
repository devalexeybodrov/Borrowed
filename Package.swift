// swift-tools-version:5.4
import PackageDescription

let package = Package(
    name: "Borrowed",
    platforms: [.macOS(.v10_15)],
    products: [.executable(name: "borrowed", targets: ["Borrowed"])],
    targets: [
        .target(name: "Shelf"),
        .executableTarget(name: "Borrowed", dependencies: ["Shelf"]),
        .testTarget(name: "ShelfTests", dependencies: ["Shelf"])
    ]
)
