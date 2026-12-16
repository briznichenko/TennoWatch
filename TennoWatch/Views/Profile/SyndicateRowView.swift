//
//  SyndicateRowView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 12/13/26.
//

import SwiftUI

struct SyndicateRowView: View {
    // MARK: - Object Properties
    let syndicate: SyndicateStanding
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: ListLayout.detailSpacing) {
            headerView
            if showsProgressBar {
                ProgressBar(value: syndicate.progress)
            }
            if standingText != nil || dailyText != nil {
                detailsView
            }
        }
        .padding(.vertical, Layout.verticalPadding)
        .frame(minHeight: ListLayout.minimumRowHeight)
        .accessibilityElement(children: .combine)
    }

    // MARK: - Subviews
    @ViewBuilder
    private var headerView: some View {
        if dynamicTypeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: Layout.compactSpacing) {
                nameText
                if let rankText {
                    rankLabel(rankText)
                }
            }
        } else {
            HStack(alignment: .firstTextBaseline) {
                nameText
                Spacer()
                if let rankText {
                    rankLabel(rankText)
                }
            }
        }
    }

    @ViewBuilder
    private var detailsView: some View {
        if dynamicTypeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: Layout.compactSpacing) {
                if let standingText {
                    Text(standingText)
                }
                if let dailyText {
                    Text(dailyText)
                }
            }
            .font(.caption.monospacedDigit())
            .foregroundStyle(Color.labelSecondary)
        } else {
            HStack {
                if let standingText {
                    Text(standingText)
                }
                Spacer()
                if let dailyText {
                    Text(dailyText)
                }
            }
            .font(.caption.monospacedDigit())
            .foregroundStyle(Color.labelSecondary)
        }
    }

    private var nameText: some View {
        Text(syndicate.name)
            .font(.headline)
            .foregroundStyle(Color.labelPrimary)
    }

    private func rankLabel(_ text: String) -> some View {
        Text(text)
            .font(.caption.weight(.medium).monospacedDigit())
            .foregroundStyle(syndicate.isNegative ? Color.red : Color.labelSecondary)
    }

    // MARK: - Computed Properties
    private var showsProgressBar: Bool {
        syndicate.rankCap != nil || syndicate.maxRank != nil
    }

    private var rankText: String? {
        guard let rank = syndicate.rank else { return nil }
        if syndicate.isNightwave {
            return Strings.Profile.syndicateTier(rank)
        }
        if let maxRank = syndicate.maxRank, rank >= 0 {
            return Strings.Profile.syndicateRankOfMax(rank: rank, maxRank: maxRank)
        }
        return Strings.Profile.syndicateRank(rank)
    }

    private var standingText: String? {
        if let current = syndicate.currentStanding, let cap = syndicate.rankCap, cap != 0 {
            return Strings.Profile.syndicateStanding(current: current.formatted(), cap: cap.formatted())
        }
        if syndicate.maxRank == nil {
            return Strings.Profile.syndicateTotalStanding(syndicate.totalStanding.formatted())
        }
        return nil
    }

    private var dailyText: String? {
        guard let remaining = syndicate.dailyRemaining, let cap = syndicate.dailyCapMax else { return nil }
        return Strings.Profile.syndicateDailyRemaining(remaining: remaining.formatted(), cap: cap.formatted())
    }
}

private struct Layout {
    static let verticalPadding: CGFloat = 4
    static let compactSpacing: CGFloat = 2
}

#Preview {
    List {
        SyndicateRowView(
            syndicate: .init(
                tag: "TauFornaxSyndicate",
                name: "Fornax Alliance",
                category: .tau,
                rank: 3,
                maxRank: 5,
                currentStanding: 40_000,
                rankCap: 70_000,
                totalStanding: 111_000,
                dailyRemaining: 0,
                dailyCapMax: 34_000,
                isNightwave: false
            )
        )
        SyndicateRowView(
            syndicate: .init(
                tag: "NewLokaSyndicate",
                name: "New Loka",
                category: .factions,
                rank: -2,
                maxRank: 5,
                currentStanding: -44_000,
                rankCap: -44_000,
                totalStanding: -71_000,
                dailyRemaining: nil,
                dailyCapMax: nil,
                isNightwave: false
            )
        )
    }
}
