import Foundation

/// Decides which deal, if any, follows each event in the Events list.
enum DealPlacement {
    /// One deal card follows every eighth event. Shorter lists show none.
    static let eventsPerDeal = 8

    /// Maps an event ID to the deal shown right after that event.
    ///
    /// Each deal appears at most once per list. `day` moves the starting deal
    /// along by one each day, so every deal gets a turn in the top slot.
    static func deals<ID: Hashable, Deal>(
        after eventIDs: [ID],
        from deals: [Deal],
        day: Int
    ) -> [ID: Deal] {
        guard !deals.isEmpty else { return [:] }

        var placed: [ID: Deal] = [:]
        for slot in 0..<min(eventIDs.count / eventsPerDeal, deals.count) {
            let eventID = eventIDs[(slot + 1) * eventsPerDeal - 1]
            placed[eventID] = deals[(day + slot) % deals.count]
        }
        return placed
    }

    /// A number that goes up by one each calendar day.
    static func dayNumber(for date: Date = .now, calendar: Calendar = .current) -> Int {
        calendar.ordinality(of: .day, in: .era, for: date) ?? 0
    }
}
