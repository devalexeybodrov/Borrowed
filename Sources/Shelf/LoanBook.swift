import Foundation

/// One open loan per item ID. Use this notebook from one thread at a time.
public final class LoanBook<Item: Lendable> {
    private final class Loan {
        let item: Item
        let borrower: String

        init(item: Item, borrower: String) {
            self.item = item
            self.borrower = borrower
        }
    }

    private var active: [Item.ID: Loan] = [:]

    public init() {}

    /// Reject an empty borrower or a second checkout of the same copy.
    public func lend(_ item: Item, to name: String) -> Bool {
        let borrower = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !borrower.isEmpty, active[item.id] == nil else { return false }
        active[item.id] = Loan(item: item, borrower: borrower)
        return true
    }

    /// A printed receipt remains valid as a record after the item comes back.
    public func receipt(for id: Item.ID) -> String? {
        guard let loan = active[id] else { return nil }
        return loan.item.receipt(for: loan.borrower)
    }

    /// Return a reminder tied to this particular checkout. The notebook owns the
    /// loan, so keeping the closure cannot prolong it or reach a later borrower.
    public func reminder(for id: Item.ID) -> () -> String? {
        let loan = active[id]
        return { [weak loan] in
            guard let loan = loan else { return nil }
            return "Hi \(loan.borrower), could you bring back \(loan.item.title)?"
        }
    }

    /// Return false for an item that was already checked in.
    @discardableResult
    public func checkIn(_ id: Item.ID) -> Bool {
        active.removeValue(forKey: id) != nil
    }
}
