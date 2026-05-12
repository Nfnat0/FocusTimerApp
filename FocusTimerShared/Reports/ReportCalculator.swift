import Foundation

struct ReportCalculator {
    static func summary(
        sessions: [FocusSession],
        activeSnapshot: FocusTimerSnapshot? = nil,
        now: Date = .now,
        calendar: Calendar = .current
    ) -> ReportSummary {
        let startOfToday = calendar.startOfDay(for: now)
        let startOfTomorrow = calendar.date(byAdding: .day, value: 1, to: startOfToday) ?? now
        let startOfSevenDayWindow = calendar.date(byAdding: .day, value: -6, to: startOfToday) ?? startOfToday

        var summary = ReportSummary.empty

        for session in sessions {
            summary.allTimeFocusSeconds += session.totalFocusSeconds
            summary.allTimeCompletedBlocks += session.completedBlockCount

            if session.endDate >= startOfToday, session.endDate < startOfTomorrow {
                summary.todayFocusSeconds += session.totalFocusSeconds
                summary.todayCompletedBlocks += session.completedBlockCount
            }

            if session.endDate >= startOfSevenDayWindow, session.endDate < startOfTomorrow {
                summary.lastSevenDaysFocusSeconds += session.totalFocusSeconds
            }
        }

        if let activeSnapshot, activeSnapshot.status != .idle {
            let activeDate = activeSnapshot.sessionStartDate ?? now
            let activeFocusSeconds = activeSnapshot.focusedSeconds(at: now)
            let activeCompletedBlocks = activeSnapshot.completedBlocks(at: now)

            summary.allTimeFocusSeconds += activeFocusSeconds
            summary.allTimeCompletedBlocks += activeCompletedBlocks

            if activeDate >= startOfToday, activeDate < startOfTomorrow {
                summary.todayFocusSeconds += activeFocusSeconds
                summary.todayCompletedBlocks += activeCompletedBlocks
            }

            if activeDate >= startOfSevenDayWindow, activeDate < startOfTomorrow {
                summary.lastSevenDaysFocusSeconds += activeFocusSeconds
            }
        }

        return summary
    }
}
