import Shelf
import XCTest

final class BookTests: XCTestCase {
    func testTwoCopiesHaveDifferentReceipts() {
        let first = Book(id: 1, title: "The Time Machine")
        let second = Book(id: 2, title: first.title)
        XCTAssertEqual(Set([first, second, first]).count, 2)
        XCTAssertNotEqual(first.receipt(for: "Maya"), second.receipt(for: "Maya"))
    }
}
