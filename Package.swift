// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VMLocalization",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(name: "VMLocalization", targets: ["VMLocalization"]),
    ],
    dependencies: [
        // Masonry 的 SPM 库由用户后续提供；届时把 path 指向该仓库即可。
        .package(path: "../Masonry"),
    ],
    targets: [
        .target(
            name: "VMLocalization",
            dependencies: [
                .product(name: "Masonry", package: "Masonry"),
            ],
            path: "VMLocalization/Classes",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("."),
                .headerSearchPath("UIKit"),
                .headerSearchPath("Masonry"),
            ]
        ),
    ]
)
