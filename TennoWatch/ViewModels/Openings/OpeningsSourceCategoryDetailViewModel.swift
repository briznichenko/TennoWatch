//
//  OpeningsSourceCategoryDetailViewModel.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 10/4/26.
//

import Observation
import Foundation

@Observable
@MainActor
final class OpeningsSourceCategoryDetailViewModel {
    let categoryName: String
    let sources: [MasterySourceViewModel]
    var searchText = ""
    var starChartMode: StarChartMode

    var filteredSources: [MasterySourceViewModel] {
        sources.filter { $0.searchableText.matchesSearch(searchText) }
    }

    var modeFilteredSources: [MasterySourceViewModel] {
        guard isStarChartCategory else { return filteredSources }
        return filteredSources.filter { $0.starChartMode == starChartMode }
    }

    var isStarChartCategory: Bool {
        isNodeCategory || categoryName == MasterySourceType.junctions.rawValue
    }

    var isNodeCategory: Bool { categoryName == MasterySourceType.nodes.rawValue }

    var nodePlanetSections: [StarChartPlanetSection<MasterySourceViewModel>] {
        StarChartNode.planetSections(from: modeFilteredSources, planet: \.planet)
    }

    init(categoryName: String, sources: [MasterySourceViewModel], searchText: String = "") {
        self.categoryName = categoryName
        self.sources = sources
        self.searchText = searchText
        let matching = sources.filter { $0.searchableText.matchesSearch(searchText) }
        let modes = StarChartMode.allCases.filter { mode in
            matching.contains { $0.starChartMode == mode }
        }
        self.starChartMode = modes.first ?? .base
    }
}
