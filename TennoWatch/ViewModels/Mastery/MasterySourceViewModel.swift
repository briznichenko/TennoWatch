//
//  MasterySourceViewModel.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/13/26.
//

import Observation
import Foundation

@Observable
@MainActor
final class MasterySourceViewModel: Identifiable {
    typealias State = MasteryItem.MasteryState

    // MARK: - Object Properties
    private let source: MasterySourceModel
    private let stripsStarChartModeSuffix: Bool

    var id: String { source.uniqueName }

    // MARK: - Computed Properties
    var name: String { stripsStarChartModeSuffix ? source.displayName : source.name }
    var uniqueName: String { source.uniqueName }
    var planet: String? { source.planet }
    var missionType: String? { source.missionType }
    var nodeDetails: String? { source.nodeDetails }
    var searchableText: String { source.searchableText }
    var starChartMode: StarChartMode { source.starChartMode }
    var pointsRemaining: Int { source.isMastered == true ? 0 : source.mastery }
    var detailText: String {
        state == .mastered ? Strings.Mastery.itemStateMastered : Strings.Mastery.sourcePointsRemaining(pointsRemaining)
    }

    var iconName: String {
        switch state {
        case .mastered: "checkmark.circle.fill"
        case .partiallyMastered: "circle.lefthalf.filled"
        case .unmastered: "circle.dashed"
        case .unobtainable: "lock.fill"
        }
    }

    var isDimmed: Bool {
        switch state {
        case .mastered, .unobtainable: true
        case .unmastered, .partiallyMastered: false
        }
    }

    var state: State { source.isMastered == true ? .mastered : .unmastered }

    // MARK: - Init
    init(source: MasterySourceModel, stripsStarChartModeSuffix: Bool = false) {
        self.source = source
        self.stripsStarChartModeSuffix = stripsStarChartModeSuffix
    }
}

extension MasterySourceModel {
    var masteryState: MasteryItem.MasteryState {
        isMastered == true ? .mastered : .unmastered
    }
}
