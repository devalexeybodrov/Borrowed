final class Reader {
    let name: String
    var message: (() -> String?)?

    init(name: String) {
        self.name = name
    }

    func keepName() {
        message = { self.name }
    }

    func borrowName() {
        message = { [weak self] in self?.name }
    }

    deinit { print("Released \(name)") }
}

var reader: Reader? = Reader(name: "Maya")
weak var observer = reader
reader?.keepName()
reader = nil
assert(observer != nil)
print("The closure still owns Maya")
observer?.message = nil
assert(observer == nil)

var other: Reader? = Reader(name: "Jules")
other?.borrowName()
let savedMessage = other?.message
assert(savedMessage?() == "Jules")
other = nil
assert(savedMessage?() == nil)
