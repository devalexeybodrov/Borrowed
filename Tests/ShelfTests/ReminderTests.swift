import Shelf
import XCTest

final class ReminderTests: XCTestCase {
    private let book = Book(id: 7, title: "The Time Machine")

    func testAnOldReminderCannotReachTheNextReader() {
        let loans = LoanBook<Book>()
        XCTAssertTrue(loans.lend(book, to: "Maya"))
        let receipt = loans.receipt(for: book.id)
        let reminder = loans.reminder(for: book.id)
        XCTAssertEqual(reminder(), "Hi Maya, could you bring back The Time Machine?")
        loans.checkIn(book.id)
        XCTAssertNil(reminder())
        XCTAssertTrue(loans.lend(book, to: "Jules"))
        XCTAssertNil(reminder())
        XCTAssertEqual(receipt, book.receipt(for: "Maya"))
        XCTAssertEqual(loans.reminder(for: book.id)(), "Hi Jules, could you bring back The Time Machine?")
    }

    func testEmptySlotStaysEmptyForAnExistingClosure() {
        let loans = LoanBook<Book>()
        let early = loans.reminder(for: book.id)
        XCTAssertTrue(loans.lend(book, to: "Maya"))
        XCTAssertNil(early())
    }

    func testKeepingAReminderDoesNotKeepTheNotebookAlive() {
        var loans: LoanBook<Book>? = LoanBook()
        weak var reference = loans
        XCTAssertEqual(loans?.lend(book, to: "Maya"), true)
        let reminder = loans?.reminder(for: book.id)
        XCTAssertNotNil(reminder?())
        loans = nil
        XCTAssertNil(reference)
        XCTAssertNil(reminder?())
    }
}
