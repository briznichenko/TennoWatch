//
//  SortieRowView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/14/26.
//

import SwiftUI

struct SortieSummaryRowView: View {
    let sortie: Sortie

    var body: some View {
        VStack(alignment: .leading, spacing: Layout.missionSpacing) {
            HStack {
                Text(sortie.boss)
                    .font(.headline)
                Spacer()
                if sortie.expiry != nil {
                    LiveCountdownText(date: sortie.expiry, showsSeconds: false)
                }
            }
            if !sortie.faction.isEmpty {
                Text(sortie.faction)
                    .font(.caption)
                    .foregroundStyle(Color.labelSecondary)
            }
            if let reward = sortie.archonHuntReward {
                HStack(spacing: ListLayout.detailSpacing) {
                    Image(systemName: "suit.diamond.fill")
                        .foregroundStyle(reward.tint)
                    Text(reward.displayName)
                        .font(.caption)
                        .foregroundStyle(Color.labelSecondary)
                }
            }
        }
        .frame(minHeight: ListLayout.minimumRowHeight)
    }
}

struct SortieVariantRowView: View {
    let variant: SortieVariant

    var body: some View {
        VStack(alignment: .leading, spacing: ListLayout.compactDetailSpacing) {
            HStack {
                Text(variant.node)
                    .font(.subheadline.weight(.medium))
                Spacer()
                Text(variant.missionType)
                    .font(.caption)
                    .foregroundStyle(Color.labelSecondary)
            }
            Text(variant.modifier)
                .font(.caption)
                .foregroundStyle(Color.labelSecondary)
            Text(variant.modifierDescription)
                .font(.caption2)
                .foregroundStyle(Color.labelSecondary)
        }
        .frame(minHeight: ListLayout.minimumRowHeight)
    }
}

struct SortieMissionRowView: View {
    let mission: Mission

    var body: some View {
        HStack {
            Text(mission.node)
                .font(.subheadline.weight(.medium))
            Spacer()
            Text(mission.type)
                .font(.caption)
                .foregroundStyle(Color.labelSecondary)
        }
        .frame(minHeight: ListLayout.minimumRowHeight)
    }
}

private extension ArchonHuntReward {
    var tint: Color {
        switch self {
        case .crimson: .archonCrimson
        case .amber: .archonAmber
        case .azure: .archonAzure
        }
    }
}

private struct Layout {
    static let missionSpacing: CGFloat = 6
}
