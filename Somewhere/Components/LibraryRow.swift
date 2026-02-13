//
//  LibraryRow.swift
//  Somewhere
//
//  Clean list row. No activity signals. Dates plain.
//

import SwiftUI

struct LibraryRow: View {
    let reading: ReadingObject
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(reading.title)
                        .font(SomewhereTypography.readingTitle)
                        .foregroundStyle(colors.primaryText)
                        .multilineTextAlignment(.leading)

                    Text(reading.typeAndAuthor)
                        .font(SomewhereTypography.metadataQuiet)
                        .foregroundStyle(colors.secondaryText)
                }

                Spacer(minLength: 12)

                VStack(alignment: .trailing, spacing: 4) {
                    Text(reading.formattedTotalTime)
                        .font(SomewhereTypography.metadataQuiet)
                        .foregroundStyle(colors.secondaryText)

                    Text(reading.formattedLastSession)
                        .font(SomewhereTypography.metadataQuiet)
                        .foregroundStyle(colors.secondaryText)
                }
            }
            .padding(.vertical, 24)
            .padding(.horizontal, 20)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(reading.title), \(reading.typeAndAuthor), \(reading.formattedTotalTime)")
        .accessibilityHint("Opens detail for this reading")
    }
}
