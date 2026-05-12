import Foundation

enum TimerCommandType: String, Codable, Sendable {
    case start
    case pause
    case resume
    case stop
    case requestSnapshot
}

struct TimerCommand: Codable, Equatable, Identifiable, Sendable {
    var id: UUID
    var type: TimerCommandType
    var duration: DurationPreset?
    var issuedAt: Date
    var origin: FocusOrigin

    init(
        id: UUID = UUID(),
        type: TimerCommandType,
        duration: DurationPreset? = nil,
        issuedAt: Date = .now,
        origin: FocusOrigin
    ) {
        self.id = id
        self.type = type
        self.duration = duration
        self.issuedAt = issuedAt
        self.origin = origin
    }

    static func start(
        duration: DurationPreset,
        origin: FocusOrigin,
        issuedAt: Date = .now
    ) -> TimerCommand {
        TimerCommand(type: .start, duration: duration, issuedAt: issuedAt, origin: origin)
    }

    static func pause(origin: FocusOrigin, issuedAt: Date = .now) -> TimerCommand {
        TimerCommand(type: .pause, issuedAt: issuedAt, origin: origin)
    }

    static func resume(origin: FocusOrigin, issuedAt: Date = .now) -> TimerCommand {
        TimerCommand(type: .resume, issuedAt: issuedAt, origin: origin)
    }

    static func stop(origin: FocusOrigin, issuedAt: Date = .now) -> TimerCommand {
        TimerCommand(type: .stop, issuedAt: issuedAt, origin: origin)
    }

    static func requestSnapshot(origin: FocusOrigin, issuedAt: Date = .now) -> TimerCommand {
        TimerCommand(type: .requestSnapshot, issuedAt: issuedAt, origin: origin)
    }
}
