//
//  ArchimedeaListView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct ArchimedeaListView: View {
    let archimedeas: [Archimedea]

    @State private var searchText = ""

    private var filteredSections: [(archimedea: Archimedea, missions: [ArchimedeaMission])] {
        archimedeas.compactMap { archimedea in
            let missions = archimedea.missions.filter {
                [$0.missionType, $0.faction, archimedea.type].joined(separator: " ").matchesSearch(searchText)
            }
            return missions.isEmpty ? nil : (archimedea, missions)
        }
    }

    var body: some View {
        ThemedList {
            ForEach(filteredSections, id: \.archimedea.stableID) { section in
                Section {
                    ForEach(section.missions, id: \.stableID) { mission in
                        ArchimedeaMissionRowView(mission: mission)
                    }
                } header: {
                    SectionHeaderLabel(section.archimedea.type)
                }
            }
        }
        .listStyle(.plain)
        .overlay {
            if filteredSections.isEmpty && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.search)
        .navigationTitle(Strings.WorldState.archimedeaHeader)
        .inlineNavigationTitle()
    }
}
