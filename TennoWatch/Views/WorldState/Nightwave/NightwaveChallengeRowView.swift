//
//  NightwaveChallengeRowView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/16/26.
//

import SwiftUI

struct NightwaveChallengeRowView: View {
    let challenge: NightwaveChallenge

    private var kindLabel: String {
        if challenge.isElite {
            Strings.WorldState.nightwaveElite
        } else if challenge.isDaily {
            Strings.WorldState.nightwaveDaily
        } else {
            Strings.WorldState.nightwaveWeekly
        }
    }

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: ListLayout.compactDetailSpacing) {
                Text(challenge.title)
                Text(challenge.desc)
                    .font(.caption)
                    .foregroundStyle(Color.labelSecondary)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: ListLayout.compactDetailSpacing) {
                Text("+\(Int(challenge.reputation))")
                    .font(.caption.weight(.semibold).monospacedDigit())
                    .foregroundStyle(Color.labelPrimary)
                Text(kindLabel)
                    .font(.caption2)
                    .foregroundStyle(Color.labelSecondary)
            }
        }
    }
}

#Preview {
    List {
        NightwaveChallengeRowView(
            challenge: .init(
                activation: .now,
                expiry: .now.addingTimeInterval(3600),
                id: "challenge",
                desc: "Complete a mission",
                isDaily: true,
                isElite: false,
                isPermanent: false,
                reputation: 1000,
                title: "Complete a mission"
            )
        )
    }
}
