// swift-tools-version: 5.9
//
// ⚠️ scripts/make-manifest.sh가 생성하는 파일 — 직접 수정하지 말 것.
// 바이너리는 GitHub Release(4.3.0) 자산을 가리킨다.
import PackageDescription

let package = Package(
    name: "Lynx",
    platforms: [.iOS(.v12)],
    products: [
        // 바이너리 간 전이 링크가 자동으로 걸리지 않으므로 제품 하나로 전부 묶는다
        .library(
            name: "Lynx",
            targets: [
                "Lynx",
                "LynxBase",
                "LynxService",
                "LynxServiceAPI",
                "PrimJS",
                "SDWebImage",
                "SDWebImageWebPCoder",
                "libwebp",
            ]
        )
    ],
    targets: [
        .binaryTarget(
            name: "Lynx",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/Lynx.xcframework.zip",
            checksum: "69dd8525d0002e4e5ec8c19144c892dbb63b96203e725bac97161d1dd2bca5d2"
        ),
        .binaryTarget(
            name: "LynxBase",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/LynxBase.xcframework.zip",
            checksum: "bd96c2c81d011114624b5e82330e72e3d9bf5a98bb237147962eef9b020bb55b"
        ),
        .binaryTarget(
            name: "LynxService",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/LynxService.xcframework.zip",
            checksum: "97fa1d3aedf484d5630f959f274c870eae2ab9ce114965590f12ce2689f91bad"
        ),
        .binaryTarget(
            name: "LynxServiceAPI",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/LynxServiceAPI.xcframework.zip",
            checksum: "97eb3d98107cecf95fd4ab5557f983d71673f77b2060af99d492f16a6c8de13c"
        ),
        .binaryTarget(
            name: "PrimJS",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/PrimJS.xcframework.zip",
            checksum: "78509a6f4e24b9545d4e8949db67b685d1e6f5fc2dcf23c332b2811da2439100"
        ),
        .binaryTarget(
            name: "SDWebImage",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/SDWebImage.xcframework.zip",
            checksum: "f1adf5c3aa4577de6d6447d7d277901f0c52933e554ec829c0d8b18939e69983"
        ),
        .binaryTarget(
            name: "SDWebImageWebPCoder",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/SDWebImageWebPCoder.xcframework.zip",
            checksum: "7262c277e971ad7755a849b5b5be9c4f5117942be83696033566de16fa061721"
        ),
        .binaryTarget(
            name: "libwebp",
            url: "https://github.com/xenonClient/Lynx-XCFramework/releases/download/4.3.0/libwebp.xcframework.zip",
            checksum: "2f097d85534ee55e738a10f60da745d09b2aa460c50c67b1e84531f81070e1c6"
        ),
    ]
)
