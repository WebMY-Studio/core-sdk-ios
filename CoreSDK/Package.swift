// swift-tools-version: 5.11

import PackageDescription

//For Appodeal integrations comment Firebase package and firebase products
let package = Package(
    name: "CoreSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "CoreSDK",
            targets: ["CoreSDK"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/apphud/ApphudSDK.git",
            .upToNextMajor(from: "4.0.0")
        ),
        .package(
            url: "https://github.com/amplitude/Amplitude-Swift.git",
            branch: "main"
        ),
        .package(
            url: "https://github.com/sindresorhus/Defaults.git",
            .upToNextMajor(from: "9.0.3")
        ),
//        .package(
//            url: "https://github.com/facebook/facebook-ios-sdk.git",
//            .upToNextMajor(from: "18.0.0")
//        ),
//        .package(
//            name: "Firebase",
//            url: "https://github.com/firebase/firebase-ios-sdk.git",
//            .upToNextMajor(from: "12.1.0")
//        ),
        .package(
            url: "https://github.com/kishikawakatsumi/KeychainAccess.git",
            branch: "master"
        ),
        .package(
            url: "https://github.com/Mijick/Popups.git",
            .exact("4.0.1")
        ),
        .package(
            url: "https://github.com/LiYanan2004/SwiftUI-Haptics.git",
            .upToNextMajor(from: "2.0.0")
        ),
    ],
    targets: [
        .target(
            name: "CoreSDK",
            dependencies: [
                // Apphud
                .product(name: "ApphudSDK", package: "apphudsdk"),

                // Amplitude
                .product(name: "AmplitudeSwift", package: "Amplitude-Swift"),

                // Defaults
                
                .product(name: "Defaults", package: "Defaults"),

                // Firebase
//                .product(name: "FirebaseAuth", package: "Firebase"),
//                .product(name: "FirebaseAnalytics", package: "Firebase"),
//                .product(name: "FirebaseCore", package: "Firebase"),
//                .product(name: "FirebaseRemoteConfig", package: "Firebase"),

                // Facebook SDK
//                .product(name: "FacebookCore", package: "facebook-ios-sdk"),
//                .product(name: "FacebookLogin", package: "facebook-ios-sdk"),

                // Keychain
                .product(name: "KeychainAccess", package: "KeychainAccess"),

                // Popups
                .product(name: "MijickPopups", package: "Popups"),
                // SwiftUI-Haptics
                .product(name: "Haptics", package: "SwiftUI-Haptics"),
            ]
        ),
    ]
)
