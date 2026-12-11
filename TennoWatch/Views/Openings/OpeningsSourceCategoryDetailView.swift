//
//  OpeningsSourceCategoryDetailView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/16/26.
//

import SwiftUI

struct OpeningsSourceCategoryDetailView: View {
    @State private var viewModel: OpeningsSourceCategoryDetailViewModel

    init(viewModel: OpeningsSourceCategoryDetailViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ThemedList {
            if viewModel.isNodeCategory {
                ForEach(viewModel.nodePlanetSections) { section in
                    Section {
                        ForEach(section.items) { source in
                            MasterySourceView(viewModel: source, nodeDetailStyle: .missionType)
                        }
                    } header: {
                        if let planet = section.planet {
                            SectionHeaderLabel(planet)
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
