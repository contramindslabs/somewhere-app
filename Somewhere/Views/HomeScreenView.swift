//
//  HomeScreenView.swift
//  Somewhere
//
//  iOS Home Screen v1 — exactly three goals:
//  1. Show what I am currently reading (if any)
//  2. Show my full reading library
//  3. Provide immediate way to start a voice session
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
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(spacing: 0) {
                    PresenceSection(onSettingsTap: {})

                    if let current = currentlyReading {
                        VStack(alignment: .leading, spacing: 0) {
                            Rectangle()
                                .fill(colors.divider)
                                .frame(height: 1)
                                .padding(.horizontal, 20)
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Currently Reading")
                                    .font(SomewhereTypography.sectionTitle)
                                    .foregroundStyle(colors.secondaryText)
                                    .padding(.horizontal, 20)

                                CurrentlyReadingCard(reading: current) {
                                    // Open detail screen (out of scope)
                                }
                                .padding(.horizontal, 20)
                            }
                            .padding(.vertical, 4)
                            Rectangle()
                                .fill(colors.divider)
                                .frame(height: 1)
                                .padding(.horizontal, 20)
                        }
                        .padding(.bottom, 44)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Reading Archive")
                            .font(SomewhereTypography.sectionTitle)
                            .foregroundStyle(colors.secondaryText)
                            .padding(.horizontal, 20)

                        VStack(spacing: 0) {
                            ForEach(library) { reading in
                                LibraryRow(reading: reading) {
                                    // Open detail screen (out of scope)
                                }

                                if reading.id != library.last?.id {
                                    Rectangle()
                                        .fill(colors.divider)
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
