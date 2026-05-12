import Foundation

struct ActiveTimerStore {
    private let defaults: UserDefaults
    private let key: String

    init(defaults: UserDefaults = .standard, key: String = "activeTimerSnapshot") {
        self.defaults = defaults
        self.key = key
    }

    func load() -> FocusTimerSnapshot? {
        guard let data = defaults.data(forKey: key) else {
            return nil
        }

        return try? JSONDecoder().decode(FocusTimerSnapshot.self, from: data)
    }

    func save(_ snapshot: FocusTimerSnapshot?) {
        guard let snapshot else {
            defaults.removeObject(forKey: key)
            return
        }

        if let data = try? JSONEncoder().encode(snapshot) {
            defaults.set(data, forKey: key)
        }
    }
}
