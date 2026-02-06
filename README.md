# SwiftImGui

Swift wrapper for [Dear ImGui](https://github.com/ocornut/imgui) (v1.91.0, docking branch).

## Overview

SwiftImGui provides idiomatic Swift bindings to Dear ImGui via [CImGui](https://github.com/cimgui/cimgui). It maps ImVec types to Swift SIMD types and wraps the C API in a clean `ImGui` enum namespace.

### Modules

| Module | Description |
|--------|-------------|
| **ImGui** | Swift wrapper with enums, option sets, and convenience extensions |
| **CImGui** | C bindings layer (auto-generated from CImGui, hand-tweaked) |
| **ImGuiBackend** | OpenGL 2/3 rendering backend wrappers |

## Integration

### Swift Package Manager

Add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/CmST0us/SwiftImGui.git", branch: "main"),
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: ["ImGui"]),
]
```

For OpenGL rendering support, also add `"ImGuiBackend"` to dependencies.

## Usage

```swift
import ImGui

// Create context
let ctx = ImGui.createContext()
defer { ImGui.destroyContext(ctx: ctx) }

// Configure IO
var io = ImGui.io
io.DisplaySize = ImVec2(x: 1280, y: 720)

// Main loop
ImGui.newFrame()

ImGui.begin(name: "My Window")
ImGui.text("Hello from SwiftImGui!")

var value: Float = 0.5
ImGui.slider(label: "Slider", value: &value, min: 0.0, max: 1.0)

if ImGui.button(label: "Click Me") {
    // handle button press
}
ImGui.end()

ImGui.render()
```

### Convenience Extensions

SwiftImGui includes Swift-friendly overloads for common widgets:

```swift
// Combo box with string array
var selectedIndex = 0
ImGui.combo(label: "Options", currentIndex: &selectedIndex, items: ["A", "B", "C"])

// Type-safe combo with custom types
var selectedItem = MyEnum.optionA
ImGui.combo(label: "Enum", currentItem: &selectedItem, items: MyEnum.allCases)

// Text input
var text = "Hello"
ImGui.inputText(label: "Name", string: &text)

// SIMD vector drag controls
var position = SIMD3<Int>(0, 0, 0)
ImGui.drag(label: "Position", value: &position)
```

### SIMD Type Conversions

ImVec types convert seamlessly to/from Swift SIMD types:

```swift
let pos = SIMD2<Float>(imVec2Value)
let vec = ImVec2(simd2Value)

let color = SIMD4<Float>(imVec4Value)
let vec4 = ImVec4(simd4Value)
```

### OpenGL Backend

```swift
import ImGuiBackend

// OpenGL 3 initialization
imgui_backend_OpenGL3_Init("#version 330")
imgui_backend_OpenGL3_NewFrame()

// After ImGui.render():
let drawData = ImGui.getDrawData()
imgui_backend_OpenGL3_RenderDrawData(drawData)

// Cleanup
imgui_backend_OpenGL3_Shutdown()
```

## Building

```bash
# Build all targets
swift build

# Run tests
swift test

# Build with CMake (for non-SPM projects)
cmake -B build -S .
cmake --build build
```

## Project Structure

```
Sources/
  CImGui/          - C bindings (cimgui + Dear ImGui sources)
  ImGui/           - Swift wrapper layer
  ImGuiBackend/    - OpenGL 2/3 backend wrappers
  SwiftImGuiGenerator/ - Code generator prototype (currently unused)
```

## Notes

- The Swift wrappers are manually maintained. The generator in `SwiftImGuiGenerator/` is an early prototype and not currently used for code generation.
- The CImGui source is hand-tweaked: ImVec types are mapped to Swift SIMD types and variadic functions (not importable in Swift) are removed.
- Based on Dear ImGui v1.91.0 docking branch.

## License

This project follows the [Dear ImGui license](https://github.com/ocornut/imgui/blob/master/LICENSE.txt) (MIT).
