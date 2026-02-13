//
//  FloatingRecordButton.swift
//  Somewhere
//
//  Quiet threshold. Inevitable, not promotional.
//

import SwiftUI

struct FloatingRecordButton: View {
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var strokeColor: Color {
        colorScheme == .dark
            ? Color(hex: "3A3B3F")
            : Color.Somewhere.softCharcoal
    }

    private var fillColor: Color {
        colorScheme == .dark ? Color.Somewhere.cardElevated : Color.Somewhere.paperWhite
    }

    private var iconColor: Color {
        colorScheme == .dark ? Color.Somewhere.warmOffWhite : Color.Somewhere.softCharcoal
    }

    var body: some View {
        Button(action: onTap) {
            Image(systemName: "mic.fill")
                .font(.system(size: 17, weight: .regular))
                .foregroundStyle(iconColor)
                .frame(width: 48, height: 48)
                .background(fillColor)
                .overlay(
                    Circle()
                        .stroke(strokeColor, lineWidth: 0.75)
                )
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Start voice session")
        .accessibilityHint("Opens a list of your readings to choose what to think about")
    }
}
