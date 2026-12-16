//
//  WorldStateDashboardComponents.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 10/09/26.
//

import SwiftUI

struct WorldStateTraderCard: View {
    let trader: VoidTrader

    var body: some View {
        TimelineView(.periodic(from: .now, by: CountdownRefreshInterval.second)) { context in
            let countdown = trader.countdown(at: context.date)
            let showsSeconds = countdown.targetDate.map {
                $0.timeIntervalSince(context.date) < TraderLayout.secondsThreshold
            } ?? true

            VoidTraderCardContent(
                character: trader.displayCharacter,
                location: trader.location,
                countdownLabel: countdown.hasArrived ? Strings.WorldState.baroDepartsIn : Strings.WorldState.baroArrivesIn
            ) {
                LiveCountdownText(
                    date: countdown.targetDate,
                    font: .title2.weight(.semibold),
                    tint: .labelPrimary,
                    showsSeconds: showsSeconds
                )
            }
        }
        .accessibilityElement(children: .combine)
    }
}

struct WorldStateCyclesCard: View {
    let cycles: [WorldCycleDisplay]

    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var columns: [GridItem] {
        dynamicTypeSize.isAccessibilitySize
            ? [GridItem(.flexible())]
            : [GridItem(.adaptive(minimum: CyclesLayout.minimumColumnWidth), spacing: CyclesLayout.itemSpacing)]
    }

    var body: some View {
        let accent = DashboardPalette.accent(in: colorScheme)
        VStack(alignment: .leading, spacing: CyclesLayout.contentSpacing) {
            HStack {
                DashboardSectionHeader(title: Strings.WorldState.cyclesHeader, icon: "clock.arrow.2.circlepath")
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color.labelSecondary.opacity(CyclesLayout.disclosureOpacity))
                    .accessibilityHidden(true)
            }

            LazyVGrid(columns: columns, alignment: .leading, spacing: CyclesLayout.itemSpacing) {
                ForEach(cycles) { cycle in
                    VStack(alignment: .leading, spacing: CyclesLayout.rowDetailSpacing) {
                        Text(cycle.title)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(Color.labelPrimary)
                            .lineLimit(1)
                        HStack(spacing: CyclesLayout.stateSpacing) {
                            Text(cycle.state)
                                .font(.caption)
                                .foregroundStyle(accent)
                            if cycle.expiry != nil {
                                LiveCountdownText(
                                    date: cycle.expiry,
                                    font: .caption,
                                    tint: .labelSecondary,
                                    showsSeconds: false
                                )
                            } else if !cycle.timeLeft.isEmpty {
                                Text(cycle.timeLeft)
                                    .font(.caption.monospacedDigit())
                                    .foregroundStyle(Color.labelSecondary)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, CyclesLayout.pillVerticalPadding)
                    .padding(.horizontal, CyclesLayout.pillHorizontalPadding)
                    .background(accent.opacity(CyclesLayout.pillOpacity), in: .rect(cornerRadius: CyclesLayout.pillCornerRadius))
                    .accessibilityElement(children: .combine)
                }
            }
        }
        .padding(DashboardLayout.contentPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(DashboardCardBackground())
        .contentShape(.rect)
    }
}

private struct TraderLayout {
    static let secondsThreshold: TimeInterval = 24 * 60 * 60
}

private struct CyclesLayout {
    static let contentSpacing: CGFloat = 12
    static let itemSpacing: CGFloat = 8
    static let minimumColumnWidth: CGFloat = 136
    static let disclosureOpacity = 0.7
    static let rowDetailSpacing: CGFloat = 2
    static let stateSpacing: CGFloat = 6
    static let pillVerticalPadding: CGFloat = 8
    static let pillHorizontalPadding: CGFloat = 10
    static let pillCornerRadius: CGFloat = 12
    static let pillOpacity = 0.08
}
