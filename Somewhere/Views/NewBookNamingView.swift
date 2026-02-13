//
//  NewBookNamingView.swift
//  Somewhere
//
//  Name the book. Creation happens when recording begins.
//

import SwiftUI

struct NewBookNamingView: View {
    @Binding var title: String
    @Binding var author: String
    let onStartThinking: () -> Void
    let onCancel: () -> Void

    @Environment(\.colorScheme) private var colorScheme
    @FocusState private var isTitleFocused: Bool

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    private var canStart: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Button("Cancel", action: onCancel)
                    .font(SomewhereTypography.metadataQuiet)
                    .foregroundStyle(colors.secondaryText)
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 32)

            Text("Name the book.")
                .font(SomewhereTypography.readingTitle)
                .foregroundStyle(colors.primaryText)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)

            TextField("The title…", text: $title, axis: .vertical)
                .font(SomewhereTypography.readingTitle)
                .foregroundStyle(colors.primaryText)
                .textFieldStyle(.plain)
                .lineLimit(3...6)
                .textInputAutocapitalization(.sentences)
                .focused($isTitleFocused)
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                .background(colors.background)

            TextField("Author (optional)", text: $author)
                .font(SomewhereTypography.metadataQuiet)
                .foregroundStyle(colors.secondaryText)
                .textFieldStyle(.plain)
                .textInputAutocapitalization(.words)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .padding(.top, 8)

            Spacer(minLength: 24)

            Button(action: onStartThinking) {
                Text("Start thinking")
                    .font(SomewhereTypography.readingTitle)
                    .foregroundStyle(canStart ? colors.primaryText : colors.secondaryText.opacity(0.5))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
            .disabled(!canStart)
            .buttonStyle(.plain)
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
        .background(colors.background)
        .onAppear {
            isTitleFocused = true
        }
    }
}
