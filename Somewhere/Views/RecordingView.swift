//
//  RecordingView.swift
//  Somewhere
//
//  Immersive. Quiet. Only the thought and the timer.
//

import SwiftUI

struct RecordingView: View {
    let context: RecordingContext
    let onDiscard: () -> Void
    let onSave: () -> Void

    @Environment(\.colorScheme) private var colorScheme
    @State private var isRecording = true
    @State private var elapsedSeconds: Int = 0
    @State private var timer: Timer?
    @State private var breathOpacity: Double = 0.8

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    private var bookTitle: String {
        switch context {
        case .existing(let reading): return reading.title
        case .new(let title, _): return title
        }
    }

    private var formattedTime: String {
        let hours = elapsedSeconds / 3600
        let minutes = (elapsedSeconds % 3600) / 60
        let seconds = elapsedSeconds % 60
        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, minutes, seconds)
        } else {
            return String(format: "%02d:%02d", minutes, seconds)
        }
    }

    private var mutedDivider: Color {
        colors.divider.opacity(0.2)
    }

    var body: some View {
        ZStack {
            colors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Text(bookTitle)
                    .font(SomewhereTypography.metadataQuiet)
                    .foregroundStyle(colors.secondaryText)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 60)
                    .padding(.bottom, 16)

                Rectangle()
                    .fill(mutedDivider)
                    .frame(height: 1)
                    .padding(.horizontal, 40)

                Spacer(minLength: 0)

                Text(formattedTime)
                    .font(.system(size: 48, weight: .regular))
                    .foregroundStyle(colors.primaryText)
                    .monospacedDigit()

                Spacer(minLength: 0)

                if isRecording {
                    stopButton
                        .padding(.bottom, 60)
                } else {
                    discardSaveRow
                        .padding(.bottom, 60)
                }
            }
        }
        .statusBar(hidden: true)
        .onAppear {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            startTimer()
            if isRecording {
                withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                    breathOpacity = 0.5
                }
            }
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    private var stopButtonFill: Color {
        colorScheme == .dark ? Color.Somewhere.cardElevated : Color.Somewhere.paperWhite
    }

    private var stopButton: some View {
        Button(action: stopRecording) {
            Image(systemName: "stop.fill")
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(colors.primaryText)
                .frame(width: 48, height: 48)
                .background(stopButtonFill)
                .overlay(
                    Circle()
                        .stroke(Color.Somewhere.softCharcoal.opacity(isRecording ? breathOpacity : 1), lineWidth: 0.75)
                )
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }

    private var discardSaveRow: some View {
        HStack(spacing: 32) {
            Button("Discard", action: discard)
                .font(SomewhereTypography.readingTitle)
                .foregroundStyle(colors.secondaryText)

            Button("Save", action: save)
                .font(SomewhereTypography.readingTitle)
                .foregroundStyle(colors.primaryText)
        }
    }

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsedSeconds += 1
        }
        RunLoop.main.add(timer!, forMode: .common)
    }

    private func stopRecording() {
        isRecording = false
        timer?.invalidate()
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }

    private func discard() {
        onDiscard()
    }

    private func save() {
        onSave()
    }
}
