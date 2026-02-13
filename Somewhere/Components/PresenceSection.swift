//
//  PresenceSection.swift
//  Somewhere
//
//  Date contextual, not headline. Settings present but quiet.
//

import SwiftUI

struct PresenceSection: View {
    let onSettingsTap: () -> Void
    @Environment(\.colorScheme) private var colorScheme

    private var colors: SomewhereColors {
        colorScheme == .dark ? .dark : .light
    }

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "'Today,' d MMMM"
        return formatter.string(from: Date())
    }

    var body: some View {
        HStack {
            Spacer(minLength: 0)
            Text(formattedDate)
                .font(SomewhereTypography.date)
                .foregroundStyle(colors.secondaryText)
            Spacer(minLength: 0)
            Button(action: onSettingsTap) {
                Image(systemName: "gearshape")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundStyle(colors.secondaryText)
            }
            .frame(width: 44, height: 44)
            .accessibilityLabel("Settings")
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 0)
    }
}
