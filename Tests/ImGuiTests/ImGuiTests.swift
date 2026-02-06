import XCTest
@testable import ImGui
import CImGui

final class ImGuiEnumTests: XCTestCase {

    // MARK: - OptionSet / Flags Tests

    func testWindowFlagsRawValues() {
        XCTAssertEqual(ImGui.WindowFlags.noTitleBar.rawValue, 1)
        XCTAssertEqual(ImGui.WindowFlags.noResize.rawValue, 2)
        XCTAssertEqual(ImGui.WindowFlags.noMove.rawValue, 4)
        XCTAssertEqual(ImGui.WindowFlags.noScrollbar.rawValue, 8)
    }

    func testWindowFlagsCombination() {
        let flags: ImGui.WindowFlags = [.noTitleBar, .noResize]
        XCTAssertTrue(flags.contains(.noTitleBar))
        XCTAssertTrue(flags.contains(.noResize))
        XCTAssertFalse(flags.contains(.noMove))
        XCTAssertEqual(flags.rawValue, 3)
    }

    func testBackendFlagsOptionSet() {
        let flags: ImGui.BackendFlags = [.hasGamepad, .hasMouseCursors]
        XCTAssertTrue(flags.contains(.hasGamepad))
        XCTAssertTrue(flags.contains(.hasMouseCursors))
        XCTAssertEqual(flags.rawValue, 3)
    }

    func testButtonFlagsMask() {
        let mask = ImGui.ButtonFlags.mouseButtonMask
        XCTAssertTrue(mask.contains(.mouseButtonLeft))
        XCTAssertTrue(mask.contains(.mouseButtonRight))
        XCTAssertTrue(mask.contains(.mouseButtonMiddle))
    }

    func testEmptyOptionSet() {
        let flags = ImGui.WindowFlags()
        XCTAssertEqual(flags.rawValue, 0)
        XCTAssertTrue(flags.isEmpty)
    }

    // MARK: - Enum Tests

    func testAxisEnum() {
        XCTAssertEqual(ImGui.Axis.none.rawValue, -1)
        XCTAssertEqual(ImGui.Axis.x.rawValue, 0)
        XCTAssertEqual(ImGui.Axis.y.rawValue, 1)
        XCTAssertEqual(ImGui.Axis.allCases.count, 3)
    }

    func testDirectionEnum() {
        XCTAssertEqual(ImGui.Direction.none.rawValue, -1)
        XCTAssertEqual(ImGui.Direction.left.rawValue, 0)
        XCTAssertEqual(ImGui.Direction.right.rawValue, 1)
        XCTAssertEqual(ImGui.Direction.up.rawValue, 2)
        XCTAssertEqual(ImGui.Direction.down.rawValue, 3)
    }

    func testMouseButtonEnum() {
        XCTAssertEqual(ImGui.MouseButton.left.rawValue, 0)
        XCTAssertEqual(ImGui.MouseButton.right.rawValue, 1)
        XCTAssertEqual(ImGui.MouseButton.middle.rawValue, 2)
    }

    func testDataTypeEnum() {
        XCTAssertEqual(ImGui.DataType.s8.rawValue, 0)
        XCTAssertEqual(ImGui.DataType.u8.rawValue, 1)
        XCTAssertEqual(ImGui.DataType.s16.rawValue, 2)
        XCTAssertEqual(ImGui.DataType.u16.rawValue, 3)
    }

    // MARK: - SIMD Conversion Tests

    func testImVec2ToSIMD() {
        let vec = ImVec2(x: 3.0, y: 4.0)
        let simd = SIMD2<Float>(vec)
        XCTAssertEqual(simd.x, 3.0)
        XCTAssertEqual(simd.y, 4.0)
    }

    func testSIMDToImVec2() {
        let simd = SIMD2<Float>(5.0, 6.0)
        let vec = ImVec2(simd)
        XCTAssertEqual(vec.x, 5.0)
        XCTAssertEqual(vec.y, 6.0)
    }

    func testImVec4ToSIMD() {
        let vec = ImVec4(x: 1.0, y: 2.0, z: 3.0, w: 4.0)
        let simd = SIMD4<Float>(vec)
        XCTAssertEqual(simd.x, 1.0)
        XCTAssertEqual(simd.y, 2.0)
        XCTAssertEqual(simd.z, 3.0)
        XCTAssertEqual(simd.w, 4.0)
    }

    func testSIMDToImVec4() {
        let simd = SIMD4<Float>(0.1, 0.2, 0.3, 0.4)
        let vec = ImVec4(simd)
        XCTAssertEqual(vec.x, 0.1, accuracy: 1e-6)
        XCTAssertEqual(vec.y, 0.2, accuracy: 1e-6)
        XCTAssertEqual(vec.z, 0.3, accuracy: 1e-6)
        XCTAssertEqual(vec.w, 0.4, accuracy: 1e-6)
    }

    func testSIMDRoundTrip() {
        let original = SIMD2<Float>(42.5, -17.3)
        let roundTripped = SIMD2<Float>(ImVec2(original))
        XCTAssertEqual(roundTripped.x, original.x)
        XCTAssertEqual(roundTripped.y, original.y)
    }

    // MARK: - ImGui Context Tests

    func testCreateAndDestroyContext() {
        let ctx = ImGui.createContext()
        XCTAssertNotNil(ctx)
        ImGui.destroyContext(ctx)
    }

    func testGetVersion() {
        let ctx = ImGui.createContext()
        let version = ImGui.version
        XCTAssertFalse(version.isEmpty)
        // ImGui 1.91.0 docking
        XCTAssertTrue(version.hasPrefix("1.91"))
        ImGui.destroyContext(ctx)
    }

    func testGetIO() {
        let ctx = ImGui.createContext()
        let io = ImGui.io!
        // Set display size
        io.pointee.DisplaySize = ImVec2(x: 800, y: 600)
        XCTAssertEqual(io.pointee.DisplaySize.x, 800)
        XCTAssertEqual(io.pointee.DisplaySize.y, 600)
        ImGui.destroyContext(ctx)
    }

    // MARK: - DrawList Extension Tests

    func testDrawCommandDefaults() {
        let cmd = ImGui.DrawCommand()
        XCTAssertEqual(cmd.vertexBufferByteOffset, 0)
        XCTAssertEqual(cmd.indexBufferByteOffset, 0)
        XCTAssertTrue(cmd.subCommands.isEmpty)
    }
}
