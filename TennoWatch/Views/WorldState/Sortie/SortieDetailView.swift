//
//  SortieDetailView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct SortieDetailView: View {
    let title: String
    let sortie: Sortie

    @State private var searchText = ""

    private var filteredVariants: [SortieVariant] {
        sortie.variants.filter {
            [$0.node, $0.nodeKey, $0.missionType, $0.modifier].joined(separator: " ").matchesSearch(searchText)
        }
    }

    private var filteredMissions: [Mission] {
        sortie.missions.filter {
            [$0.node, $0.nodeKey, $0.type].joined(separator: " ").matchesSearch(searchText)
        }
    }

    private var hasMatchingMissions: Bool {
        !sortie.variants.isEmpty ? !filteredVariants.isEmpty : !filteredMissions.isEmpty
    }

    var body: some View {
        ThemedList {
            Section {
                SortieSummaryRowView(sortie: sortie)
            }

            if hasMatchingMissions {
                Section {
                    if !sortie.variants.isEmpty {
                        ForEach(filteredVariants, id: \.nodeKey) { variant in
                            SortieVariantRowView(variant: variant)
                        }
                    } else {
                        ForEach(filteredMissions, id: \.nodeKey) { mission in
                            SortieMissionRowView(mission: mission)
                        }
                    }
                } header: {
                    SectionHeaderLabel(Strings.WorldState.missionsHeader)
                }
            }
        }
        .listStyle(.plain)
        .overlay {
            if !hasMatchingMissions && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.searchNodes)
        .navigationTitle(title)
        .inlineNavigationTitle()
    }
}
