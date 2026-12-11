//
//  MasterySourceCategoryDetailView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/13/26.
//

import SwiftUI

struct MasterySourceCategoryDetailView: View {
    typealias Filter = MasterySourceCategoryDetailViewModel.Filter
    typealias SortOption = MasterySourceCategoryDetailViewModel.SortOption

    // MARK: - Object Properties
    @State private var viewModel: MasterySourceCategoryDetailViewModel

    // MARK: - Init
    init(viewModel: MasterySourceCategoryDetailViewModel) {
        self.viewModel = viewModel
    }

    // MARK: - Body
    var body: some View {
        ThemedList {
            if viewModel.isNodeCategory {
                ForEach(viewModel.nodePlanetSections) { section in
                    Section {
                        ForEach(section.items, id: \.uniqueName) { item in
                            MasterySourceView(
                                viewModel: .init(source: item, stripsStarChartModeSuffix: true),
                                nodeDetailStyle: .missionType
                            )
                        }
                    } header: {
                        if let planet = section.planet {
                            SectionHeaderLabel(planet)
                        }
                    }
                }
            } else {
                ForEach(viewModel.sortedItems, id: \.uniqueName) { item in
                    MasterySourceView(
                        viewModel: .init(source: item, stripsStarChartModeSuffix: viewModel.isStarChartCategory)
                    )
                }
            }
        }
        .listStyle(.plain)
        .searchable(text: $viewModel.searchText, prompt: viewModel.isStarChartCategory ? Strings.Common.searchNodes : Strings.Common.search)
        .overlay {
            if viewModel.isLoading {
                LotusLoaderView()
            }
        }
        .safeAreaInset(edge: .top) {
            if viewModel.isStarChartCategory || viewModel.availableFilters.count > 1 {
                VStack(spacing: Layout.controlsSpacing) {
                    if viewModel.isStarChartCategory {
                        Picker(Strings.Mastery.starChartMode, selection: $viewModel.starChartMode) {
                            ForEach(StarChartMode.allCases) { mode in
                                Text(mode.title).tag(mode)
                            }
                        }
                        .pickerStyle(.segmented)
                        .labelsHidden()
                    }
                    if viewModel.availableFilters.count > 1 {
                        FilterPills(options: viewModel.availableFilters, title: \.title, selection: $viewModel.filter)
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, Layout.filterVerticalPadding)
                .frame(maxWidth: .infinity)
                .background(Color.bg)
            }
        }
        .navigationTitle(viewModel.categoryName.sentenceCased)
        .inlineNavigationTitle()
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Picker(Strings.Mastery.sortBy, selection: $viewModel.sortOption) {
                        ForEach(SortOption.allCases) { option in
                            Text(option.title).tag(option)
                        }
                    }
                } label: {
                    Image(systemName: "arrow.up.arrow.down")
                        .symbolRenderingMode(.hierarchical)
                }
            }
        }
        .task {
            await viewModel.load()
        }
    }
}

private struct Layout {
    static let filterVerticalPadding: CGFloat = 8
    static let controlsSpacing: CGFloat = 8
}
