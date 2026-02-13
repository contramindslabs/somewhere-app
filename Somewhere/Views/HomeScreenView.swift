//
//  HomeScreenView.swift
//  Somewhere
//
//  iOS Home Screen v1 — refined for calm, archival feel.
//  1. Show what I am currently reading (if any)
//  2. Show my full reading library
//  3. Provide immediate way to start a voice session
//

import SwiftUI

struct HomeScreenView: View {
    @State private var currentlyReading: ReadingObject? = .currentlyReading
    @State private var library: [ReadingObject] = ReadingObject.samples
    @State private var isRecordingSheetPresented = false

    /// Set to false to test layout without "Reading Archive" label.
    private let showArchiveLabel = true

    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    private var mutedDivider: Color {
        colors.divider.opacity(SomewhereLayout.dividerOpacity)
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(spacing: 0) {
                    PresenceSection(onSettingsTap: {})

                    if let current = currentlyReading {
                        VStack(alignment: .leading, spacing: 0) {
                            Rectangle()
                                .fill(mutedDivider)
                                .frame(height: 1)
                                .padding(.horizontal, 20)
                            VStack(alignment: .leading, spacing: SomewhereLayout.sectionSpacing) {
                                Text("Currently Reading")
                                    .font(SomewhereTypography.sectionTitle)
                                    .foregroundStyle(colors.secondaryText)
                                    .padding(.horizontal, 20)

                                CurrentlyReadingCard(reading: current) {
                                    // Open detail screen (out of scope)
                                }
                                .padding(.horizontal, 20)
                            }
                            .padding(.vertical, 12)
                            Rectangle()
                                .fill(mutedDivider)
                                .frame(height: 1)
                                .padding(.horizontal, 20)
                        }
                        .padding(.bottom, 52)
                    }

                    VStack(alignment: .leading, spacing: SomewhereLayout.sectionSpacing) {
                        if showArchiveLabel {
                            Text("Reading Archive")
                                .font(SomewhereTypography.sectionTitle)
                                .foregroundStyle(colors.secondaryText)
                                .padding(.horizontal, 20)
                        }

                        VStack(spacing: 0) {
                            ForEach(library) { reading in
                                LibraryRow(reading: reading) {
                                    // Open detail screen (out of scope)
                                }

                                if reading.id != library.last?.id {
                                    Rectangle()
                                        .fill(mutedDivider)
                                        .frame(height: 1)
                                        .padding(.leading, 20)
                                }
                            }
                        }
                        .background(colors.background)
                    }
                    .padding(.bottom, 120)
                }
            }
            .scrollIndicators(.hidden)
            .background(colors.background)

            FloatingRecordButton(onTap: {
                isRecordingSheetPresented = true
            })
            .padding(.trailing, 24)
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
