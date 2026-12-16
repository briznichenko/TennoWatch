//
//  TraderInventoryListView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct TraderInventoryListView: View {
    let trader: VoidTrader

    @State private var searchText = ""

    private var filteredInventory: [VoidTraderItem] {
        trader.inventory.filter {
            $0.item.matchesSearch(searchText) || $0.uniqueName.matchesSearch(searchText)
        }
    }

    var body: some View {
        ThemedList {
            Section {
                VoidTraderRowView(voidTrader: trader)
            }

            if trader.inventory.isEmpty {
                Section {
                    Text(Strings.WorldState.noTraderInventory)
                        .font(.subheadline)
                        .foregroundStyle(Color.labelSecondary)
                } header: {
                    SectionHeaderLabel(Strings.WorldState.inventoryHeader)
                }
            } else if !filteredInventory.isEmpty {
                Section {
                    ForEach(filteredInventory, id: \.uniqueName) { item in
                        TraderInventoryItemRowView(item: item)
                    }
                } header: {
                    SectionHeaderLabel(Strings.WorldState.inventoryHeader)
                }
            }
        }
        .listStyle(.plain)
        .overlay {
            if !trader.inventory.isEmpty && filteredInventory.isEmpty && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.searchItems)
        .navigationTitle(trader.displayCharacter)
        .inlineNavigationTitle()
    }
}
