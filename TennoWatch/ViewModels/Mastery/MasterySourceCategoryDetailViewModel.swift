//
//  MasterySourceCategoryDetailViewModel.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/16/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class MasterySourceCategoryDetailViewModel {
    typealias Filter = MasteryCategoryDetailViewModel.Filter
    typealias SortOption = MasteryCategoryDetailViewModel.SortOption

    // MARK: - Object Properties
    let categoryName: String
    private let catalogRepository: CatalogRepository
    private let errorManager: ErrorManager

    private(set) var category: MasteryCategoryModel?
    private(set) var isLoading = false

    var searchText = ""
    var filter: Filter = .missing
    var sortOption: SortOption = .name
    var starChartMode: StarChartMode = .base {
        didSet { reconcileFilter() }
    }

    // MARK: - Computed Properties
    private var masterySources: [MasterySourceModel] {
        (category?.sources ?? []).filter { $0.mastery > 0 }
    }

    private var modeFilteredSources: [MasterySourceModel] {
        guard isStarChartCategory else { return masterySources }
        return masterySources.filter { $0.starChartMode == starChartMode }
    }

    var availableFilters: [Filter] {
        let sources = modeFilteredSources
        return Filter.allCases.filter { filter in
            sources.contains { filter.matches($0.masteryState) }
        }
    }

    var sortedItems: [MasterySourceModel] {
        let filtered = modeFilteredSources.filter {
            filter.matches($0.masteryState) && $0.searchableText.matchesSearch(searchText)
        }
        switch sortOption {
        case .name: return filtered.sorted { $0.displayName < $1.displayName }
        case .pointsRemaining:
            return filtered.sorted {
                let lhs = $0.isMastered == true ? 0 : $0.mastery
                let rhs = $1.isMastered == true ? 0 : $1.mastery
                return lhs == rhs ? $0.displayName < $1.displayName : lhs > rhs
            }
        }
    }

    var isNodeCategory: Bool {
        categoryName == MasterySourceType.nodes.rawValue
    }

    var isStarChartCategory: Bool {
        isNodeCategory || categoryName == MasterySourceType.junctions.rawValue
    }

    var nodePlanetSections: [StarChartPlanetSection<MasterySourceModel>] {
        let sections = StarChartNode.planetSections(from: sortedItems, planet: \.planet)
        switch sortOption {
        case .name:
            return sections
        case .pointsRemaining:
            return sections.sorted { lhs, rhs in
                let lhsPoints = lhs.items.reduce(0) { $0 + ($1.isMastered == true ? 0 : $1.mastery) }
                let rhsPoints = rhs.items.reduce(0) { $0 + ($1.isMastered == true ? 0 : $1.mastery) }
                if lhsPoints != rhsPoints { return lhsPoints > rhsPoints }
                guard let lhsPlanet = lhs.planet else { return false }
                guard let rhsPlanet = rhs.planet else { return true }
                return lhsPlanet.localizedStandardCompare(rhsPlanet) == .orderedAscending
            }
        }
    }

    // MARK: - Init
    init(categoryName: String, catalogRepository: CatalogRepository, errorManager: ErrorManager) {
        self.categoryName = categoryName
        self.catalogRepository = catalogRepository
        self.errorManager = errorManager
    }

    // MARK: - Functions
    func load() async {
        guard category == nil else { return }
        isLoading = true
        defer { isLoading = false }
        do {
            category = try await catalogRepository.getMasterySources(named: .init(rawValue: categoryName))
            reconcileFilter()
        } catch {
            errorManager.append(error)
        }
    }

    // MARK: - Helper Functions
    private func reconcileFilter() {
        if !availableFilters.contains(filter), let firstFilter = availableFilters.first {
            filter = firstFilter
        }
    }
}
