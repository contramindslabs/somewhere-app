//
//  CurrentlyReadingCard.swift
//  Somewhere
//
//  Typeset content. Distinct through placement and spacing only.
//

import SwiftUI

struct CurrentlyReadingCard: View {
    let reading: ReadingObject
    var showIndicator: Bool = false
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .top, spacing: 0) {
                if showIndicator {
                    Rectangle()
                        .fill(colors.accent)
                        .frame(width: 2)
                        .opacity(0.6)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text(reading.title)
                        .font(SomewhereTypography.readingTitle)
                        .foregroundStyle(colors.primaryText)
                        .multilineTextAlignment(.leading)

                    Text(reading.typeAndAuthor)
                        .font(SomewhereTypography.metadataQuieter)
                        .foregroundStyle(colors.secondaryText.opacity(0.85))

                    Text("\(reading.totalThinkingTimeMinutes) minutes · \(reading.sessionCount) sessions")
                        .font(SomewhereTypography.metadataQuieter)
                        .foregroundStyle(colors.secondaryText.opacity(0.85))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, showIndicator ? 14 : 0)
            }
            .padding(.vertical, 32)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(reading.title), \(reading.typeAndAuthor)")
        .accessibilityHint("Opens detail for this reading")
    }
}
