//
//  AlertListView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct AlertListView: View {
    let alerts: [Alert]

    @State private var searchText = ""

    private var filteredAlerts: [Alert] {
        alerts.filter {
            [$0.mission.node, $0.mission.nodeKey, $0.mission.type,
             $0.rewardTypes.joined(separator: " ")].joined(separator: " ").matchesSearch(searchText)
        }
    }

    var body: some View {
        ThemedList {
            ForEach(filteredAlerts, id: \.stableID) { alert in
                AlertRowView(alert: alert)
            }
        }
        .listStyle(.plain)
        .overlay {
            if filteredAlerts.isEmpty && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.searchNodes)
        .navigationTitle(Strings.WorldState.alertsHeader)
        .inlineNavigationTitle()
    }
}
