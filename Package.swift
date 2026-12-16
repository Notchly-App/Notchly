// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyFirstApp",
    platforms: [.macOS(.v26)],
    targets: [
        .executableTarget(name: "MyFirstApp")
    ]
)
