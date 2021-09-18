/// An ID identifies a physical copy. Two copies can share a title.
public protocol Lendable: Identifiable {
    var title: String { get }
}

/// A snapshot of the details printed on a book's label.
public struct Book: Lendable, Hashable {
    public let id: Int
    public let title: String

    public init(id: Int, title: String) {
        self.id = id
        self.title = title
    }
}

public extension Lendable {
    /// Format a slip for the borrower without changing the item.
    func receipt(for name: String) -> String {
        "\(title) · copy \(id) · borrowed by \(name)"
    }
}
