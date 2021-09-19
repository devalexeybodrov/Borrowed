import Shelf
import XCTest

final class LoanBookTests: XCTestCase {
    private let book = Book(id: 7, title: "The Time Machine")
    private let notebook = LoanBook<Book>()

    func testDoubleBookingDoesNotOverwriteTheFirstName() {
        XCTAssertTrue(notebook.lend(book, to: " Maya "))
        XCTAssertFalse(notebook.lend(book, to: "Jules"))
        XCTAssertEqual(notebook.receipt(for: 7), book.receipt(for: "Maya"))
    }

    func testMissingNameDoesNotReserveTheBook() {
        XCTAssertFalse(notebook.lend(book, to: "   "))
        XCTAssertNil(notebook.receipt(for: 7))
        XCTAssertTrue(notebook.lend(book, to: "Jules"))
    }

    func testReturningOneCopyDoesNotAffectTheOther() {
        let second = Book(id: 8, title: book.title)
        XCTAssertTrue(notebook.lend(book, to: "Maya"))
        XCTAssertTrue(notebook.lend(second, to: "Sam"))
        XCTAssertTrue(notebook.checkIn(7))
        XCTAssertFalse(notebook.checkIn(7))
        XCTAssertEqual(notebook.receipt(for: 8), second.receipt(for: "Sam"))
    }

    func testSameNotebookWorksWithStringIDs() {
        struct Record: Lendable {
            let id: String
            let title: String
        }

        let records = LoanBook<Record>()
        let record = Record(id: "LP-12", title: "Static")
        XCTAssertTrue(records.lend(record, to: "Sam"))
        XCTAssertEqual(records.receipt(for: "LP-12"), record.receipt(for: "Sam"))
    }
}
