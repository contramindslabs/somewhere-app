//
//  RecordingSheet.swift
//  Somewhere
//
//  Option B: "What are you thinking about?" — tap reading object to begin recording.
//

import SwiftUI

struct RecordingSheet: View {
    let library: [ReadingObject]
    let onSelect: (ReadingObject) -> Void
    let onDismiss: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    var body: some View {
        VStack(spacing: 0) {
            Text("What are you thinking about?")
                .font(SomewhereTypography.readingTitle)
                .foregroundStyle(colors.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 28)
                .padding(.bottom, 20)

            ScrollView {
                VStack(spacing: 0) {
                    ForEach(library) { reading in
                        Button(action: { onSelect(reading) }) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(reading.title)
                                        .font(SomewhereTypography.readingTitle)
                                        .foregroundStyle(colors.primaryText)
                                        .multilineTextAlignment(.leading)
                                    Text(reading.typeAndAuthor)
                                        .font(SomewhereTypography.metadataQuiet)
                                        .foregroundStyle(colors.secondaryText)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundStyle(colors.secondaryText)
                            }
                            .padding(.vertical, 16)
                            .padding(.horizontal, 24)
                        }
                        .buttonStyle(.plain)

                        if reading.id != library.last?.id {
                            Rectangle()
                                .fill(colors.divider)
                                .frame(height: 1)
                                .padding(.leading, 24)
                        }
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
        .background(colors.background)
    }
}
