//
//  SyndicateStanding.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 12/13/26.
//

import Foundation

enum SyndicateCategory: Int, CaseIterable, Hashable, Sendable {
    case factions
    case hubs
    case tau
    case other

    var title: String {
        switch self {
        case .factions: Strings.Profile.syndicateCategoryFactions
        case .hubs: Strings.Profile.syndicateCategoryHubs
        case .tau: Strings.Profile.syndicateCategoryTau
        case .other: Strings.Profile.syndicateCategoryOther
        }
    }
}

struct SyndicateStanding: Identifiable, Hashable, Sendable {
    let tag: String
    let name: String
    let category: SyndicateCategory
    let rank: Int?
    let maxRank: Int?
    let currentStanding: Int?
    let rankCap: Int?
    let totalStanding: Int
    let dailyRemaining: Int?
    let dailyCapMax: Int?
    let isNightwave: Bool

    var id: String { tag }

    var isNegative: Bool {
        (rank ?? 0) < 0 || (currentStanding ?? 0) < 0
    }

    var progress: Double {
        if let currentStanding, let rankCap, rankCap > 0 {
            return min(max(Double(currentStanding) / Double(rankCap), 0), 1)
        }
        if let rank, let maxRank, maxRank > 0 {
            return min(max(Double(rank) / Double(maxRank), 0), 1)
        }
        return 0
    }
}

struct SyndicateGroup: Identifiable, Hashable, Sendable {
    let category: SyndicateCategory
    let syndicates: [SyndicateStanding]
    let sharedDailyRemaining: Int?
    let sharedDailyCapMax: Int?

    var id: SyndicateCategory { category }
    var title: String { category.title }
}

extension Profile {
    static func dailyStandingCap(for playerLevel: Int) -> Int {
        16_000 + 500 * max(playerLevel, 0)
    }

    var syndicateGroups: [SyndicateGroup] {
        guard !affiliations.isEmpty else { return [] }

        let capMax = Self.dailyStandingCap(for: playerLevel)
        let latestNightwaveTag = Self.latestNightwaveTag(in: affiliations)

        var grouped: [SyndicateCategory: [(order: Int, item: SyndicateStanding)]] = [:]

        for affiliation in affiliations {
            if Self.isNightwaveTag(affiliation.tag) {
                guard affiliation.tag == latestNightwaveTag else { continue }
                let standingInTier = max(0, affiliation.standing - affiliation.title * 10_000)
                let item = SyndicateStanding(
                    tag: affiliation.tag,
                    name: Strings.WorldState.nightwaveHeader,
                    category: .other,
                    rank: affiliation.title,
                    maxRank: nil,
                    currentStanding: standingInTier,
                    rankCap: 10_000,
                    totalStanding: affiliation.standing,
                    dailyRemaining: nil,
                    dailyCapMax: nil,
                    isNightwave: true
                )
                grouped[.other, default: []].append((order: 2, item: item))
                continue
            }

            if let definition = SyndicateCatalog.definition(for: affiliation.tag) {
                let item = definition.makeStanding(
                    from: affiliation,
                    dailyAffiliations: dailyAffiliations,
                    dailyCapMax: capMax
                )
                grouped[definition.category, default: []].append((order: definition.sortOrder, item: item))
            } else {
                let fallbackName = Self.fallbackDisplayName(for: affiliation.tag)
                let item = SyndicateStanding(
                    tag: affiliation.tag,
                    name: fallbackName,
                    category: .other,
                    rank: affiliation.title,
                    maxRank: nil,
                    currentStanding: nil,
                    rankCap: nil,
                    totalStanding: affiliation.standing,
                    dailyRemaining: nil,
                    dailyCapMax: nil,
                    isNightwave: false
                )
                grouped[.other, default: []].append((order: 1_000, item: item))
            }
        }

        let sharedFactionsDaily = dailyAffiliations["DailyAffiliation"]

        return SyndicateCategory.allCases.compactMap { category in
            guard let entries = grouped[category], !entries.isEmpty else { return nil }
            let sorted = entries
                .sorted { lhs, rhs in
                    lhs.order == rhs.order ? lhs.item.name < rhs.item.name : lhs.order < rhs.order
                }
                .map(\.item)
            return SyndicateGroup(
                category: category,
                syndicates: sorted,
                sharedDailyRemaining: category == .factions ? sharedFactionsDaily : nil,
                sharedDailyCapMax: category == .factions && sharedFactionsDaily != nil ? max(capMax, sharedFactionsDaily ?? 0) : nil
            )
        }
    }

    private static func isNightwaveTag(_ tag: String) -> Bool {
        tag.hasPrefix("RadioLegion")
    }

    private static func latestNightwaveTag(in affiliations: [Affiliation]) -> String? {
        affiliations
            .filter { isNightwaveTag($0.tag) }
            .max { nightwaveOrder(for: $0.tag) < nightwaveOrder(for: $1.tag) }?
            .tag
    }

    private static func nightwaveOrder(for tag: String) -> (Int, Int) {
        if tag.hasPrefix("RadioLegionIntermission") {
            let trimmed = tag
                .replacingOccurrences(of: "RadioLegionIntermission", with: "")
                .replacingOccurrences(of: "Syndicate", with: "")
            return (1, Int(trimmed) ?? 1)
        }
        let trimmed = tag
            .replacingOccurrences(of: "RadioLegion", with: "")
            .replacingOccurrences(of: "Syndicate", with: "")
        return (0, Int(trimmed) ?? 1)
    }

    private static func fallbackDisplayName(for tag: String) -> String {
        let base = tag.hasSuffix("Syndicate") ? String(tag.dropLast("Syndicate".count)) : tag
        return base.spacedByCamelCase
    }
}

private enum StandingScale: Sendable {
    case standard(maxRank: Int)
    case rankOnly(maxRank: Int)
    case rankless(cap: Int)
    case operationalSupply
}

private struct SyndicateDefinition: Sendable {
    let tag: String
    let name: String
    let category: SyndicateCategory
    let sortOrder: Int
    let scale: StandingScale
    let dailyKey: String?

    func makeStanding(
        from affiliation: Affiliation,
        dailyAffiliations: [String: Int],
        dailyCapMax: Int
    ) -> SyndicateStanding {
        let dailyRemaining = dailyKey.flatMap { dailyAffiliations[$0] }
        let effectiveDailyMax = dailyRemaining.map { max(dailyCapMax, $0) }

        switch scale {
        case .standard(let maxRank):
            let (current, cap) = Self.standardStanding(total: affiliation.standing, rank: affiliation.title)
            return SyndicateStanding(
                tag: affiliation.tag,
                name: name,
                category: category,
                rank: affiliation.title,
                maxRank: maxRank,
                currentStanding: current,
                rankCap: cap,
                totalStanding: affiliation.standing,
                dailyRemaining: dailyRemaining,
                dailyCapMax: effectiveDailyMax,
                isNightwave: false
            )

        case .rankOnly(let maxRank):
            return SyndicateStanding(
                tag: affiliation.tag,
                name: name,
                category: category,
                rank: affiliation.title,
                maxRank: maxRank,
                currentStanding: nil,
                rankCap: nil,
                totalStanding: affiliation.standing,
                dailyRemaining: nil,
                dailyCapMax: nil,
                isNightwave: false
            )

        case .rankless(let cap):
            return SyndicateStanding(
                tag: affiliation.tag,
                name: name,
                category: category,
                rank: nil,
                maxRank: nil,
                currentStanding: affiliation.standing,
                rankCap: cap,
                totalStanding: affiliation.standing,
                dailyRemaining: dailyRemaining,
                dailyCapMax: effectiveDailyMax,
                isNightwave: false
            )

        case .operationalSupply:
            let (current, cap) = Self.operationalSupplyStanding(total: affiliation.standing, rank: affiliation.title)
            return SyndicateStanding(
                tag: affiliation.tag,
                name: name,
                category: category,
                rank: affiliation.title,
                maxRank: 3,
                currentStanding: current,
                rankCap: cap,
                totalStanding: affiliation.standing,
                dailyRemaining: nil,
                dailyCapMax: nil,
                isNightwave: false
            )
        }
    }

    private static func standardStanding(total: Int, rank: Int) -> (current: Int, cap: Int) {
        switch rank {
        case -2: (total - (-27_000), -44_000)
        case -1: (total - (-5_000), -22_000)
        case 0: total < 0 ? (total, -5_000) : (total, 5_000)
        case 1: (total - 5_000, 22_000)
        case 2: (total - 27_000, 44_000)
        case 3: (total - 71_000, 70_000)
        case 4: (total - 141_000, 99_000)
        case 5: (total - 240_000, 132_000)
        default: (total, 0)
        }
    }

    private static func operationalSupplyStanding(total: Int, rank: Int) -> (current: Int, cap: Int) {
        switch rank {
        case 0: (total, 1_000)
        case 1: (total - 1_000, 2_000)
        case 2: (total - 3_000, 3_000)
        case 3: (total - 6_000, 494_000)
        default: (total, 0)
        }
    }
}

private enum SyndicateCatalog {
    private static let definitions: [String: SyndicateDefinition] = Dictionary(
        uniqueKeysWithValues: all.map { ($0.tag, $0) }
    )

    static func definition(for tag: String) -> SyndicateDefinition? {
        definitions[tag]
    }

    private static let all: [SyndicateDefinition] = [
        // Core 6 Faction Syndicates (share DailyAffiliation on the group header)
        .init(tag: "SteelMeridianSyndicate", name: "Steel Meridian", category: .factions, sortOrder: 0, scale: .standard(maxRank: 5), dailyKey: nil),
        .init(tag: "ArbitersSyndicate", name: "Arbiters of Hexis", category: .factions, sortOrder: 1, scale: .standard(maxRank: 5), dailyKey: nil),
        .init(tag: "CephalonSudaSyndicate", name: "Cephalon Suda", category: .factions, sortOrder: 2, scale: .standard(maxRank: 5), dailyKey: nil),
        .init(tag: "PerrinSyndicate", name: "The Perrin Sequence", category: .factions, sortOrder: 3, scale: .standard(maxRank: 5), dailyKey: nil),
        .init(tag: "RedVeilSyndicate", name: "Red Veil", category: .factions, sortOrder: 4, scale: .standard(maxRank: 5), dailyKey: nil),
        .init(tag: "NewLokaSyndicate", name: "New Loka", category: .factions, sortOrder: 5, scale: .standard(maxRank: 5), dailyKey: nil),

        // Open World & Hub Syndicates
        .init(tag: "CetusSyndicate", name: "Ostron", category: .hubs, sortOrder: 0, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationCetus"),
        .init(tag: "QuillsSyndicate", name: "The Quills", category: .hubs, sortOrder: 1, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationQuills"),
        .init(tag: "SolarisSyndicate", name: "Solaris United", category: .hubs, sortOrder: 2, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationSolaris"),
        .init(tag: "VoxSyndicate", name: "Vox Solaris", category: .hubs, sortOrder: 3, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationVox"),
        .init(tag: "VentKidsSyndicate", name: "Ventkids", category: .hubs, sortOrder: 4, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationVentkids"),
        .init(tag: "EntratiSyndicate", name: "Entrati", category: .hubs, sortOrder: 5, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationEntrati"),
        .init(tag: "NecraloidSyndicate", name: "Necraloid", category: .hubs, sortOrder: 6, scale: .standard(maxRank: 3), dailyKey: "DailyAffiliationNecraloid"),
        .init(tag: "ZarimanSyndicate", name: "The Holdfasts", category: .hubs, sortOrder: 7, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationZariman"),
        .init(tag: "EntratiLabSyndicate", name: "Cavia", category: .hubs, sortOrder: 8, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationCavia"),
        .init(tag: "HexSyndicate", name: "The Hex", category: .hubs, sortOrder: 9, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationHex"),
        .init(tag: "KahlSyndicate", name: "Kahl's Garrison", category: .hubs, sortOrder: 10, scale: .rankOnly(maxRank: 5), dailyKey: nil),
        .init(tag: "NightcapJournalSyndicate", name: "Nightcap", category: .hubs, sortOrder: 11, scale: .rankOnly(maxRank: 5), dailyKey: nil),

        // Tau Syndicates
        .init(tag: "TauFornaxSyndicate", name: "Fornax Alliance", category: .tau, sortOrder: 0, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationTaufornax"),
        .init(tag: "HighMoonSyndicate", name: "Cleaving Glaive", category: .tau, sortOrder: 1, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationGlaive"),

        // Neutral & Events
        .init(tag: "LibrarySyndicate", name: "Cephalon Simaris", category: .other, sortOrder: 0, scale: .rankless(cap: 125_000), dailyKey: "DailyAffiliationLibrary"),
        .init(tag: "ConclaveSyndicate", name: "Conclave", category: .other, sortOrder: 1, scale: .standard(maxRank: 5), dailyKey: "DailyAffiliationPvp"),
        .init(tag: "EventSyndicate", name: "Operational Supply", category: .other, sortOrder: 3, scale: .operationalSupply, dailyKey: nil)
    ]
}
