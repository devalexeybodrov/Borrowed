import Shelf

let book = Book(id: 7, title: "The Time Machine")
let loans = LoanBook<Book>()
if loans.lend(book, to: "Maya") {
    let printed = loans.receipt(for: book.id)
    let remindMaya = loans.reminder(for: book.id)
    print(remindMaya() ?? "No open loan")
    loans.checkIn(book.id)
    if loans.lend(book, to: "Jules") {
        print("Old receipt:", printed ?? "Missing")
        print("Old reminder:", remindMaya() ?? "Cancelled")
        let remindJules = loans.reminder(for: book.id)
        print(remindJules() ?? "No open loan")
    }
}
