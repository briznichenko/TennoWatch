//
//  SyndicatesView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 12/13/26.
//

import SwiftUI

struct SyndicatesView: View {
    // MARK: - Object Properties
    let groups: [SyndicateGroup]

    @State private var searchText = ""

    private var filteredGroups: [SyndicateGroup] {
        groups.compactMap { group in
            let matches = group.syndicates.filter {
                [$0.name, $0.tag, group.title].joined(separator: " ").matchesSearch(searchText)
            }
            return matches.isEmpty ? nil : SyndicateGroup(
                category: group.category,
                syndicates: matches,
                sharedDailyRemaining: group.sharedDailyRemaining,
                sharedDailyCapMax: group.sharedDailyCapMax
            )
        }
    }

    // MARK: - Body
    var body: some View {
        ThemedList {
            ForEach(filteredGroups) { group in
                Section {
                    if let remaining = group.sharedDailyRemaining, let cap = group.sharedDailyCapMax {
                        Text(Strings.Profile.syndicateSharedDailyRemaining(
                            remaining: remaining.formatted(),
                            cap: cap.formatted()
                        ))
                        .font(.subheadline.monospacedDigit())
                        .foregroundStyle(Color.labelSecondary)
                    }

                    ForEach(group.syndicates) { syndicate in
                        SyndicateRowView(syndicate: syndicate)
                    }
                } header: {
                    SectionHeaderLabel(group.title)
                }
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.search)
        .navigationTitle(Strings.Profile.syndicatesTitle)
        .inlineNavigationTitle()
    }
}
