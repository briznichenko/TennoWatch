//
//  FlashSaleListView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/17/26.
//

import SwiftUI

struct FlashSaleListView: View {
    let flashSales: [FlashSale]

    @State private var searchText = ""

    private var filteredFlashSales: [FlashSale] {
        flashSales.filter { $0.item.matchesSearch(searchText) }
    }

    var body: some View {
        ThemedList {
            ForEach(filteredFlashSales, id: \.stableID) { flashSale in
                FlashSaleRowView(flashSale: flashSale)
            }
        }
        .listStyle(.plain)
        .overlay {
            if filteredFlashSales.isEmpty && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, prompt: Strings.Common.searchItems)
        .navigationTitle(Strings.WorldState.flashSalesHeader)
        .inlineNavigationTitle()
    }
}
