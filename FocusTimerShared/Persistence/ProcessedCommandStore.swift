import Foundation

struct ProcessedCommandStore {
    private let defaults: UserDefaults
    private let key: String

    init(defaults: UserDefaults = .standard, key: String = "processedTimerCommandIDs") {
        self.defaults = defaults
        self.key = key
    }

    func load() -> [UUID] {
        guard let strings = defaults.array(forKey: key) as? [String] else {
            return []
        }

        return strings.compactMap(UUID.init(uuidString:))
    }

    func save(_ ids: [UUID]) {
        defaults.set(ids.suffix(50).map(\.uuidString), forKey: key)
    }
}
