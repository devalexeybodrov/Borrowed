public protocol Lendable: Identifiable {
    var title: String { get }
}

public struct Book: Lendable, Hashable {
    public let id: Int
    public let title: String

    public init(id: Int, title: String) {
        self.id = id
        self.title = title
    }
}

public extension Lendable {
    func receipt(for name: String) -> String {
        "\(title) · copy \(id) · borrowed by \(name)"
    }
}
