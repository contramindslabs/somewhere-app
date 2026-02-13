//
//  FloatingRecordButton.swift
//  Somewhere
//
//  A threshold. Waits quietly. Soft Charcoal stroke, Paper White fill.
//

import SwiftUI

struct FloatingRecordButton: View {
    let onTap: () -> Void

    @Environment(\.colorScheme) private var colorScheme

    private var strokeColor: Color {
        colorScheme == .dark
            ? Color(hex: "3A3B3F")
            : Color.Somewhere.softCharcoal.opacity(0.5)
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
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(iconColor)
                .frame(width: 54, height: 54)
                .background(fillColor)
                .overlay(
                    Circle()
                        .stroke(strokeColor, lineWidth: 0.75)
                )
                .clipShape(Circle())
                .shadow(color: .black.opacity(0.03), radius: 4, x: 0, y: 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Start voice session")
        .accessibilityHint("Opens a list of your readings to choose what to think about")
    }
}
