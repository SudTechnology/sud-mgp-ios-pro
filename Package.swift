// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "SudGIPPro",
    platforms: [.iOS("11.0")],
    products: [
        .library(name: "SudGIP-pro", targets: ["SudGIP"]),
        .library(name: "SudGIPWrapper-pro", targets: ["SudGIPWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/CoderMJLee/MJExtension.git", .upToNextMinor(from: "3.4.1"))
    ],
    targets: [
        .binaryTarget(
            name: "SudGIP",
            url: "https://resource.sud.tech/developer/sdk/ios/SudGIP-iOS-1.6.10.1457-pro.zip",
            checksum: "dcd93c932193c4c354f9684e6b2463135b3385e06efc3e2c0664cfe7eb781079"
        ),
        .target(
            name: "SudGIPWrapper",
            dependencies: [
                "SudGIP",
                .product(name: "MJExtension", package: "MJExtension")
            ],
            path: "Vendor/SudMGPWrapper/SudGIPWrapper",
            exclude: ["LICENSE"],
            publicHeadersPath: ".",
            cSettings: [
                .headerSearchPath("Model"),
                .headerSearchPath("State")
            ]
        )
    ]
)
