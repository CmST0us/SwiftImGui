// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "SwiftImGui",
    products: [
        .library(
            name: "ImGui",
            targets: ["ImGui"]),
        .library(
            name: "CImGui",
            targets: ["CImGui"]),
        .library(
            name: "ImGuiBackend",
            targets: ["ImGuiBackend"]),
        .executable(
            name: "SwiftImGuiGenerator",
            targets: ["SwiftImGuiGenerator"]),
    ],
    targets: [
        .target(
            name: "ImGui",
            dependencies: ["CImGui"]),
        .target(
            name: "CImGui",
            cSettings: [
                .headerSearchPath("imgui"),
            ]),
        .target(
            name: "SwiftImGuiGenerator"),
        .target(
            name: "ImGuiBackend",
            cSettings: [
                .headerSearchPath("../CImGui/imgui"),
            ]),

        // Tests
        .testTarget(
            name: "ImGuiTests",
            dependencies: ["ImGui"]),
    ],
    cxxLanguageStandard: .cxx11
)
