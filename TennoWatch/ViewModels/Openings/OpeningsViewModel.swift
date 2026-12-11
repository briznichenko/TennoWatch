//
//  OpeningsViewModel.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/15/26.
//

import Foundation
import Observation

struct OpeningsItemCategorySummary: Identifiable, Hashable {
    let category: CatalogItemModel.Category
    let count: Int

    var id: CatalogItemModel.Category { category }
    var countText: String { "\(count)" }
}

struct OpeningsSourceCategorySummary: Identifiable, Hashable {
    let name: String
    let count: Int

    var id: String { name }
    var countText: String { "\(count)" }
}

@Observable
@MainActor
final class OpeningsViewModel {
    // MARK: - Object Properties
    private let profileRepository: ProfileRepository
    private let catalogRepository: CatalogRepository
    private let worldStateRepository: WorldStateRepository
    private let matchingService: OpeningsMatchingService
    let errorManager: ErrorManager

    private(set) var catalog: MasteryCatalog?
    private(set) var worldState: WorldState?
    private(set) var isLoading = false
    var searchText = ""

    // MARK: - Computed Properties
    var isSearching: Bool { !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

    private var unmasteredItems: [MasteryItem] {
        (catalog?.items.flatMap(\.masteryItems) ?? []).filter { $0.obtainable && !$0.isMastered }
    }

    private var matchedOpenings: [TimeSensitiveOpening] {
        guard let worldState else { return [] }
        return matchingService.timeSensitiveOpenings(for: unmasteredItems, in: worldState)
    }

    private var permanentMasteryItems: [MasteryItem] {
        let timeSensitiveIDs = Set(matchedOpenings.map(\.id))
        return unmasteredItems.filter { !timeSensitiveIDs.contains($0.catalogItemModel.uniqueName) }
    }

    /// Non-item sources grouped by their source category name, keeping only
    /// categories that still have an unmastered source left.
    private var permanentSourceGroups: [(name: String, sources: [MasterySourceModel])] {
        (catalog?.nonItemSources ?? []).compactMap { category in
            let unmastered = category.sources.filter { $0.mastery > 0 && $0.isMastered != true }
            return unmastered.isEmpty ? nil : (category.name, unmastered)
        }
    }

    var timeSensitiveOpenings: [TimeSensitiveOpeningViewModel] {
        matchedOpenings
            .filter { $0.item.catalogItemModel.name.matchesSearch(searchText) || $0.item.catalogItemModel.uniqueName.matchesSearch(searchText) }
            .sorted { $0.item.catalogItemModel.name < $1.item.catalogItemModel.name }
            .map { TimeSensitiveOpeningViewModel(opening: $0) }
    }

    var permanentItemCategories: [OpeningsItemCategorySummary] {
        Dictionary(grouping: permanentMasteryItems.filter {
            $0.catalogItemModel.name.matchesSearch(searchText) || $0.catalogItemModel.uniqueName.matchesSearch(searchText)
        }, by: \.catalogItemModel.category)
            .map { OpeningsItemCategorySummary(category: $0.key, count: $0.value.count) }
            .sorted { $0.category.displayName < $1.category.displayName }
    }

    var permanentSourceCategories: [OpeningsSourceCategorySummary] {
        permanentSourceGroups
            .compactMap { group in
                let matching = group.sources.filter { $0.searchableText.matchesSearch(searchText) }
                return matching.isEmpty ? nil : OpeningsSourceCategorySummary(name: group.name, count: matching.count)
            }
            .sorted { $0.name < $1.name }
    }

    // MARK: - Init
    init(
        profileRepository: ProfileRepository,
        catalogRepository: CatalogRepository,
        worldStateRepository: WorldStateRepository,
        matchingService: OpeningsMatchingService = DefaultOpeningsMatchingService(),
        errorManager: ErrorManager
    ) {
        self.profileRepository = profileRepository
        self.catalogRepository = catalogRepository
        self.worldStateRepository = worldStateRepository
        self.matchingService = matchingService
        self.errorManager = errorManager
    }

    // MARK: - Functions
    func fetchOpenings(forceRefresh: Bool = false) async {
        if forceRefresh { await worldStateRepository.clearCache() }
        isLoading = true
        defer { isLoading = false }

        async let fetchedCatalog = fetchCatalog()
        async let fetchedWorldState = fetchWorldState()
        let result = await (fetchedCatalog, fetchedWorldState)
        guard !Task.isCancelled else { return }
        catalog = result.0
        worldState = result.1
    }

    func makeItemCategoryDetailViewModel(for category: CatalogItemModel.Category) -> OpeningsItemCategoryDetailViewModel {
        .init(
            categoryTitle: category.displayName.sentenceCased,
            items: permanentItems(in: category),
            searchText: searchText,
            reloadItems: { [weak self] in
                guard let self else { return [] }
                self.catalog = await self.fetchCatalog()
                return self.permanentItems(in: category)
            }
        )
    }

    func permanentItems(in category: CatalogItemModel.Category) -> [MasteryItemViewModel] {
        permanentMasteryItems
            .filter { $0.catalogItemModel.category == category }
            .sorted { $0.catalogItemModel.name < $1.catalogItemModel.name }
            .map { MasteryItemViewModel(item: $0) }
    }

    func permanentSources(in categoryName: String) -> [MasterySourceViewModel] {
        let isStarChart = categoryName == MasterySourceType.nodes.rawValue
            || categoryName == MasterySourceType.junctions.rawValue
        return (permanentSourceGroups.first { $0.name == categoryName }?.sources ?? [])
            .sorted { $0.displayName < $1.displayName }
            .map { MasterySourceViewModel(source: $0, stripsStarChartModeSuffix: isStarChart) }
    }

    // MARK: - Helper Functions
    private func fetchCatalog() async -> MasteryCatalog? {
        do {
            _ = try await profileRepository.getProfile()
            return try await catalogRepository.getMasteryCatalog()
        } catch {
            if !Task.isCancelled && !(error is CancellationError) {
                errorManager.append(error)
            }
            return nil
        }
    }

    private func fetchWorldState() async -> WorldState? {
        do {
            return try await worldStateRepository.getWorldState()
        } catch {
            if !Task.isCancelled && !(error is CancellationError) {
                errorManager.append(error)
            }
            return nil
        }
    }
}
