// swift-tools-version:5.7
import PackageDescription

// PulpoAR iOS SDK, distributed as pre-built binaries (xcframeworks).
// One library product per module, each backed by one binaryTarget. Partners add this package once and
// pick only the product(s) they need; SwiftPM downloads only the binaries of the products they link.
// `url` and `checksum` are rewritten by .github/workflows/release.yml (scripts/update_manifest.py),
// so keep each binaryTarget as `name`, `url`, `checksum` on separate lines. Partners never edit this file.
//
// Adding a module: add a binaryTarget here (url/checksum of its first zip) and a library product listing every
// binaryTarget it needs at runtime (a binaryTarget can't declare dependencies of its own), then document it in
// README.md and, if it needs a new kind of release input, in release.yml.
let package = Package(
    name: "PulpoAR",
    platforms: [.iOS("15.6")],
    products: [
        .library(name: "PulpoModule", targets: ["PulpoModule"]),
        .library(name: "PulpoTryOnKit", targets: ["PulpoTryOnKit", "PulpoModule"]),
        .library(name: "PulpoTryOnUI", targets: ["PulpoTryOnUI", "PulpoTryOnKit", "PulpoModule"]),
        .library(name: "PulpoSkinAIKit", targets: ["PulpoSkinAIKit", "PulpoSkinAI"]),
        .library(name: "PulpoSkinAIUI", targets: ["PulpoSkinAIUI", "PulpoSkinAIKit", "PulpoSkinAI"])
    ],
    targets: [
        .binaryTarget(
            name: "PulpoModule",
            url: "https://assets.pulpoar.com/vision/pulpo-module/builds/NativePulpoModule_v0.0.32/ios/PulpoModule.xcframework.zip",
            checksum: "9ba379bf2ac95bd31df51ab1f883250b8156e615b5f9cdd5b146341e4219431d"
        ),
        .binaryTarget(
            name: "PulpoTryOnKit",
            url: "https://assets.pulpoar.com/vision/pulpo-sdk/ios/tryon/0.4.0/PulpoTryOnKit.xcframework.zip",
            checksum: "7a900a360bc75436a65538ef8f5119bb1c193d0c47dd7465d385ea8254e47f4b"
        ),
        .binaryTarget(
            name: "PulpoTryOnUI",
            url: "https://assets.pulpoar.com/vision/pulpo-sdk/ios/tryon/0.4.0/PulpoTryOnUI.xcframework.zip",
            checksum: "60cd47708cc36d7c29fb2eb09fa5daeec931f887271d5e3609376480d00898e7"
        ),
        .binaryTarget(
            name: "PulpoSkinAI",
            url: "https://assets.pulpoar.com/vision/pulpo-skinai/builds/NativePulpoSkinAI_v0.2.0/ios/PulpoSkinAI.xcframework.zip",
            checksum: "403df75d4ba18793f43e48f35baed0d1fa7d9bffa8fc7f988ca6888a02ac5bf9"
        ),
        .binaryTarget(
            name: "PulpoSkinAIKit",
            url: "https://assets.pulpoar.com/vision/pulpo-sdk/ios/skinai/0.5.1/PulpoSkinAIKit.xcframework.zip",
            checksum: "b47e315d5ae3132ccc5f53e66c03f84b6b32a4eec1f50df427f4f076ed78e1fc"
        ),
        .binaryTarget(
            name: "PulpoSkinAIUI",
            url: "https://assets.pulpoar.com/vision/pulpo-sdk/ios/skinai/0.5.1/PulpoSkinAIUI.xcframework.zip",
            checksum: "3068032a3e2c96e28ae9a26d6a04c916f6b54cda0276bc983625ea58bcb6b187"
        )
    ]
)
