import XCTest
import SwiftTreeSitter
import TreeSitterFunC

final class TreeSitterFunCTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_func())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading FunC grammar")
    }
}
