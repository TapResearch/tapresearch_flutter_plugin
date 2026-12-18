import Flutter
import XCTest
import tapresearch_flutter_plugin

//MARK: - RunnerTests
/// ---------------------------------------------------------------------------------------------
/// ---------------------------------------------------------------------------------------------
final class RunnerTests: XCTestCase {
  /// ---------------------------------------------------------------------------------------------
  /// Verifies that the plugin calls the linked TapResearch SDK and returns a boolean readiness value.
  func testIsReadyReturnsBool() {
    let plugin = TapresearchFlutterPlugin()
    let call = FlutterMethodCall(methodName: "isReady", arguments: nil)
    let response = expectation(description: "The plugin returns SDK readiness")

    plugin.handle(call) { result in
      XCTAssertNotNil(result as? Bool)
      response.fulfill()
    }

    wait(for: [response], timeout: 1)
  }
}
