//
//  InvasionView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 8/24/26.
//

import SwiftUI

struct InvasionView: View {
    // MARK: - Object Properties
    let invasion: Invasion

    // MARK: - Computed Properties
    private var nodeName: String { invasion.node.nodeNameAndPlanet.name }

    private var progress: Double {
        guard invasion.requiredRuns > 0 else { return 0 }
        return min(1, Double(abs(invasion.count)) / Double(invasion.requiredRuns))
    }

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: Layout.contentSpacing) {
            Text(nodeName)
                .font(.subheadline.weight(.medium))
            HStack(alignment: .top) {
                factionView(invasion.attacker, isAttacker: true)
                Spacer()
                factionView(invasion.defender, isAttacker: false)
            }
            ProgressBar(value: progress)
        }
        .padding(.vertical, Layout.verticalPadding)
    }

    // MARK: - Helper Functions
    private func factionView(_ faction: Faction, isAttacker: Bool) -> some View {
        VStack(alignment: isAttacker ? .leading : .trailing, spacing: Layout.factionSpacing) {
            Text(faction.faction)
                .font(.caption.weight(.semibold))
                .foregroundStyle(isAttacker ? Color.invasionAttacker : Color.invasionDefender)
            if let reward = faction.reward {
                ForEach(reward.items, id: \.self) { item in
                    Text(item)
                        .font(.caption2)
                        .foregroundStyle(Color.labelSecondary)
                }
                ForEach(reward.countedItems, id: \.key) { countedReward in
                    Text(Strings.WorldState.countedReward(count: countedReward.count, name: countedReward.type))
                        .font(.caption2)
                        .foregroundStyle(Color.labelSecondary)
                }
            }
        }
    }
}

private struct Layout {
    static let contentSpacing: CGFloat = 6
    static let factionSpacing: CGFloat = 2
    static let verticalPadding: CGFloat = 4
}

#Preview {
    InvasionView(
        invasion:
                .init(
                    id: "",
                    activation: .now,
                    node: "Node",
                    nodeKey: "nodeKey",
                    desc: "adadad",
                    attacker:
                            .init(
                                reward:
                                        .init(
                                            items: ["Item"],
                                            countedItems: [.init(
                                                count: 1,
                                                type: "Type",
                                                key: "Type"
                                            )],
                                            credits: 100,
                                            thumbnail: .none,
                                            color: 0
                                        ),
                                faction: "Attacker",
                                factionKey: ""
                            ),
                    defender:
                            .init(
                                reward:
                                        .init(
                                            items: ["Item"],
                                            countedItems: [.init(
                                                count: 1,
                                                type: "Type",
                                                key: "Type"
                                            )],
                                            credits: 100,
                                            thumbnail: .none,
                                            color: 0
                                        ),
                                faction: "Defender",
                                factionKey: ""
                            ),
                    vsInfestation: false,
                    count: 9,
                    requiredRuns: 10,
                    completion: 0,
                    completed: false,
                    rewardTypes: []
                ))
}
