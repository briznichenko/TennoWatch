//
//  OpeningsSourceCategoryDetailView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/16/26.
//

import SwiftUI

struct OpeningsSourceCategoryDetailView: View {
    @State private var viewModel: OpeningsSourceCategoryDetailViewModel
    @State private var expandedPlanets: Set<String> = []

    init(viewModel: OpeningsSourceCategoryDetailViewModel) {
        self.viewModel = viewModel
    }

    private var isSearching: Bool {
        !viewModel.searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func isPlanetExpanded(_ planet: String?) -> Bool {
        guard let planet else { return true }
        return isSearching || expandedPlanets.contains(planet)
    }

    private func togglePlanet(_ planet: String) {
        if expandedPlanets.contains(planet) {
            expandedPlanets.remove(planet)
        } else {
            expandedPlanets.insert(planet)
        }
    }

    var body: some View {
        ThemedList {
            if viewModel.isNodeCategory {
                ForEach(viewModel.nodePlanetSections) { section in
                    let isExpanded = isPlanetExpanded(section.planet)
                    Section {
                        if isExpanded {
                            ForEach(section.items) { source in
                                MasterySourceView(viewModel: source, nodeDetailStyle: .missionType)
                            }
                        }
                    } header: {
                        if let planet = section.planet {
                            CollapsibleSectionHeader(
                                title: planet,
                                count: section.items.count,
                                isExpanded: isExpanded
                            ) {
                                togglePlanet(planet)
                            }
                        }
                    }
                }
            } else {
                ForEach(viewModel.modeFilteredSources) { source in
                    MasterySourceView(viewModel: source)
                }
            }
        }
        .listStyle(.plain)
        .searchable(text: $viewModel.searchText, prompt: viewModel.isStarChartCategory ? Strings.Common.searchNodes : Strings.Common.search)
        .safeAreaInset(edge: .top) {
            if viewModel.isStarChartCategory {
                Picker(Strings.Mastery.starChartMode, selection: $viewModel.starChartMode) {
                    ForEach(StarChartMode.allCases) { mode in
                        Text(mode.title).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                .padding(.horizontal)
                .padding(.vertical, Layout.controlsVerticalPadding)
                .frame(maxWidth: .infinity)
                .background(Color.bg)
            }
        }
        .navigationTitle(viewModel.categoryName.sentenceCased)
        .inlineNavigationTitle()
    }
}

private struct Layout {
    static let controlsVerticalPadding: CGFloat = 8
}
