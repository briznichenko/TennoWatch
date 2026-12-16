//
//  FissureRowView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/14/26.
//

import SwiftUI

struct FissureRowView: View {
    let fissure: Fissure

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: ListLayout.compactDetailSpacing) {
                Text(fissure.node)
                Text("\(fissure.enemy) · \(fissure.missionType)")
                    .font(.caption)
                    .foregroundStyle(Color.labelSecondary)
            }
            Spacer()
            HStack(spacing: ListLayout.detailSpacing) {
                if fissure.isStorm {
                    Image(systemName: "wind")
                        .font(.caption)
                        .foregroundStyle(Color.labelSecondary)
                        .accessibilityLabel(Strings.WorldState.voidStorm)
                }
                LiveCountdownText(date: fissure.expiry, showsSeconds: false)
            }
        }
        .frame(minHeight: ListLayout.minimumRowHeight)
    }
}

#Preview {
    List {
        FissureRowView(
            fissure: .init(
                activation: .now,
                expiry: .now.addingTimeInterval(3600),
                id: "fissure",
                enemy: "Grineer",
                enemyKey: "grineer",
                isHard: false,
                isStorm: false,
                missionType: "Capture",
                missionTypeKey: "capture",
                node: "Node (Planet)",
                nodeKey: "node",
                tier: "Lith"
            )
        )
    }
}
