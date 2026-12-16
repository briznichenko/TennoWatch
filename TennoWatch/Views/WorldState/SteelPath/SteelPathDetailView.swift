//
//  SteelPathDetailView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct SteelPathDetailView: View {
    let steelPath: SteelPathOfferings

    @State private var searchText = ""

    private var matchingCurrentReward: SteelPathReward? {
        guard let currentReward = steelPath.currentReward, currentReward.name.matchesSearch(searchText) else {
            return nil
        }
        return currentReward
    }

    private var filteredRotation: [SteelPathReward] {
        steelPath.rotation.filter { $0.name.matchesSearch(searchText) }
    }

    private var filteredEvergreens: [SteelPathReward] {
        steelPath.evergreens.filter { $0.name.matchesSearch(searchText) }
    }

    private var hasSearchMatches: Bool {
        matchingCurrentReward != nil || !filteredRotation.isEmpty || !filteredEvergreens.isEmpty
    }

    var body: some View {
        ThemedList {
            if let currentReward = matchingCurrentReward {
                Section {
                    SteelPathRewardRowView(reward: currentReward)
                } header: {
                    SectionHeaderLabel(Strings.WorldState.currentRewardHeader)
                }
            }
            if !filteredRotation.isEmpty {
                Section {
                    ForEach(filteredRotation, id: \.name) { reward in
                        SteelPathRewardRowView(reward: reward)
                    }
                } header: {
                    SectionHeaderLabel(Strings.WorldState.rotationHeader)
                }
            }
            if !filteredEvergreens.isEmpty {
                Section {
                    ForEach(filteredEvergreens, id: \.name) { reward in
                        SteelPathRewardRowView(reward: reward)
                    }
                } header: {
                    SectionHeaderLabel(Strings.WorldState.evergreensHeader)
                }
            }
            if searchText.isEmpty {
                Section {
                    incursionRow
                } header: {
                    SectionHeaderLabel(Strings.WorldState.incursionHeader)
                }
            }
        }
        .listStyle(.plain)
        .overlay {
            if !hasSearchMatches && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.search)
        .navigationTitle(Strings.WorldState.steelPathHeader)
        .inlineNavigationTitle()
    }

    // MARK: - Subviews
    @ViewBuilder
    private var incursionRow: some View {
        if let expiry = steelPath.incursions?.expiry {
            HStack {
                Text(Strings.WorldState.incursionResetsIn)
                    .foregroundStyle(Color.labelSecondary)
                Spacer()
                LiveCountdownText(date: expiry)
            }
            .frame(minHeight: ListLayout.minimumRowHeight)
        } else {
            Text(Strings.WorldState.noActiveIncursion)
                .foregroundStyle(Color.labelSecondary)
        }
    }
}
