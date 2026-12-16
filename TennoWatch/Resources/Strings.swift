//
//  Strings.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/14/26.
//

import Foundation

struct Strings {
    private init() {}

    private static var currentBundle: Bundle {
        guard
            let locale = AppLanguage.current.locale,
            let path = Bundle.main.path(forResource: locale.identifier, ofType: "lproj"),
            let bundle = Bundle(path: path)
        else {
            return .main
        }
        return bundle
    }

    fileprivate static func string(_ key: String, _ defaultValue: String) -> String {
        currentBundle.localizedString(forKey: key, value: defaultValue, table: "Localizable")
    }

    struct Errors {
        private init() {}
        static var invalidURL: String { Strings.string("error_invalid_url_key", "This link could not be opened. Please check it and try again.") }
        static var invalidResponse: String { Strings.string("error_invalid_response_key", "The service returned an unexpected response. Please try again later.") }
        static var decoding: String { Strings.string("error_decoding_key", "The received data could not be read. Please try again later.") }
        static var profileNotFound: String { Strings.string("error_profile_not_found_key", "This saved profile could not be found. Please select another profile or add it again.") }
        static var playerNotFound: String { Strings.string("error_player_not_found_key", "No profile was found for this player ID. Check the ID and try again.") }
        static var catalogFile: String { Strings.string("error_catalog_file_key", "The bundled catalog could not be found. Please update or reinstall TennoWatch.") }
        static var catalogUnavailable: String { Strings.string("error_catalog_unavailable_key", "The catalog is not available yet. Please refresh the catalog in Settings and try again.") }
        static var catalogCategory: String { Strings.string("error_catalog_category_key", "This catalog category is unavailable. Please refresh the catalog in Settings and try again.") }
        static var notificationPermission: String { Strings.string("error_notification_permission_key", "Notifications are disabled for TennoWatch. Allow notifications in system Settings to enable reminders.") }
        static var notificationAuthorization: String { Strings.string("error_notification_authorization_key", "Could not request notification permission. Please try again or check notification settings for TennoWatch.") }
        static var notificationScheduling: String { Strings.string("error_notification_scheduling_key", "Could not schedule the reminder. Please check notification settings for TennoWatch and try again.") }
        static var cacheConfiguration: String { Strings.string("error_cache_configuration_key", "Could not clear the cache because the app configuration is incomplete. Please restart or update TennoWatch.") }
        static var databaseStartup: String { Strings.string("error_database_startup_key", "TennoWatch could not open your local data. Please restart the app and try again.") }
        static var startupTitle: String { Strings.string("error_startup_title_key", "Could not open TennoWatch") }
        static var badRequest: String { Strings.string("error_bad_request_key", "The service could not process this request. Please try again later.") }
        static var unauthorized: String { Strings.string("error_unauthorized_key", "The service could not authorize this request. Please try again later.") }
        static var forbidden: String { Strings.string("error_forbidden_key", "The service is not allowing access to this data. Please try again later.") }
        static var notFound: String { Strings.string("error_not_found_key", "The requested data could not be found. Please refresh and try again.") }
        static var conflict: String { Strings.string("error_conflict_key", "The data has changed. Please refresh and try again.") }
        static var requestTimeout: String { Strings.string("error_request_timeout_key", "The request took too long. Please try again.") }
        static var rateLimited: String { Strings.string("error_rate_limited_key", "Too many requests. Please wait a moment and try again.") }
        static var serviceUnavailable: String { Strings.string("error_service_unavailable_key", "The service is temporarily unavailable. Please try again later.") }
        static var httpFailure: String { Strings.string("error_http_failure_key", "The service could not complete this request. Please try again later.") }
        static var offline: String { Strings.string("error_offline_key", "You appear to be offline. Check your internet connection and try again.") }
        static var connectionLost: String { Strings.string("error_connection_lost_key", "The connection was interrupted. Check your internet connection and try again.") }
        static var unreachable: String { Strings.string("error_unreachable_key", "Could not connect to the service. Check your internet connection and try again later.") }
        static var secureConnection: String { Strings.string("error_secure_connection_key", "A secure connection could not be established. Please try again later.") }
        static var database: String { Strings.string("error_database_key", "Could not read or save your local data. Please restart TennoWatch and try again.") }
    }

    struct Main {
        private init() {}
        static var refresh: String { Strings.string("main_refresh_key", "Refresh") }
        static var tabWorldState: String { Strings.string("main_tab_world_state_key", "World state") }
        static var tabMastery: String { Strings.string("main_tab_mastery_key", "Mastery") }
        static var tabOpenings: String { Strings.string("main_tab_openings_key", "Openings") }
        static var tabProfile: String { Strings.string("main_tab_profile_key", "Profile") }
    }

    struct MenuBar {
        private init() {}
        static var openApp: String { Strings.string("menu_bar_open_app_key", "Open TennoWatch") }
        static var quit: String { Strings.string("menu_bar_quit_key", "Quit TennoWatch") }
    }

    struct WorldState {
        private init() {}
        static var title: String { Strings.string("world_state_title_key", "World state") }
        static var primeReleasesHeader: String { Strings.string("world_state_prime_releases_header_key", "Potential Prime releases") }
        static var primeReleasesExplanation: String {
            Strings.string("world_state_prime_releases_explanation_key", "Oldest frames without a Prime, ordered by original release. Predictions only; release order can change. No dates confirmed.")
        }

        static func originalFrameRelease(_ date: String) -> String {
            String(format: Strings.string("world_state_original_frame_release_format_key", "Original frame released %@"), date)
        }

        static func primeReleaseDataUpdated(_ date: String) -> String {
            String(format: Strings.string("world_state_prime_release_data_updated_format_key", "WFCD release data · Updated %@"), date)
        }

        static var cyclesHeader: String { Strings.string("world_state_cycles_header_key", "Cycles") }
        static var invasionsHeader: String { Strings.string("world_state_invasions_header_key", "Invasions") }
        static var fissuresHeader: String { Strings.string("world_state_fissures_header_key", "Fissures") }
        static var normalStarChart: String { Strings.string("world_state_normal_star_chart_key", "Normal") }
        static var railjackStarChart: String { Strings.string("world_state_railjack_star_chart_key", "Railjack") }
        static var sortieHeader: String { Strings.string("world_state_sortie_header_key", "Sortie") }
        static var archonHuntHeader: String { Strings.string("world_state_archon_hunt_header_key", "Archon hunt") }
        static var archonHuntRewardCrimson: String { Strings.string("world_state_archon_hunt_reward_crimson_key", "Crimson Archon Shard") }
        static var archonHuntRewardAmber: String { Strings.string("world_state_archon_hunt_reward_amber_key", "Amber Archon Shard") }
        static var archonHuntRewardAzure: String { Strings.string("world_state_archon_hunt_reward_azure_key", "Azure Archon Shard") }
        static var nightwaveHeader: String { Strings.string("world_state_nightwave_header_key", "Nightwave") }
        static var voidTraderHeader: String { Strings.string("world_state_void_trader_header_key", "Void trader") }
        static var voidTraderArrival: String { Strings.string("world_state_void_trader_arrival_key", "Arrival:") }
        static var voidTraderDeparture: String { Strings.string("world_state_void_trader_departure_key", "Departure:") }
        static var vaultTraderHeader: String { Strings.string("world_state_vault_trader_header_key", "Prime vault") }
        static var steelPathHeader: String { Strings.string("world_state_steel_path_header_key", "Steel path") }
        static var alertsHeader: String { Strings.string("world_state_alerts_header_key", "Alerts") }
        static var eventsHeader: String { Strings.string("world_state_events_header_key", "Events") }
        static var communityProgress: String { Strings.string("world_state_community_progress_key", "Community progress") }
        static var archimedeaHeader: String { Strings.string("world_state_archimedea_header_key", "Archimedea") }
        static var flashSalesHeader: String { Strings.string("world_state_flash_sales_header_key", "Flash sales") }
        static var calendarHeader: String { Strings.string("world_state_calendar_header_key", "Calendar") }
        static var expiresIn: String { Strings.string("world_state_expires_in_key", "Expires in") }
        static var inventoryHeader: String { Strings.string("world_state_inventory_header_key", "Inventory") }
        static var currentRewardHeader: String { Strings.string("world_state_current_reward_header_key", "Current reward") }
        static var rotationHeader: String { Strings.string("world_state_rotation_header_key", "Rotation") }
        static var evergreensHeader: String { Strings.string("world_state_evergreens_header_key", "Evergreens") }
        static var incursionHeader: String { Strings.string("world_state_incursion_header_key", "Incursion") }
        static var noActiveIncursion: String { Strings.string("world_state_no_active_incursion_key", "No active incursion") }
        static var cetusCycle: String { Strings.string("world_state_cetus_cycle_key", "Cetus") }
        static var vallisCycle: String { Strings.string("world_state_vallis_cycle_key", "Orb Vallis") }
        static var cambionCycle: String { Strings.string("world_state_cambion_cycle_key", "Cambion Drift") }
        static var zarimanCycle: String { Strings.string("world_state_zariman_cycle_key", "Zariman") }
        static var earthCycle: String { Strings.string("world_state_earth_cycle_key", "Earth") }
        static var cycleDay: String { Strings.string("world_state_cycle_day_key", "Day") }
        static var cycleNight: String { Strings.string("world_state_cycle_night_key", "Night") }
        static var cycleWarm: String { Strings.string("world_state_cycle_warm_key", "Warm") }
        static var cycleCold: String { Strings.string("world_state_cycle_cold_key", "Cold") }
        static var cycleCorpus: String { Strings.string("world_state_cycle_corpus_key", "Corpus") }
        static var cycleGrineer: String { Strings.string("world_state_cycle_grineer_key", "Grineer") }
        static var liveSectionHeader: String { Strings.string("world_state_live_section_header_key", "Live now") }
        static var activitiesSectionHeader: String { Strings.string("world_state_activities_section_header_key", "Daily & weekly") }
        static var tradersSectionHeader: String { Strings.string("world_state_traders_section_header_key", "Traders & market") }
        static var emptyTitle: String { Strings.string("world_state_empty_title_key", "World state unavailable") }
        static var emptyMessage: String { Strings.string("world_state_empty_message_key", "Pull to refresh or try again to load the latest Warframe world state.") }
        static var noTraderInventory: String { Strings.string("world_state_no_trader_inventory_key", "No inventory available yet") }
        static var incursionResetsIn: String { Strings.string("world_state_incursion_resets_in_key", "Resets in") }
        static var voidStorm: String { Strings.string("world_state_void_storm_key", "Void Storm") }
        static var missionsHeader: String { Strings.string("world_state_missions_header_key", "Missions") }
        static var nightwaveDaily: String { Strings.string("world_state_nightwave_daily_key", "Daily") }
        static var nightwaveWeekly: String { Strings.string("world_state_nightwave_weekly_key", "Weekly") }
        static var nightwaveElite: String { Strings.string("world_state_nightwave_elite_key", "Elite") }
        static var baroArrivesIn: String { Strings.string("world_state_baro_arrives_in_key", "Arrives in") }
        static var baroDepartsIn: String { Strings.string("world_state_baro_departs_in_key", "Departs in") }

        static func activeCount(_ count: Int) -> String {
            String(format: Strings.string("world_state_active_count_format_key", "%lld active"), count)
        }

        static func countedReward(count: Int, name: String) -> String {
            String(format: Strings.string("world_state_counted_reward_format_key", "%lld× %@"), count, name)
        }

        static func nightwaveChallengesCount(_ count: Int) -> String {
            String(format: Strings.string("world_state_nightwave_challenges_count_format_key", "%lld challenges"), count)
        }

        static func nightwaveStandingAvailable(_ standing: Int) -> String {
            String(format: Strings.string("world_state_nightwave_standing_available_format_key", "+%lld standing"), standing)
        }

        static func missionsCount(_ count: Int) -> String {
            String(format: Strings.string("world_state_missions_count_format_key", "%lld missions"), count)
        }

        static func ducats(_ ducats: Int) -> String {
            String(format: Strings.string("world_state_ducats_format_key", "%lld ducats"), ducats)
        }

        static func credits(_ credits: Int) -> String {
            String(format: Strings.string("world_state_credits_format_key", "%lld credits"), credits)
        }

        static func discount(_ percent: Int) -> String {
            String(format: Strings.string("world_state_discount_format_key", "%lld%% off"), percent)
        }

        static func steelEssence(_ cost: Int) -> String {
            String(format: Strings.string("world_state_steel_essence_format_key", "%lld Steel Essence"), cost)
        }
    }

    struct Settings {
        private init() {}
        static var themeLabel: String { Strings.string("settings_theme_label_key", "Theme") }
        static var appearanceHeader: String { Strings.string("settings_appearance_header_key", "Appearance") }
        static var languageHeader: String { Strings.string("settings_language_header_key", "Language") }
        static var languageLabel: String { Strings.string("settings_language_label_key", "Language") }
        static var accountLabel: String { Strings.string("settings_account_label_key", "Account") }
        static var accountHeader: String { Strings.string("settings_account_header_key", "Account") }
        static var catalogVersionLabel: String { Strings.string("settings_catalog_version_label_key", "Catalog version") }
        static var catalogVersionPlaceholder: String { Strings.string("settings_catalog_version_placeholder_key", "—") }
        static var generatedLabel: String { Strings.string("settings_generated_label_key", "Generated") }
        static var refreshCatalog: String { Strings.string("settings_refresh_catalog_key", "Refresh catalog") }
        static var catalogHeader: String { Strings.string("settings_catalog_header_key", "Catalog") }
        static var title: String { Strings.string("settings_title_key", "Settings") }
        static var notificationsHeader: String { Strings.string("settings_notifications_header_key", "Notifications") }
        static var voidTraderNotificationsLabel: String { Strings.string("settings_void_trader_notifications_label_key", "Void Trader arrival") }
        static var excludeLockedItemsLabel: String { Strings.string("settings_exclude_locked_items_label_key", "Exclude locked items") }
        static var excludeLockedItemsDescription: String { Strings.string("settings_exclude_locked_items_description_key", "Exclude locked items from completion counts and remaining Mastery XP. Already-earned XP still counts toward your rank.") }
        static var storageHeader: String { Strings.string("settings_storage_header_key", "Storage") }
        static var clearCache: String { Strings.string("settings_clear_cache_key", "Clear cache") }
        static var clearCacheConfirmation: String { Strings.string("settings_clear_cache_confirmation_key", "Delete all saved profiles, catalog data, and preferences from this device?") }
    }

    struct Notifications {
        private init() {}
        static var voidTraderTitle: String { Strings.string("notifications_void_trader_title_key", "Void Trader has arrived") }
        static func voidTraderBody(_ character: String, location: String) -> String {
            String(format: Strings.string("notifications_void_trader_body_format_key", "%@ is now at %@."), character, location)
        }
    }

    struct Mastery {
        private init() {}
        static var markUnmastered: String { Strings.string("mastery_mark_unmastered_key", "Mark unmastered") }
        static var markMastered: String { Strings.string("mastery_mark_mastered_key", "Mark mastered") }
        static var selectAll: String { Strings.string("mastery_select_all_key", "Select all") }
        static var done: String { Strings.string("mastery_done_key", "Done") }
        static var selectItems: String { Strings.string("mastery_select_items_key", "Select items") }
        static var starChartMode: String { Strings.string("mastery_star_chart_mode_key", "Star Chart") }
        static var baseStarChart: String { Strings.string("mastery_base_star_chart_key", "Base Star Chart") }
        static var steelPath: String { Strings.string("mastery_steel_path_key", "Steel Path") }
        static var title: String { Strings.string("mastery_title_key", "Mastery") }
        static var categoriesHeader: String { Strings.string("mastery_categories_header_key", "Categories") }
        static var sortBy: String { Strings.string("mastery_sort_by_key", "Sort by") }
        static var sortOptionName: String { Strings.string("mastery_sort_option_name_key", "Name") }
        static var sortOptionPointsRemaining: String { Strings.string("mastery_sort_option_points_remaining_key", "Points remaining") }
        static var filterMissing: String { Strings.string("mastery_filter_missing_key", "Missing") }
        static var filterPartlyMastered: String { Strings.string("mastery_filter_partly_mastered_key", "Partly mastered") }
        static var filterMastered: String { Strings.string("mastery_filter_mastered_key", "Mastered") }
        static var filterLocked: String { Strings.string("mastery_filter_locked_key", "Locked") }
        static var itemStateMastered: String { Strings.string("mastery_item_state_mastered_key", "Mastered") }
        static var itemStateUnobtainable: String { Strings.string("mastery_item_state_unobtainable_key", "Unobtainable") }

        static func rankBadge(_ rank: Int) -> String {
            if rank > 30 {
                return String(format: Strings.string("mastery_legendary_rank_format_key", "LR%lld"), rank - 30)
            }
            return String(format: Strings.string("mastery_rank_format_key", "MR %lld"), rank)
        }

        static func xpToNextRank(_ xpToNextRank: String, nextRank: Int) -> String {
            if nextRank > 30 {
                return String(format: Strings.string("mastery_xp_to_legendary_rank_format_key", "%@ XP to LR%lld"), xpToNextRank, nextRank - 30)
            }
            return String(format: Strings.string("mastery_xp_to_next_rank_format_key", "%@ XP to MR %lld"), xpToNextRank, nextRank)
        }

        static func xpRequiredForRank(_ xp: String, rank: Int) -> String {
            String(format: Strings.string("mastery_xp_required_for_rank_format_key", "%@ XP required for %@"), xp, rankBadge(rank))
        }

        static func earnedXP(_ xp: String) -> String {
            String(format: Strings.string("mastery_earned_xp_format_key", "%@ XP earned"), xp)
        }

        static func totalObtainableXP(_ xp: String) -> String {
            String(format: Strings.string("mastery_total_obtainable_xp_format_key", "%@ XP obtainable"), xp)
        }

        static var catalogCompletion: String { Strings.string("mastery_catalog_completion_key", "Catalog completion") }
        static var nonFounderMastery: String { Strings.string("mastery_non_founder_mastery_key", "Excludes founder equipment") }

        static func catalogXP(earned: String, maximum: String) -> String {
            String(format: Strings.string("mastery_catalog_xp_format_key", "%@ / %@ XP"), earned, maximum)
        }

        static func itemsLeft(_ count: Int) -> String {
            String(format: Strings.string("mastery_items_left_format_key", "%lld items left"), count)
        }

        static func itemRankProgress(rank: Int, maxRank: Int, pointsRemaining: Int) -> String {
            String(
                format: Strings.string("mastery_item_state_rank_progress_format_key", "Rank %lld / %lld · +%lld left"),
                rank, maxRank, pointsRemaining
            )
        }

        static func sourcePointsRemaining(_ pointsRemaining: Int) -> String {
            String(format: Strings.string("mastery_source_points_remaining_format_key", "+%lld left"), pointsRemaining)
        }

        static var breakdownHeader: String { Strings.string("mastery_breakdown_header_key", "Mastery Breakdown") }

        struct Breakdown {
            private init() {}
            static var warframes: String { Strings.string("mastery_breakdown_warframes_key", "Warframes") }
            static var primaryWeapons: String { Strings.string("mastery_breakdown_primary_weapons_key", "Primary Weapons") }
            static var secondaryWeapons: String { Strings.string("mastery_breakdown_secondary_weapons_key", "Secondary Weapons") }
            static var meleeWeapons: String { Strings.string("mastery_breakdown_melee_weapons_key", "Melee Weapons") }
            static var kitguns: String { Strings.string("mastery_breakdown_kitguns_key", "Kitguns") }
            static var missions: String { Strings.string("mastery_breakdown_missions_key", "Missions") }
            static var steelPathMissions: String { Strings.string("mastery_breakdown_steel_path_missions_key", "Steel Path Missions") }
            static var sentinels: String { Strings.string("mastery_breakdown_sentinels_key", "Sentinels") }
            static var sentinelWeapons: String { Strings.string("mastery_breakdown_sentinel_weapons_key", "Sentinel Weapons") }
            static var companions: String { Strings.string("mastery_breakdown_companions_key", "Companions") }
            static var archwing: String { Strings.string("mastery_breakdown_archwing_key", "Archwing") }
            static var archgun: String { Strings.string("mastery_breakdown_archgun_key", "Archgun") }
            static var archmelee: String { Strings.string("mastery_breakdown_archmelee_key", "Archmelee") }
            static var amps: String { Strings.string("mastery_breakdown_amps_key", "Amps") }
            static var kDrives: String { Strings.string("mastery_breakdown_k_drives_key", "K-Drives") }
            static var necramechs: String { Strings.string("mastery_breakdown_necramechs_key", "Necramechs") }
            static var railjackComponents: String { Strings.string("mastery_breakdown_railjack_components_key", "Railjack Components") }
        }
    }

    struct Openings {
        private init() {}
        static var title: String { Strings.string("openings_title_key", "Openings") }
        static var timeSensitiveHeader: String { Strings.string("openings_time_sensitive_header_key", "Time-sensitive") }
        static var permanentHeader: String { Strings.string("openings_permanent_header_key", "Permanent") }
        static var emptyTimeSensitive: String { Strings.string("openings_empty_time_sensitive_key", "No time-sensitive openings right now") }
        static var emptyPermanent: String { Strings.string("openings_empty_permanent_key", "No permanent openings right now") }

        static func invasionSource(node: String, faction: String, percent: Int) -> String {
            String(format: Strings.string("openings_invasion_source_format_key", "Invasion · %@ · %@ · %lld%%"), node, faction, percent)
        }

        static func voidTraderSource(location: String, timeLeft: String) -> String {
            String(format: Strings.string("openings_void_trader_source_format_key", "Baro Ki'Teer · %@ · %@"), location, timeLeft)
        }

        static func vaultTraderSource(location: String, timeLeft: String) -> String {
            String(format: Strings.string("openings_vault_trader_source_format_key", "Prime Vault · %@ · %@"), location, timeLeft)
        }
    }

    struct Profile {
        private init() {}
        static var localNameRequired: String { Strings.string("profile_local_name_required_key", "Enter a name for this local profile.") }
        static var createProfile: String { Strings.string("profile_create_profile_key", "Create profile") }
        static var localName: String { Strings.string("profile_local_name_key", "Profile name") }
        static var remoteProfile: String { Strings.string("profile_remote_profile_key", "Remote") }
        static var localProfile: String { Strings.string("profile_local_profile_key", "Local") }
        static var profileType: String { Strings.string("profile_profile_type_key", "Profile type") }
        static var addProfile: String { Strings.string("profile_add_profile_key", "Add profile") }
        static var savedProfilesHeader: String { Strings.string("profile_saved_profiles_header_key", "Saved profiles") }
        static var manualProfile: String { Strings.string("profile_manual_profile_key", "Manual tracking") }
        static var manualProfileDescription: String { Strings.string("profile_manual_profile_description_key", "Local profile") }
        static var deleteProfileTitle: String { Strings.string("profile_delete_profile_title_key", "Delete profile?") }
        static var deleteProfileButton: String { Strings.string("profile_delete_profile_button_key", "Delete profile") }
        static func deleteProfileMessage(_ name: String) -> String {
            String(format: Strings.string("profile_delete_profile_message_key", "Remove %@ and its saved progress from this device?"), name)
        }
        static var id: String { Strings.string("profile_id_key", "Player ID") }
        static var idPlaceholder: String { Strings.string("profile_id_placeholder_key", "Enter player ID") }
        static var syncButton: String { Strings.string("profile_sync_button_key", "Sync Profile") }
        static var idHelpIntro: String { Strings.string("profile_id_help_intro_key", "To find your player ID, sign in at warframe.com, open the link below, and copy the value after \"user_id\".") }
        static var idHelpLinkTitle: String { Strings.string("profile_id_help_link_title_key", "warframe.com/api/user-data") }
        static var idHelpCredit: String { Strings.string("profile_id_help_credit_key", "This pulls directly from Digital Extremes' own profile endpoint. Please be respectful of it: only sync your own profile, and avoid syncing repeatedly in a short time.") }
        static var idHelpTitle: String { Strings.string("profile_id_help_title_key", "Finding Your Player ID") }
        static var idHelpTrigger: String { Strings.string("profile_id_help_trigger_key", "How to find your ID") }
        static var idHelpDontShowAgain: String { Strings.string("profile_id_help_dont_show_again_key", "Don't show again") }
        static var idHelpCancelButton: String { Strings.string("profile_id_help_cancel_button_key", "Cancel") }
        static var idHelpOkButton: String { Strings.string("profile_id_help_ok_button_key", "OK") }
        static var title: String { Strings.string("profile_title_key", "Profile") }
        static var displayNameUnknown: String { Strings.string("profile_display_name_unknown_key", "Unknown") }
        static var accountIdLabel: String { Strings.string("profile_account_id_label_key", "Account ID") }
        static var missionsCompletedLabel: String { Strings.string("profile_missions_completed_label_key", "Missions completed") }
        static var totalKillsLabel: String { Strings.string("profile_total_kills_label_key", "Total kills") }

        static var statsHeader: String { Strings.string("profile_stats_header_key", "Stats") }
        static var intrinsicsRow: String { Strings.string("profile_intrinsics_row_key", "Intrinsics") }
        static var intrinsicsTitle: String { Strings.string("profile_intrinsics_title_key", "Intrinsics") }
        static var railjackIntrinsics: String { Strings.string("profile_railjack_intrinsics_key", "Railjack Intrinsics") }
        static var drifterIntrinsics: String { Strings.string("profile_drifter_intrinsics_key", "Drifter Intrinsics") }

        static var syndicatesRow: String { Strings.string("profile_syndicates_row_key", "Syndicates") }
        static var syndicatesTitle: String { Strings.string("profile_syndicates_title_key", "Syndicates") }
        static var syndicateCategoryFactions: String { Strings.string("profile_syndicate_category_factions_key", "Factions") }
        static var syndicateCategoryHubs: String { Strings.string("profile_syndicate_category_hubs_key", "Open world & hubs") }
        static var syndicateCategoryTau: String { Strings.string("profile_syndicate_category_tau_key", "Tau") }
        static var syndicateCategoryOther: String { Strings.string("profile_syndicate_category_other_key", "Other") }

        static func syndicateRankOfMax(rank: Int, maxRank: Int) -> String {
            String(format: Strings.string("profile_syndicate_rank_of_max_format_key", "Rank %lld / %lld"), rank, maxRank)
        }

        static func syndicateRank(_ rank: Int) -> String {
            String(format: Strings.string("profile_syndicate_rank_format_key", "Rank %lld"), rank)
        }

        static func syndicateTier(_ tier: Int) -> String {
            String(format: Strings.string("profile_syndicate_tier_format_key", "Tier %lld"), tier)
        }

        static func syndicateStanding(current: String, cap: String) -> String {
            String(format: Strings.string("profile_syndicate_standing_format_key", "%@ / %@"), current, cap)
        }

        static func syndicateTotalStanding(_ total: String) -> String {
            String(format: Strings.string("profile_syndicate_total_standing_format_key", "%@ total"), total)
        }

        static func syndicateDailyRemaining(remaining: String, cap: String) -> String {
            String(format: Strings.string("profile_syndicate_daily_remaining_format_key", "%@ / %@ daily left"), remaining, cap)
        }

        static func syndicateSharedDailyRemaining(remaining: String, cap: String) -> String {
            String(format: Strings.string("profile_syndicate_shared_daily_remaining_format_key", "Shared daily cap: %@ / %@ left"), remaining, cap)
        }

        static var itemsRow: String { Strings.string("profile_items_row_key", "Weapon & Warframe Stats") }
        static var itemsTitle: String { Strings.string("profile_items_title_key", "Weapon & Warframe Stats") }

        static var missionsRow: String { Strings.string("profile_missions_row_key", "Mission History") }
        static var missionsTitle: String { Strings.string("profile_missions_title_key", "Mission History") }

        static var statsRow: String { Strings.string("profile_account_stats_row_key", "Career Stats") }
        static var statsTitle: String { Strings.string("profile_account_stats_title_key", "Career Stats") }
        static var masteryRankLabel: String { Strings.string("profile_mastery_rank_label_key", "Mastery Rank") }

        static var statMeleeKills: String { Strings.string("profile_stat_melee_kills_key", "Melee Kills") }
        static var statDeaths: String { Strings.string("profile_stat_deaths_key", "Deaths") }
        static var statRevives: String { Strings.string("profile_stat_revives_key", "Revives") }
        static var statMissionsCompleted: String { Strings.string("profile_stat_missions_completed_key", "Missions Completed") }
        static var statTimePlayed: String { Strings.string("profile_stat_time_played_key", "Time Played") }
        static var statIncome: String { Strings.string("profile_stat_income_key", "Credits Earned") }
        static var statHealCount: String { Strings.string("profile_stat_heal_count_key", "Heals Given") }
        static var statPickupCount: String { Strings.string("profile_stat_pickup_count_key", "Items Picked Up") }
        static var statFishCaught: String { Strings.string("profile_stat_fish_caught_key", "Fish Caught") }
        static var statDestroyed: String { Strings.string("profile_stat_destroyed_key", "Objects Destroyed") }
        static var statCiphersSolved: String { Strings.string("profile_stat_ciphers_solved_key", "Hacks Solved") }
        static var statCiphersFailed: String { Strings.string("profile_stat_ciphers_failed_key", "Hacks Failed") }

        static var sortBy: String { Strings.string("profile_sort_by_key", "Sort by") }
        static var sortOptionName: String { Strings.string("profile_sort_option_name_key", "Name") }
        static var sortOptionKills: String { Strings.string("profile_sort_option_kills_key", "Kills") }
        static var sortOptionXP: String { Strings.string("profile_sort_option_xp_key", "XP") }
        static var sortOptionCompletes: String { Strings.string("profile_sort_option_completes_key", "Completes") }
        static var searchPlaceholder: String { Strings.string("profile_search_placeholder_key", "Search") }

        static func itemDetailText(kills: Int, headshots: Int, assists: Int) -> String {
            String(format: Strings.string("profile_item_detail_format_key", "%lld kills · %lld headshots · %lld assists"), kills, headshots, assists)
        }

        static func missionTierText(_ tier: Int) -> String {
            String(format: Strings.string("profile_mission_tier_format_key", "Tier %lld"), tier)
        }

        static func completesCount(_ count: Int) -> String {
            String(format: Strings.string("profile_completes_count_format_key", "%lld×"), count)
        }

        static func intrinsicRankText(rank: Int, maxRank: Int) -> String {
            String(format: Strings.string("profile_intrinsic_rank_format_key", "%lld / %lld"), rank, maxRank)
        }
    }

    struct Theme {
        private init() {}
        static var system: String { Strings.string("theme_preference_system_key", "System") }
        static var light: String { Strings.string("theme_preference_light_key", "Light") }
        static var dark: String { Strings.string("theme_preference_dark_key", "Dark") }
    }

    struct Language {
        private init() {}
        static var system: String { Strings.string("language_system_key", "System") }
    }

    struct ErrorAlert {
        private init() {}
        static var title: String { Strings.string("error_alert_title_key", "An Error Occurred") }
        static var okButton: String { Strings.string("error_alert_ok_button_key", "OK") }
    }

    struct Common {
        private init() {}
        static var lookOnWiki: String { Strings.string("common_look_on_wiki_key", "Wiki page") }
        static var close: String { Strings.string("common_close_key", "Close") }
        static var back: String { Strings.string("common_back_key", "Back") }
        static var forward: String { Strings.string("common_forward_key", "Forward") }
        static var wikiLoadFailed: String { Strings.string("common_wiki_load_failed_key", "Couldn't load wiki") }
        static func openItemWiki(_ name: String) -> String {
            String(format: Strings.string("common_open_item_wiki_format_key", "Open %@ on Warframe Wiki"), name)
        }

        static var search: String { Strings.string("common_search_key", "Search") }
        static var searchItems: String { Strings.string("common_search_items_key", "Search items") }
        static var searchNodes: String { Strings.string("common_search_nodes_key", "Search nodes") }
        static var noSearchResults: String { Strings.string("common_no_search_results_key", "No matching items or nodes") }
        static var retry: String { Strings.string("common_retry_key", "Try again") }
        static var loading: String { Strings.string("common_loading_key", "Loading") }
    }
}
