//
//  HomeScreenView.swift
//  Somewhere
//
//  Thinking ledger. Structure from spacing. No labels, no framing.
//

import SwiftUI

struct HomeScreenView: View {
    @State private var currentlyReading: ReadingObject? = .currentlyReading
    @State private var library: [ReadingObject] = ReadingObject.samples
    @State private var isRecordingSheetPresented = false

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    PresenceSection(onSettingsTap: {})
                        .padding(.bottom, SomewhereLayout.dateToContent)

                    if let current = currentlyReading {
                        CurrentlyReadingCard(reading: current, showIndicator: true) {
                            // Open detail screen (out of scope)
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, SomewhereLayout.activeToArchive)
                    }

                    VStack(alignment: .leading, spacing: SomewhereLayout.rowSpacing) {
                        ForEach(library.filter { $0.id != currentlyReading?.id }) { reading in
                            LibraryRow(reading: reading) {
                                // Open detail screen (out of scope)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 120)
                }
            }
            .scrollIndicators(.hidden)
            .background(colors.background)

            FloatingRecordButton(onTap: {
                isRecordingSheetPresented = true
            })
            .padding(.bottom, 40)
        }
        .sheet(isPresented: $isRecordingSheetPresented) {
            RecordingSheet(
                library: library,
                onSelect: { _ in
                    isRecordingSheetPresented = false
                    // Begin recording flow for selected reading
                },
                onDismiss: {
                    isRecordingSheetPresented = false
                }
            )
            .presentationDetents([.medium, .large])
        }
    }
}

#Preview("Light") {
    HomeScreenView()
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    HomeScreenView()
        .preferredColorScheme(.dark)
}
