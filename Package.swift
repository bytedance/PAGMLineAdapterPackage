// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMLineAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMLineAdapter", targets: ["PAGMLineAdapterStandard"]),
        .library(name: "PAGMLineAdapterCustom", targets: ["PAGMLineAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ly-ads-network/swift-package-manager-fivead.git", .exact("3.1.2")),
    ],
    targets: [
        .binaryTarget(name: "PAGMLineAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMLineAdapter/3.1.2.0/revisions/42fe4afd9d5c5fd65e815fc78d758b3575cac05ca01264bc6f9b80a840b4264e/normalized/e11f4a49ba30fa1a50683c119519870ab3d3ceac2858d661c42fddd72aaeb4fb/PAGMLineAdapter.xcframework.zip", checksum: "42fe4afd9d5c5fd65e815fc78d758b3575cac05ca01264bc6f9b80a840b4264e"),
        .target(
            name: "PAGMLineAdapterStandard",
            dependencies: [
                .target(name: "PAGMLineAdapter"),
                .product(name: "FiveAd", package: "swift-package-manager-fivead"),
            ]),
    ]
)
