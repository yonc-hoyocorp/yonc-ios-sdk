// swift-tools-version: 5.9
// The Yonc iOS package: what the Swift package registry serves partners as `yonc.sdk`. One product (`Yonc`), two binary
// XCFrameworks (the Kotlin core and the Swift shell), and the LiteRT-LM engine pinned to a
// verified revision — the wrapper target exists to carry the dependencies a binaryTarget
// cannot declare.
//
// LOCAL-DEV STATE: the binaries resolve from `Binaries/` (populate with
// scripts/refresh-binaries.sh from the working repo next door). At release the CI job zips the
// frameworks, uploads them, rewrites these two targets to `url:`+`checksum:`
// (scripts/write-release-manifest.sh) and publishes this package to the Swift package registry
// on the artifact server as `yonc.sdk <version>` (scripts/publish-registry.sh). The committed
// manifest never changes.
import PackageDescription

let package = Package(
    name: "Yonc",
    // Links from iOS 15, runs from iOS 26: the `Yonc` type is `@available(iOS 26.0, *)`.
    platforms: [.iOS("15.0")],
    products: [
        .library(name: "Yonc", targets: ["Yonc"])
    ],
    dependencies: [
        // Pinned exactly: the SDK is validated against this LiteRT-LM version. Do not
        // float — bumping requires re-validating the engine (benchmark/token semantics,
        // simulator runtime) and rebuilding the shipped binaries against the new wrapper.
        .package(
            url: "https://github.com/google-ai-edge/LiteRT-LM",
            exact: "0.19.1"
        )
    ],
    targets: [
        .binaryTarget(name: "YoncCore", url: "https://ymm.jfrog.io/artifactory/ios-yonc-generic/0.7.0/YoncCore.xcframework.zip", checksum: "c3a9e11518e3186602ec64e9bb74de087fa0ba6a5e705c35456e69aa2158bc47"),
        .binaryTarget(name: "YoncSdk", url: "https://ymm.jfrog.io/artifactory/ios-yonc-generic/0.7.0/YoncSdk.xcframework.zip", checksum: "fc5066c81298aecd2fd262d8c15e1f41370d6afc8bd32723955acf8a16d9feea"),
        .target(
            name: "Yonc",
            dependencies: [
                "YoncCore",
                "YoncSdk",
                .product(name: "LiteRTLM", package: "LiteRT-LM"),
            ],
            path: "Sources/Yonc"
        ),
    ]
)
