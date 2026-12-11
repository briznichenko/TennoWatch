//
//  SectionHeader.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/11/26.
//

import SwiftUI

struct SectionHeaderLabel: View {
    let title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.title2)
            .tracking(Layout.letterSpacing)
            .foregroundStyle(Color.labelSecondary)
    }
}

struct CollapsibleSectionHeader: View {
    let title: String
    let count: Int
    let isExpanded: Bool
    let action: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button {
            withAnimation(reduceMotion ? nil : .snappy(duration: Layout.expansionDuration)) {
                action()
            }
        } label: {
            HStack(spacing: Layout.trailingSpacing) {
                SectionHeaderLabel(title)
                Spacer()
                Text(count, format: .number)
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(Color.labelSecondary)
                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color.labelSecondary)
                    .rotationEffect(.degrees(isExpanded ? 0 : Layout.collapsedChevronAngle))
            }
            .frame(maxWidth: .infinity, minHeight: ListLayout.minimumRowHeight)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .textCase(nil)
    }
}

private struct Layout {
    static let letterSpacing: CGFloat = 0.44
    static let trailingSpacing: CGFloat = 8
    static let expansionDuration: TimeInterval = 0.25
    static let collapsedChevronAngle: Double = -90
}

#Preview {
    SectionHeaderLabel("Test")
}
