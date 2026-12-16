//
//  NightwaveListView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/16/26.
//

import SwiftUI

struct NightwaveListView: View {
    let nightwave: Nightwave

    private var totalStanding: Int {
        nightwave.activeChallenges.reduce(0) { $0 + Int($1.reputation) }
    }

    var body: some View {
        ThemedList {
            Section {
                HStack {
                    VStack(alignment: .leading, spacing: ListLayout.compactDetailSpacing) {
                        Text(nightwave.tag)
                            .font(.headline)
                        Text(Strings.WorldState.nightwaveChallengesCount(nightwave.activeChallenges.count))
                            .font(.caption)
                            .foregroundStyle(Color.labelSecondary)
                    }
                    Spacer()
                    Text(Strings.WorldState.nightwaveStandingAvailable(totalStanding))
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(Color.labelSecondary)
                }
                .frame(minHeight: ListLayout.minimumRowHeight)
            }

            Section {
                ForEach(nightwave.activeChallenges, id: \.stableID) { challenge in
                    NightwaveChallengeRowView(challenge: challenge)
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle(Strings.WorldState.nightwaveHeader)
        .inlineNavigationTitle()
    }
}
