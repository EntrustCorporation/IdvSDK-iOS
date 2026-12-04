// swift-tools-version: 5.10
import PackageDescription
let package = Package(
    name: "EntrustIdv",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "EntrustIdv",
            targets: [
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "CaptureContract",
                "EntrustCaptureAPI",
                "TranslationKeys",
                "UITokens"
            ]
        ),
        .library(
            name: "Welcome",
            targets: [
                "Welcome",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "CaptureContract",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "FacePhoto",
            targets: [
                "FacePhoto",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "AnalyticsEventsFace",
                "CaptureContract",
                "DeviceSecurity",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "FaceMotion",
            targets: [
                "FaceMotion",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "AnalyticsEventsFace",
                "CaptureContract",
                "DeviceSecurity",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "Document",
            targets: [
                "Document",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "AnalyticsEventsDocument",
                "CaptureContract",
                "DeviceSecurity",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "NFC",
            targets: [
                "NFC",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "AnalyticsEventsNFC",
                "CaptureContract",
                "DeviceSecurity",
                "EntrustCaptureAPI",
                "TranslationKeys",
                "NFCDependencies"
            ]
        ),
        .library(
            name: "NFCEmbeddedOpenSSL",
            targets: [
                "NFCEmbeddedOpenSSL",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "AnalyticsEventsNFC",
                "CaptureContract",
                "DeviceSecurity",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "BiometricToken",
            targets: [
                "BiometricToken",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "CaptureContract",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "Consent",
            targets: [
                "Consent",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "CaptureContract",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "EntrustIdvTrial",
            targets: [
                "EntrustIdvTrial",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "CaptureContract",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
        .library(
            name: "Retry",
            targets: [
                "Retry",
                "EntrustIdv",
                "Core",
                "AnalyticsEventsCore",
                "CaptureContract",
                "EntrustCaptureAPI",
                "TranslationKeys"
            ]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/krzyzanowskim/OpenSSL", .upToNextMajor(from: "3.6.2000")),
    ],
    targets: [
        .binaryTarget(
            name: "AnalyticsEventsCore",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsCore-100.21.0.xcframework.zip",
            checksum: "07313061a343a0bbb5a4d5eb860c844e02079f3cfef4548cabff10b60df39371"
        ),
        .binaryTarget(
            name: "AnalyticsEventsFace",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsFace-100.21.0.xcframework.zip",
            checksum: "9b32c00237e4a5cf0fcbd0a5cd0a7866a0df452f37673fb60825723b86bf02d3"
        ),
        .binaryTarget(
            name: "AnalyticsEventsDocument",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsDocument-100.21.0.xcframework.zip",
            checksum: "da489db1d6ebac04ab2004011f5994946f8d813c5ca0419a3310846164900b07"
        ),
        .binaryTarget(
            name: "AnalyticsEventsNFC",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsNFC-100.21.0.xcframework.zip",
            checksum: "f250b6d2ed69c946e3b6e85475c097a92f112f06a205e89e3aebad414cc0adae"
        ),
        .binaryTarget(
            name: "CaptureContract",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/CaptureContract-100.21.0.xcframework.zip",
            checksum: "1dc7ae706e224c15c1169398651c2b743249e02d9dc9426db3f48b341c1672aa"
        ),
        .binaryTarget(
            name: "Core",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Core-100.21.0.xcframework.zip",
            checksum: "c7c6470fb9210377651eb2f0e08f7b2921fbd688c57a461a88fda086559b42c6"
        ),
        .binaryTarget(
            name: "DeviceSecurity",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/DeviceSecurity-100.21.0.xcframework.zip",
            checksum: "b4e15027b3e6ba41d299b065fb8589b2119affd63ff4e39a178d7450405cf08d"
        ),
        .binaryTarget(
            name: "EntrustCaptureAPI",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/EntrustCaptureAPI-100.21.0.xcframework.zip",
            checksum: "260617eace62a1c4bec31050fb6a4bdecc3c166876cab90c2ab4a073de7b5a37"
        ),
        .binaryTarget(
            name: "EntrustIdv",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/EntrustIdv-100.21.0.xcframework.zip",
            checksum: "e2acaf82e6d304944c0c6f773d625ff3d777d6fd9f7a2935691937bd8691ed9b"
        ),
        .binaryTarget(
            name: "EntrustIdvTrial",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/EntrustIdvTrial-100.21.0.xcframework.zip",
            checksum: "a48a7c5bf39ac7ae1bf7f3f363731f9e3bb438647fabc1e66191c930dbd97e7b"
        ),
        .binaryTarget(
            name: "TranslationKeys",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/TranslationKeys-100.21.0.xcframework.zip",
            checksum: "0c2938aac599d59be48de9848bfaaaef4d2ba10de047d768dbb173fd212425c5"
        ),
        .binaryTarget(
            name: "UITokens",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/UITokens-100.21.0.xcframework.zip",
            checksum: "3819a00e39907160ab35348bdbbc116d95a90ffb9d08452dc5422a84cd046592"
        ),
        .binaryTarget(
            name: "Welcome",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Welcome-100.21.0.xcframework.zip",
            checksum: "f4ab83fcb65edc931746ddc7d1093e20df1c49b2bd6251f17382830d12b71e8e"
        ),
        .binaryTarget(
            name: "FacePhoto",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/FacePhoto-100.21.0.xcframework.zip",
            checksum: "0f0dba430e107ea35ace3d67521b4fbb20ba5d5b680afbcb416544aebdeb7a5e"
        ),
        .binaryTarget(
            name: "FaceMotion",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/FaceMotion-100.21.0.xcframework.zip",
            checksum: "a3981a2d1e5460f63376dd7ad5d8f3b4968e7f08346dc5c4027ceb8fa6b0eaa1"
        ),
        .binaryTarget(
            name: "Document",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Document-100.21.0.xcframework.zip",
            checksum: "0ff38f6fa758230d49ba94fce1de381ce5a56d08a9d680fd90742a26d4251e00"
        ),
        .binaryTarget(
            name: "NFC",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/NFC-100.21.0.xcframework.zip",
            checksum: "33105a226d0fee2a4db9d8b2ff01fd5ba9ff3b75daa01d31c73ebea3f977003b"
        ),
        .binaryTarget(
            name: "NFCEmbeddedOpenSSL",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/NFC-EmbeddedOpenSSL-100.21.0.xcframework.zip",
            checksum: "f81e7a96395194da8315a505102f9fa35aa6567ad783f5774cfab5e397f16131"
        ),
        .binaryTarget(
            name: "BiometricToken",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/BiometricToken-100.21.0.xcframework.zip",
            checksum: "91c1ec121352251fe9319fb851d4676b17ae2ac6cf6536b1f2baa5642de17e6e"
        ),
        .binaryTarget(
            name: "Consent",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Consent-100.21.0.xcframework.zip",
            checksum: "1c3c36d3973e24a334d5a15884e7377ecb4838001f825eb577d212eceaf3d38a"
        ),
        .binaryTarget(
            name: "Retry",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Retry-100.21.0.xcframework.zip",
            checksum: "23620ac6b802ada48a3791e4d9649daebfe4c9808430eee30f3d0495ef666e28"
        ),
        .target(
            name: "NFCDependencies",
            dependencies: [
                .product(name: "OpenSSL", package: "OpenSSL"),
            ]
        )
    ]
)
