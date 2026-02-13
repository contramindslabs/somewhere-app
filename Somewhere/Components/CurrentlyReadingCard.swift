//
//  CurrentlyReadingCard.swift
//  Somewhere
//
//  Integrated into page. Part of document, not a featured widget.
//

import SwiftUI

struct CurrentlyReadingCard: View {
    let reading: ReadingObject
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 6) {
                Text(reading.title)
                    .font(SomewhereTypography.readingTitle)
                    .foregroundStyle(colors.primaryText)
                    .multilineTextAlignment(.leading)

                Text(reading.typeAndAuthor)
                    .font(SomewhereTypography.metadataQuiet)
                    .foregroundStyle(colors.secondaryText)

                Text("\(reading.totalThinkingTimeMinutes) minutes · \(reading.sessionCount) sessions")
                    .font(SomewhereTypography.metadataQuiet)
                    .foregroundStyle(colors.secondaryText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 20)
            .padding(.horizontal, 20)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(reading.title), \(reading.typeAndAuthor)")
        .accessibilityHint("Opens detail for this reading")
    }
}
