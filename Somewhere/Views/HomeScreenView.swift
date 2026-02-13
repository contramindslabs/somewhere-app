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
    @State private var isContextSheetPresented = false
    @State private var isNamingPresented = false
    @State private var isRecordingPresented = false
    @State private var showTranscriptionMessage = false

    @State private var newBookTitle = ""
    @State private var newBookAuthor = ""
    @State private var pendingRecordingContext: RecordingContext?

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

                    if showTranscriptionMessage {
                        Text("Your ideas are being transcribed.")
                            .font(SomewhereTypography.metadataQuieter)
                            .foregroundStyle(colors.secondaryText)
                            .padding(.horizontal, 20)
                            .padding(.bottom, 16)
                            .transition(.opacity)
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
                isContextSheetPresented = true
            })
            .padding(.bottom, 40)
        }
        .sheet(isPresented: $isContextSheetPresented) {
            contextSheetContent
                .presentationDetents([.medium, .large])
        }
        .fullScreenCover(isPresented: $isRecordingPresented) {
            if let context = pendingRecordingContext {
                RecordingView(
                    context: context,
                    onDiscard: {
                        isRecordingPresented = false
                        pendingRecordingContext = nil
                    },
                    onSave: {
                        saveRecording(context: context)
                        isRecordingPresented = false
                        pendingRecordingContext = nil
                        isContextSheetPresented = false
                        withAnimation(.easeOut(duration: 0.3)) {
                            showTranscriptionMessage = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            withAnimation(.easeOut(duration: 0.5)) {
                                showTranscriptionMessage = false
                            }
                        }
                    }
                )
            }
        }
    }

    @ViewBuilder
    private var contextSheetContent: some View {
        ZStack {
            if isNamingPresented {
                NewBookNamingView(
                    title: $newBookTitle,
                    author: $newBookAuthor,
                    onStartThinking: {
                        startRecordingWithNewBook()
                    },
                    onCancel: {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            isNamingPresented = false
                            newBookTitle = ""
                            newBookAuthor = ""
                        }
                    }
                )
                .transition(.asymmetric(
                    insertion: .move(edge: .trailing).combined(with: .opacity),
                    removal: .move(edge: .trailing).combined(with: .opacity)
                ))
            } else {
                ContextSelectionSheet(
                    library: library,
                    onSelectExisting: { reading in
                        isContextSheetPresented = false
                        pendingRecordingContext = .existing(reading)
                        isRecordingPresented = true
                    },
                    onNewBook: {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            isNamingPresented = true
                        }
                    },
                    onDismiss: {
                        isContextSheetPresented = false
                    }
                )
                .transition(.asymmetric(
                    insertion: .move(edge: .leading).combined(with: .opacity),
                    removal: .move(edge: .leading).combined(with: .opacity)
                ))
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isNamingPresented)
    }

    private func startRecordingWithNewBook() {
        let title = newBookTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { return }
        let author = newBookAuthor.trimmingCharacters(in: .whitespacesAndNewlines)
        pendingRecordingContext = .new(title: title, author: author.isEmpty ? nil : author)
        isContextSheetPresented = false
        isNamingPresented = false
        newBookTitle = ""
        newBookAuthor = ""
        isRecordingPresented = true
    }

    private func saveRecording(context: RecordingContext) {
        switch context {
        case .existing(let reading):
            // In a real app: save session to reading, update totals
            // For now we just return to home
            break
        case .new(let title, let author):
            let newReading = ReadingObject.create(title: title, author: author)
            library.insert(newReading, at: 0)
            currentlyReading = newReading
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
