// swift-tools-version: 5.9

// This manifest is written for Swift Playgrounds and Xcode's "App Playground" format.

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "Frenched",
    platforms: [
        .iOS("17.0")
    ],
    products: [
        .iOSApplication(
            name: "Frenched",
            targets: ["AppModule"],
            bundleIdentifier: "com.example.frenched",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .asset("AppIcon"),
            accentColor: .presetColor(.indigo),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "."
        )
    ]
)
