// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXInMobiAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXInMobiAdapter",
            targets: ["CloudXInMobiAdapterPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.9.1"
        ),
        .package(
            url: "https://github.com/InMobi/InMobiSDK-Swift-Package.git",
            exact: "11.6.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXInMobiAdapter",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-inmobi/releases/download/binary/11060000.0.0/CloudXInMobiAdapter.xcframework.zip",
            checksum: "e96f05c6720f295e79a7c78992321b0a913583767bd334dd83e20063544ca1a8"
        ),
        .target(
            name: "CloudXInMobiAdapterPackage",
            dependencies: [
                "CloudXInMobiAdapter",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "InMobiSDK", package: "inmobisdk-swift-package"),
            ]
        ),
        .testTarget(
            name: "CloudXInMobiAdapterSwiftTests",
            dependencies: ["CloudXInMobiAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXInMobiAdapterObjCTests",
            dependencies: ["CloudXInMobiAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
