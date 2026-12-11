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
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsCore-100.21.1.xcframework.zip",
            checksum: "e8918cb0d2e779779fcda2bc6cfdbda2ba23f1ac8f4961951e696aa4341cfaaa"
        ),
        .binaryTarget(
            name: "AnalyticsEventsFace",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsFace-100.21.1.xcframework.zip",
            checksum: "433490c120b2bed3217ef8c840df62a52ce3504c7041f6d09fc99a1e14f86bba"
        ),
        .binaryTarget(
            name: "AnalyticsEventsDocument",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsDocument-100.21.1.xcframework.zip",
            checksum: "d1bc1f8eb61fef43b471f167c6a3cbb0e3df2f0e0d280a79b1e2201e192a9a28"
        ),
        .binaryTarget(
            name: "AnalyticsEventsNFC",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/AnalyticsEventsNFC-100.21.1.xcframework.zip",
            checksum: "f74ae56864b59f564ceea9c743b55b76afc8de2f3f3a78a3de575fa1ca4ef813"
        ),
        .binaryTarget(
            name: "CaptureContract",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/CaptureContract-100.21.1.xcframework.zip",
            checksum: "7521479ba89baa0202a196cb37df84a87c546f833bb7a09901496dfa6e64743c"
        ),
        .binaryTarget(
            name: "Core",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Core-100.21.1.xcframework.zip",
            checksum: "fb3f2e33c33b19c9a9626e428eaae6dc3162ab89b6aaa77d1d5a26ff50ddb0f3"
        ),
        .binaryTarget(
            name: "DeviceSecurity",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/DeviceSecurity-100.21.1.xcframework.zip",
            checksum: "d2d08d1aae074f16c21e9eedc7cf7c32903c4e50b7ba38132f35d706cb3547c0"
        ),
        .binaryTarget(
            name: "EntrustCaptureAPI",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/EntrustCaptureAPI-100.21.1.xcframework.zip",
            checksum: "6961429d5749b0fe49e2bf21e74c225049d68a5d241b2bcac006694794eb70eb"
        ),
        .binaryTarget(
            name: "EntrustIdv",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/EntrustIdv-100.21.1.xcframework.zip",
            checksum: "9a1ac843ab55b56826ef82f58a1aa0cb64b1810ff5431e16c4cdf3afe7451ffb"
        ),
        .binaryTarget(
            name: "EntrustIdvTrial",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/EntrustIdvTrial-100.21.1.xcframework.zip",
            checksum: "fe05eb1cdb9559c63a71eb99b64d754046cf01344cf55ea5fca3ae7d79f2d919"
        ),
        .binaryTarget(
            name: "TranslationKeys",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/TranslationKeys-100.21.1.xcframework.zip",
            checksum: "59b64c5728868c291cd02eaa34443ff9f02185308877a88f86268a69e9dadf35"
        ),
        .binaryTarget(
            name: "UITokens",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/UITokens-100.21.1.xcframework.zip",
            checksum: "1b9c64c23ab4c709d676ec31c64f73806c9b96a579d74f286c5f5411d2dcb25f"
        ),
        .binaryTarget(
            name: "Welcome",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Welcome-100.21.1.xcframework.zip",
            checksum: "7170ee15e56a98bc4343eb0659c47a3d3b30592a853f8876b5f5206a5e30cd3b"
        ),
        .binaryTarget(
            name: "FacePhoto",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/FacePhoto-100.21.1.xcframework.zip",
            checksum: "943ece467cf99db3b00d0e704d2b9830e016690b25e847568321588be7f3c5ce"
        ),
        .binaryTarget(
            name: "FaceMotion",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/FaceMotion-100.21.1.xcframework.zip",
            checksum: "20eca0ce507d5c180eb46677d43afbe61199d00c4d85cf0089bd4feb4039e293"
        ),
        .binaryTarget(
            name: "Document",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Document-100.21.1.xcframework.zip",
            checksum: "b738c226eb8cc15493ffa624a28924f78b3ec763d334fb03c8896c29821b44c2"
        ),
        .binaryTarget(
            name: "NFC",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/NFC-100.21.1.xcframework.zip",
            checksum: "9af226e12314f6d386145ab4620b7c6cb13d588df55c305ca545af52bcbed24b"
        ),
        .binaryTarget(
            name: "NFCEmbeddedOpenSSL",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/NFC-EmbeddedOpenSSL-100.21.1.xcframework.zip",
            checksum: "9f61e277ebee049a71acdf37faff4fdcfca13d949009fffdf7cfb9220eea45c1"
        ),
        .binaryTarget(
            name: "BiometricToken",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/BiometricToken-100.21.1.xcframework.zip",
            checksum: "a3c7271cd1a9eb18ddd36adc07fc2ef267cbaa25825eaf9eafc4a7e64cb56c1d"
        ),
        .binaryTarget(
            name: "Consent",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Consent-100.21.1.xcframework.zip",
            checksum: "8ecf7607c95e92aafb73fb63a567a61aa6f8dcb8f421716c1887bea3199854ca"
        ),
        .binaryTarget(
            name: "Retry",
            url: "https://onfido-sdks.s3.eu-west-1.amazonaws.com/ios/flex/Retry-100.21.1.xcframework.zip",
            checksum: "d03a4617cbb402728a8a0fd6b3c162cdbe74b633e3e56e780310fdf21ce76c2e"
        ),
        .target(
            name: "NFCDependencies",
            dependencies: [
                .product(name: "OpenSSL", package: "OpenSSL"),
            ]
        )
    ]
)
