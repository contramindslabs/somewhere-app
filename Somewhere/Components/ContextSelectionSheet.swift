//
//  ContextSelectionSheet.swift
//  Somewhere
//
//  What are you thinking about? Existing list + New book.
//

import SwiftUI

struct ContextSelectionSheet: View {
    let library: [ReadingObject]
    let onSelectExisting: (ReadingObject) -> Void
    let onNewBook: () -> Void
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
                .frame(maxWidth: .infinity)
                .padding(.top, 24)
                .padding(.bottom, 20)

            ScrollView {
                VStack(spacing: 0) {
                    ForEach(library) { reading in
                        Button(action: { onSelectExisting(reading) }) {
                            HStack {
                                Text(reading.title)
                                    .font(SomewhereTypography.readingTitle)
                                    .foregroundStyle(colors.primaryText)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                Text(reading.formattedTotalTime)
                                    .font(SomewhereTypography.metadataQuieter)
                                    .foregroundStyle(colors.secondaryText)
                            }
                            .padding(.vertical, 14)
                            .padding(.horizontal, 20)
                        }
                        .buttonStyle(.plain)
                    }

                    Button(action: onNewBook) {
                        HStack {
                            Text("New book…")
                                .font(SomewhereTypography.readingTitle)
                                .foregroundStyle(colors.secondaryText)
                            Spacer()
                        }
                        .padding(.vertical, 14)
                        .padding(.horizontal, 20)
                    }
                    .buttonStyle(.plain)
                }
            }
            .scrollIndicators(.hidden)
        }
        .background(colors.background)
    }
}

#Preview {
    ContextSelectionSheet(
        library: ReadingObject.samples,
        onSelectExisting: { _ in },
        onNewBook: {},
        onDismiss: {}
    )
}
