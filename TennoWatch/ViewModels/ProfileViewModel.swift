//
//  ProfileViewModel.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 8/24/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class ProfileViewModel {
    // MARK: - Object Properties
    private(set) var profile: Profile?
    private(set) var isLoading = false
    private(set) var savedProfiles: [Profile] = []

    private let profileRepository: ProfileRepository
    let errorManager: ErrorManager

    // MARK: - Computed Properties
    var displayName: String {
        profile.map { name(for: $0) } ?? Strings.Profile.displayNameUnknown
    }
    var accountId: String {
        profile?.accountID.oid ?? ""
    }
    var playerLevel: Int {
        profile?.playerLevel ?? 0
    }
    var intrinsicGroups: [IntrinsicGroup] {
        profile?.intrinsicGroups ?? []
    }
    var syndicateGroups: [SyndicateGroup] {
        profile?.syndicateGroups ?? []
    }
    var syndicatesCount: Int {
        syndicateGroups.reduce(0) { $0 + $1.syndicates.count }
    }
    var itemStats: [ProfileItemStat] {
        profile?.itemStats ?? []
    }
    var missionStats: [MissionStat] {
        profile?.missionStats ?? []
    }
    var accountStatRows: [AccountStatRow] {
        profile?.accountStatRows ?? []
    }
    var totalMissionsCompleted: Int {
        missionStats.reduce(0) { $0 + $1.completes }
    }
    var totalKills: Int {
        itemStats.reduce(0) { $0 + $1.kills }
    }
    var intrinsicsSummaryText: String {
        let allIntrinsics = intrinsicGroups.flatMap(\.intrinsics)
        let earned = allIntrinsics.reduce(0) { $0 + $1.rank }
        let maxRank = allIntrinsics.reduce(0) { $0 + $1.maxRank }
        return "\(earned) / \(maxRank)"
    }

    // MARK: - Init
    init(profileRepository: ProfileRepository, errorManager: ErrorManager) {
        self.profileRepository = profileRepository
        self.errorManager = errorManager
    }

    // MARK: - Functions
    func load() async {
        await perform {
            try await self.restoreSelection()
        }
    }

    func addProfile(playerID: String) async -> Bool {
        let requestedID = playerID.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !requestedID.isEmpty else { return false }
        return await perform {
            self.profile = try await self.profileRepository.getProfile(withPlayerId: requestedID, forceRefresh: false)
        }
    }

    func syncProfile() async {
        guard let profile, !profile.isLocal else { return }
        let selectedID = profile.accountID.oid
        await perform {
            self.profile = try await self.profileRepository.getProfile(withPlayerId: selectedID, forceRefresh: true)
        }
    }

    func selectProfile(_ saved: Profile) async {
        await perform {
            self.profile = try await self.profileRepository.selectProfile(accountID: saved.accountID.oid)
        }
    }

    func createLocalProfile(name: String) async -> Bool {
        let requestedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !requestedName.isEmpty else { return false }
        return await perform {
            self.profile = try await self.profileRepository.createLocalProfile(name: requestedName)
        }
    }

    func deleteProfile(_ saved: Profile) async {
        await perform {
            try await self.profileRepository.deleteProfile(accountID: saved.accountID.oid)
            try await self.restoreSelection()
        }
    }

    func name(for profile: Profile) -> String {
        profile.isLocal && profile.displayName.isEmpty ? Strings.Profile.manualProfile : profile.displayName
    }

    private func restoreSelection() async throws {
        savedProfiles = try await profileRepository.getSavedProfiles()
        let currentAccountID = await profileRepository.currentAccountID
        let selected = savedProfiles.first { $0.accountID.oid == currentAccountID } ?? savedProfiles.first
        if let selected {
            profile = try await profileRepository.selectProfile(accountID: selected.accountID.oid)
        } else {
            profile = try await profileRepository.getProfile()
        }
    }

    @discardableResult
    private func perform(_ action: () async throws -> Void) async -> Bool {
        guard !isLoading else { return false }
        isLoading = true
        defer { isLoading = false }
        do {
            try Task.checkCancellation()
            try await action()
            savedProfiles = try await profileRepository.getSavedProfiles()
            return true
        } catch is CancellationError {
            return false
        } catch let error as URLError where error.code == .cancelled {
            return false
        } catch {
            guard !Task.isCancelled else { return false }
            errorManager.append(error)
            return false
        }
    }
}
