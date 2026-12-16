//
//  WorldStateGridView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/15/26.
//

import SwiftUI

struct WorldStateGridView: View {
    // MARK: - Object Properties
    let viewModel: WorldStateViewModel
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Layout.groupSpacing) {
                voidTraderCard
                eventsCard
                liveSection
                activitiesSection
                tradersSection
            }
            .frame(maxWidth: DashboardLayout.maximumContentWidth)
            .padding(DashboardLayout.contentPadding)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
        .background(Color.bg)
    }

    private var columns: [GridItem] {
        dynamicTypeSize.isAccessibilitySize ? [GridItem(.flexible())] : AppPresentation.worldStateColumns
    }

    private var hasLiveContent: Bool {
        !viewModel.cycles.isEmpty || !viewModel.invasions.isEmpty || !viewModel.fissures.isEmpty || !viewModel.alerts.isEmpty
    }

    private var hasActivitiesContent: Bool {
        viewModel.worldState?.sortie != nil
            || viewModel.worldState?.archonHunt != nil
            || viewModel.worldState?.nightwave != nil
            || !viewModel.archimedeas.isEmpty
            || viewModel.calendar != nil
    }

    private var hasTradersContent: Bool {
        viewModel.vaultTrader != nil
            || viewModel.steelPath != nil
            || !viewModel.flashSales.isEmpty
            || (viewModel.primeReleaseDataUpdatedAt != nil && !viewModel.primeReleaseCandidates.isEmpty)
    }

    // MARK: - Sections
    @ViewBuilder
    private var liveSection: some View {
        if hasLiveContent {
            VStack(alignment: .leading, spacing: DashboardLayout.sectionSpacing) {
                DashboardSectionHeader(title: Strings.WorldState.liveSectionHeader, icon: "bolt.fill")
                cyclesCard
                if !viewModel.invasions.isEmpty || !viewModel.fissures.isEmpty || !viewModel.alerts.isEmpty {
                    LazyVGrid(columns: columns, spacing: DashboardLayout.gridSpacing) {
                        invasionsCard
                        fissuresCard
                        alertsCard
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var activitiesSection: some View {
        if hasActivitiesContent {
            VStack(alignment: .leading, spacing: DashboardLayout.sectionSpacing) {
                DashboardSectionHeader(title: Strings.WorldState.activitiesSectionHeader, icon: "calendar.badge.clock")
                LazyVGrid(columns: columns, spacing: DashboardLayout.gridSpacing) {
                    sortieCard
                    archonHuntCard
                    nightwaveCard
                    archimedeaCard
                    calendarCard
                }
            }
        }
    }

    @ViewBuilder
    private var tradersSection: some View {
        if hasTradersContent {
            VStack(alignment: .leading, spacing: DashboardLayout.sectionSpacing) {
                DashboardSectionHeader(title: Strings.WorldState.tradersSectionHeader, icon: "bag.fill")
                LazyVGrid(columns: columns, spacing: DashboardLayout.gridSpacing) {
                    vaultTraderCard
                    steelPathCard
                    flashSalesCard
                    primeReleasesCard
                }
            }
        }
    }

    // MARK: - Cards
    @ViewBuilder
    private var primeReleasesCard: some View {
        if let updatedAt = viewModel.primeReleaseDataUpdatedAt, !viewModel.primeReleaseCandidates.isEmpty {
            NavigationLink {
                PrimeReleaseListView(candidates: viewModel.primeReleaseCandidates, updatedAt: updatedAt)
            } label: {
                CardView(icon: "sparkles", title: Strings.WorldState.primeReleasesHeader) {
                    Text(viewModel.primeReleaseCandidates.map { $0.name + " Prime" }.joined(separator: ", "))
                        .lineLimit(Layout.summaryLineLimit)
                }
            }
        }
    }

    private var eventsCard: some View {
        TimelineView(.periodic(from: .now, by: CountdownRefreshInterval.minute)) { context in
            let events = viewModel.activeEvents(at: context.date)
            if !events.isEmpty {
                WorldStateEventsCard(events: events)
            }
        }
    }

    @ViewBuilder
    private var cyclesCard: some View {
        if !viewModel.cycles.isEmpty {
            NavigationLink {
                CycleListView(cycles: viewModel.cycles)
            } label: {
                WorldStateCyclesCard(cycles: viewModel.cycles)
            }
        }
    }

    @ViewBuilder
    private var invasionsCard: some View {
        if !viewModel.invasions.isEmpty {
            NavigationLink {
                InvasionListView(groups: viewModel.invasionsByPlanet)
            } label: {
                CardView(icon: "flame.fill", title: Strings.WorldState.invasionsHeader) {
                    Text(Strings.WorldState.activeCount(viewModel.invasions.count))
                }
            }
        }
    }

    @ViewBuilder
    private var fissuresCard: some View {
        if !viewModel.fissures.isEmpty {
            NavigationLink {
                FissureListView(groups: viewModel.fissuresByStarChart)
            } label: {
                CardView(icon: "tornado", title: Strings.WorldState.fissuresHeader) {
                    Text(Strings.WorldState.activeCount(viewModel.fissures.count))
                }
            }
        }
    }

    @ViewBuilder
    private var sortieCard: some View {
        if let sortie = viewModel.worldState?.sortie {
            NavigationLink {
                SortieDetailView(title: Strings.WorldState.sortieHeader, sortie: sortie)
            } label: {
                CardView(icon: "star.circle.fill", title: Strings.WorldState.sortieHeader) {
                    Text(sortie.boss)
                }
            }
        }
    }

    @ViewBuilder
    private var archonHuntCard: some View {
        if let archonHunt = viewModel.worldState?.archonHunt {
            NavigationLink {
                SortieDetailView(title: Strings.WorldState.archonHuntHeader, sortie: archonHunt)
            } label: {
                CardView(icon: "shield.righthalf.filled", title: Strings.WorldState.archonHuntHeader) {
                    Text(archonHunt.boss)
                }
            }
        }
    }

    @ViewBuilder
    private var nightwaveCard: some View {
        if let nightwave = viewModel.worldState?.nightwave {
            NavigationLink {
                NightwaveListView(nightwave: nightwave)
            } label: {
                CardView(icon: "dot.radiowaves.left.and.right", title: Strings.WorldState.nightwaveHeader) {
                    Text(Strings.WorldState.nightwaveChallengesCount(nightwave.activeChallenges.count))
                }
            }
        }
    }

    @ViewBuilder
    private var voidTraderCard: some View {
        if let voidTrader = viewModel.worldState?.voidTrader {
            NavigationLink {
                TraderInventoryListView(trader: voidTrader)
            } label: {
                WorldStateTraderCard(trader: voidTrader)
            }
        }
    }

    @ViewBuilder
    private var vaultTraderCard: some View {
        if let vaultTrader = viewModel.vaultTrader {
            NavigationLink {
                TraderInventoryListView(trader: vaultTrader)
            } label: {
                CardView(icon: "lock.fill", title: Strings.WorldState.vaultTraderHeader) {
                    LiveCountdownText(date: vaultTrader.expiry, showsSeconds: false)
                }
            }
        }
    }

    @ViewBuilder
    private var steelPathCard: some View {
        if let steelPath = viewModel.steelPath {
            NavigationLink {
                SteelPathDetailView(steelPath: steelPath)
            } label: {
                CardView(icon: "graduationcap.fill", title: Strings.WorldState.steelPathHeader) {
                    LiveCountdownText(date: steelPath.expiry, showsSeconds: false)
                }
            }
        }
    }

    @ViewBuilder
    private var alertsCard: some View {
        if !viewModel.alerts.isEmpty {
            NavigationLink {
                AlertListView(alerts: viewModel.alerts)
            } label: {
                CardView(icon: "bell.fill", title: Strings.WorldState.alertsHeader) {
                    Text(Strings.WorldState.activeCount(viewModel.alerts.count))
                }
            }
        }
    }

    @ViewBuilder
    private var archimedeaCard: some View {
        if !viewModel.archimedeas.isEmpty {
            NavigationLink {
                ArchimedeaListView(archimedeas: viewModel.archimedeas)
            } label: {
                CardView(icon: "atom", title: Strings.WorldState.archimedeaHeader) {
                    Text(Strings.WorldState.activeCount(viewModel.archimedeas.count))
                }
            }
        }
    }

    @ViewBuilder
    private var calendarCard: some View {
        if let calendar = viewModel.calendar {
            NavigationLink {
                CalendarDetailView(calendar: calendar)
            } label: {
                CardView(icon: "calendar", title: Strings.WorldState.calendarHeader) {
                    Text(calendar.season)
                }
            }
        }
    }

    @ViewBuilder
    private var flashSalesCard: some View {
        if !viewModel.flashSales.isEmpty {
            NavigationLink {
                FlashSaleListView(flashSales: viewModel.flashSales)
            } label: {
                CardView(icon: "tag.fill", title: Strings.WorldState.flashSalesHeader) {
                    Text(Strings.WorldState.activeCount(viewModel.flashSales.count))
                }
            }
        }
    }
}

private struct Layout {
    static let groupSpacing: CGFloat = 20
    static let summaryLineLimit = 2
}
