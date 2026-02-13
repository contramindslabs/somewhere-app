//
//  ReadingObject.swift
//  Somewhere
//
//  Model for a reading item in the library.
//

import Foundation

enum ReadingType: String, CaseIterable {
    case book = "Book"
    case essay = "Essay"
    case podcast = "Podcast"
}

struct ReadingObject: Identifiable {
    let id: UUID
    let title: String
    let type: ReadingType
    let author: String?
    let totalThinkingTimeMinutes: Int
    let sessionCount: Int
    let lastSessionDate: Date

    var isRecentlyActive: Bool {
        let calendar = Calendar.current
        let daysSince = calendar.dateComponents([.day], from: lastSessionDate, to: Date()).day ?? 99
        return daysSince <= 2
    }

    var formattedTotalTime: String {
        "\(totalThinkingTimeMinutes) minutes"
    }

    var formattedLastSession: String {
        let calendar = Calendar.current
        if calendar.isDateInToday(lastSessionDate) {
            return "Today"
        } else if calendar.isDateInYesterday(lastSessionDate) {
            return "Yesterday"
        } else {
            let daysSince = calendar.dateComponents([.day], from: lastSessionDate, to: Date()).day ?? 0
            if daysSince < 7 {
                let formatter = DateFormatter()
                formatter.dateFormat = "EEEE"
                return formatter.string(from: lastSessionDate)
            } else {
                let formatter = DateFormatter()
                formatter.dateFormat = "d MMM"
                return formatter.string(from: lastSessionDate)
            }
        }
    }

    var typeAndAuthor: String {
        switch type {
        case .book, .essay:
            if let author = author, !author.isEmpty {
                return "\(type.rawValue) · \(author)"
            }
            return type.rawValue
        case .podcast:
            return author.map { "Podcast · \($0)" } ?? "Podcast"
        }
    }
}

// MARK: - Sample Data

extension ReadingObject {
    static let samples: [ReadingObject] = [
        ReadingObject(
            id: UUID(),
            title: "The Sovereign Individual",
            type: .book,
            author: "James Dale Davidson",
            totalThinkingTimeMinutes: 132,
            sessionCount: 3,
            lastSessionDate: Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        ),
        ReadingObject(
            id: UUID(),
            title: "The Niche of One",
            type: .essay,
            author: nil,
            totalThinkingTimeMinutes: 42,
            sessionCount: 2,
            lastSessionDate: Calendar.current.date(byAdding: .day, value: -2, to: Date())!
        ),
        ReadingObject(
            id: UUID(),
            title: "Podcast – Naval",
            type: .podcast,
            author: "Naval",
            totalThinkingTimeMinutes: 18,
            sessionCount: 1,
            lastSessionDate: Calendar.current.date(byAdding: .day, value: -8, to: Date())!
        ),
        ReadingObject(
            id: UUID(),
            title: "Refuse to Choose!",
            type: .book,
            author: "Barbara Sher",
            totalThinkingTimeMinutes: 94,
            sessionCount: 4,
            lastSessionDate: Calendar.current.date(byAdding: .day, value: -23, to: Date())!
        )
    ]

    static let currentlyReading: ReadingObject = samples[0]

    static func create(title: String, author: String?) -> ReadingObject {
        ReadingObject(
            id: UUID(),
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            type: .book,
            author: author.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.flatMap { $0.isEmpty ? nil : $0 },
            totalThinkingTimeMinutes: 0,
            sessionCount: 0,
            lastSessionDate: Date()
        )
    }
}
