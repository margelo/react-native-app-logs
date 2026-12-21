// swift-tools-version: 6.0

import PackageDescription

// SwiftPM cannot mix Swift and Objective-C in one target, so they are built as two targets.
// AppLogsStoreBridge.m imports the Swift target by this name, the module name CocoaPods also uses.
let package = Package(
    name: "react-native-app-logs",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "react-native-app-logs", targets: ["react-native-app-logs-objc"]),
    ],
    // Paths are relative to the symlink React Native creates in the app's ios/build/generated/autolinking/libs.
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .target(
            name: "react_native_app_logs",
            path: "ios",
            sources: ["OSLogStoreHelper.swift"]
        ),
        .target(
            name: "react-native-app-logs-objc",
            dependencies: [
                "react_native_app_logs",
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: "ios",
            exclude: ["OSLogStoreHelper.swift"],
            publicHeadersPath: ".",
            // A CocoaPods build of this library gets the same defines.
            // Without RCT_NEW_ARCH_ENABLED the library compiles its old architecture code paths.
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ]
        ),
    ],
    swiftLanguageModes: [.v5],
    cxxLanguageStandard: .cxx20
)
