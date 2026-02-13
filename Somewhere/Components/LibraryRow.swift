//
//  LibraryRow.swift
//  Somewhere
//
//  Typeset row. Metadata secondary. Hierarchy from spacing.
//

import SwiftUI

struct LibraryRow: View {
    let reading: ReadingObject
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    private var metadataColor: Color {
        colors.secondaryText.opacity(0.75)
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
                        .font(SomewhereTypography.metadataQuieter)
                        .foregroundStyle(metadataColor)
                }

                Spacer(minLength: 12)

                VStack(alignment: .trailing, spacing: 4) {
                    Text(reading.formattedTotalTime)
                        .font(SomewhereTypography.metadataQuieter)
                        .foregroundStyle(metadataColor)

                    Text(reading.formattedLastSession)
                        .font(SomewhereTypography.metadataQuieter)
                        .foregroundStyle(metadataColor)
                }
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(reading.title), \(reading.typeAndAuthor), \(reading.formattedTotalTime)")
        .accessibilityHint("Opens detail for this reading")
    }
}
