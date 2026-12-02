-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Gameplay.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

local CONTROLS_KEYS = {
    "stickyTargeting", "autoDismountInFlight", "autoCancelAwayMode", "interactOnLeftClick",
    "openLootWindowAtMouse", "autoLoot", "combineBags",
    "enableInteractKey", "interactKeySoundCue", "lockCursorToWindow", "invertMouse",
    "mouseLookSpeed", "enableMouseSensitivity", "clickToMove", "clickToMoveCameraStyle",
    "waterCollision", "autoFollowSpeed", "cameraFollowingStyle"
}

local INTERFACE_KEYS = {
    "inGameNavigation", "tutorials", "outlineMode", "statusText",
    "replaceOtherPlayerPortraits", "chatBubbles", "chatBubblesParty", "chatBubblesRaid", "replaceMyPlayerPortrait",
    "showWarbandCompletedQuests", "showLowLevelQuests",
    "raidIncomingHeals", "raidPowerBars", "raidOnlyHealerPowerBars", "raidAggroHighlight",
    "raidClassColors", "raidHealthBarColorBG", "raidPets", "raidMainTankAndAssist",
    "raidDebuffs", "raidBiggerRoleDebuffs", "raidOnlyDispellableDebuffs", "raidCenterBigDefensives",
    "raidDispelIndicatorType", "raidDispelIndicatorColor", "raidDispelIndicatorFlashing",
    "raidDispelIndicatorAnimatedBorder", "raidHealthText",
    "arenaPowerBars", "arenaOnlyHealerPowerBars", "arenaClassColors", "arenaPets", "arenaHealthText",
    "housingLightRadius", "housingSelectedDecor", "housingOtherDecor",
    "playerMapCoords", "cursorMapCoords", "playerMinimapCoords", "coordsInTenths"
}

local ACTION_BAR_KEYS = {
    "actionBar2", "actionBar3", "actionBar4", "actionBar5",
    "actionBar6", "actionBar7", "actionBar8", "lockActionBars",
    "pickupActionKey", "countdownForCooldowns"
}

local COMBAT_KEYS = {
    "personalResourceDisplay", "selfHighlight", "selfHighlightSilhouette",
    "targetOfTarget", "doNotFlashLowHealth", "lossOfControlAlerts",
    "floatingCombatTextSelf", "mouseoverCast", "selfCast",
    "focusCastKey", "empoweredSpellInput", "spellAlertOpacity",
    "pressAndHoldCasting", "actionTargeting"
}

local SOCIAL_KEYS = {
    "disableChat", "chatFiltering", "profanityFilter", "guildMemberAlert",
    "blockTrades", "blockGuildInvites", "blockNeighborhoodInvites", "restrictCalendarInvites",
    "blockChannelInvites", "locationVisibility", "onlineFriendsToast", "offlineFriendsToast",
    "broadcastUpdatesToast", "friendRequestsToast", "showToastWindow", "autoAcceptQuickJoin",
    "chatStyle", "whisperMode", "chatTimestamps", "discordDisplayName", "discordClientEnabled"
}

local PING_SYSTEM_KEYS = {
    "enablePings", "pingMode", "pingSounds",
    "pingTarget", "showPingsInChat", "showPingsOnRaidFrames"
}

local GAMEPLAY_ENHANCEMENTS_KEYS = {
    "assistedCombatReduceHighlights", "assistedCombatHighlight",
    "encounterWarningsEnabled", "encounterWarningsLevel", "encounterWarningsHideIfNotTargetingPlayer",
    "encounterTimelineEnabled", "encounterTimelineHideLongCountdowns", "encounterTimelineHideQueuedCountdowns",
    "encounterTimelineHideForOtherRoles", "encounterTimelineIconographyEnabled",
    "cooldownViewerEnabled", "externalDefensivesEnabled",
    "damageMeterEnabled", "damageMeterResetOnNewInstance",
    "spellDiminishPVPEnemiesEnabled", "spellDiminishPVPOnlyTriggerableByMe"
}

local sectionStates = {
    controls = false,
    interface = false,
    actionBars = false,
    combat = false,
    social = false,
    pingSystem = false,
    gameplayEnhancements = false,
}

local function IsAllGameplaySynced()
    if not AAS.db or not AAS.db.profile then return false end
    for _, k in ipairs(CONTROLS_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "controls", k, true) then return false end
    end
    for _, k in ipairs(INTERFACE_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "interface", k, true) then return false end
    end
    for _, k in ipairs(ACTION_BAR_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "actionBars", k, true) then return false end
    end
    for _, k in ipairs(COMBAT_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "combat", k, true) then return false end
    end
    for _, k in ipairs(SOCIAL_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "social", k, true) then return false end
    end
    for _, k in ipairs(PING_SYSTEM_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "pingSystem", k, true) then return false end
    end
    for _, k in ipairs(GAMEPLAY_ENHANCEMENTS_KEYS) do
        if not ConfigUI.GetSyncToggle("gameplay", "gameplayEnhancements", k, true) then return false end
    end
    return true
end

function ConfigUI:BuildGameplayTab(panel, context)
    local contentParent = panel:getContent()
    local topLayout = context:createLayoutModel(contentParent, {
        threshold = 420
    })

    topLayout:addIndent(10)
    topLayout:header(ConfigUI.NextId("GameplayHeader"), "Gameplay Synchronization", { rightOffset = -16 })
    topLayout:addIndent(10)
    topLayout:label(ConfigUI.NextId("GameplaySubLabel"), "Toggle which in-game settings will synchronize across your account:", {
        fontSize = 14,
        rightOffset = -16
    })

    local trackedCheckboxes = {}
    local masterToggle = nil

    local function RefreshAllCheckboxes()
        for _, item in ipairs(trackedCheckboxes) do
            if item.cb and item.cb.SetChecked and item.getFunc then
                item.cb.isChecked = not not item.getFunc()
                if item.cb.updateAppearance then
                    item.cb.updateAppearance()
                end
            end
        end
        if masterToggle and masterToggle.setState then
            masterToggle:setState(IsAllGameplaySynced())
        end
    end

    local function SetAllGameplaySync(val)
        if not AAS.db or not AAS.db.profile then return end
        AAS.db.profile.syncModules = AAS.db.profile.syncModules or {}
        AAS.db.profile.syncModules.gameplay = AAS.db.profile.syncModules.gameplay or {}
        AAS.db.profile.syncModules.gameplay.controls = AAS.db.profile.syncModules.gameplay.controls or {}
        for _, k in ipairs(CONTROLS_KEYS) do AAS.db.profile.syncModules.gameplay.controls[k] = val end
        AAS.db.profile.syncModules.gameplay.interface = AAS.db.profile.syncModules.gameplay.interface or {}
        for _, k in ipairs(INTERFACE_KEYS) do AAS.db.profile.syncModules.gameplay.interface[k] = val end
        AAS.db.profile.syncModules.gameplay.actionBars = AAS.db.profile.syncModules.gameplay.actionBars or {}
        for _, k in ipairs(ACTION_BAR_KEYS) do AAS.db.profile.syncModules.gameplay.actionBars[k] = val end
        AAS.db.profile.syncModules.gameplay.combat = AAS.db.profile.syncModules.gameplay.combat or {}
        for _, k in ipairs(COMBAT_KEYS) do AAS.db.profile.syncModules.gameplay.combat[k] = val end
        AAS.db.profile.syncModules.gameplay.social = AAS.db.profile.syncModules.gameplay.social or {}
        for _, k in ipairs(SOCIAL_KEYS) do AAS.db.profile.syncModules.gameplay.social[k] = val end
        AAS.db.profile.syncModules.gameplay.pingSystem = AAS.db.profile.syncModules.gameplay.pingSystem or {}
        for _, k in ipairs(PING_SYSTEM_KEYS) do AAS.db.profile.syncModules.gameplay.pingSystem[k] = val end
        AAS.db.profile.syncModules.gameplay.gameplayEnhancements = AAS.db.profile.syncModules.gameplay.gameplayEnhancements or {}
        for _, k in ipairs(GAMEPLAY_ENHANCEMENTS_KEYS) do AAS.db.profile.syncModules.gameplay.gameplayEnhancements[k] = val end

        RefreshAllCheckboxes()
        local msg = val and "All Gameplay synchronization modules enabled." or "All Gameplay synchronization modules disabled."
        AAS.ShowToast(msg, 4, "info")

        if val and AAS.Modules.Controls then
            AAS.Modules.Controls:SaveSettings(false, "autoLoot")
        end
    end

    topLayout:addIndent(10)

    -- Master "Sync Everything" Toggle
    masterToggle = topLayout:toggle(ConfigUI.NextId("MasterSyncToggle"), {
        text = "|cffEDBA1FSync Everything|r (All Gameplay Settings)",
        tooltip = "Enable or disable synchronization for all Gameplay modules across your account.",
        flexRow = true,
        rightOffset = -16,
        getter = function() return IsAllGameplaySynced() end,
        setter = function(val) SetAllGameplaySync(val) end
    })

    -- Tracked checkbox helper
    local function addSyncCheckbox(layout, label, tooltip, getFunc, setFunc)
        local cb = layout:checkbox(ConfigUI.NextId("SyncCb"), {
            text = label,
            tooltip = tooltip,
            width = 300,
            height = 20,
            boxSize = 18,
            flexRow = false,
            getter = getFunc,
            setter = function(val)
                setFunc(val)
                if masterToggle and masterToggle.setState then
                    masterToggle:setState(IsAllGameplaySynced())
                end
            end
        })
        if cb then
            table.insert(trackedCheckboxes, { cb = cb, getFunc = getFunc })
        end
        return cb
    end

    local helpers = {
        nextId = ConfigUI.NextId,
        getSyncToggle = ConfigUI.GetSyncToggle,
        setSyncToggle = ConfigUI.SetSyncToggle,
        addSyncCheckbox = addSyncCheckbox,
        sectionStates = sectionStates,
    }

    -- Build individual accordions from modular files
    if ConfigUI.Gameplay.BuildControlsAccordion then
        ConfigUI.Gameplay:BuildControlsAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildInterfaceAccordion then
        ConfigUI.Gameplay:BuildInterfaceAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildActionBarsAccordion then
        ConfigUI.Gameplay:BuildActionBarsAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildCombatAccordion then
        ConfigUI.Gameplay:BuildCombatAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildSocialAccordion then
        ConfigUI.Gameplay:BuildSocialAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildPingSystemAccordion then
        ConfigUI.Gameplay:BuildPingSystemAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildGameplayEnhancementsAccordion then
        ConfigUI.Gameplay:BuildGameplayEnhancementsAccordion(topLayout, helpers, panel)
    end
    if ConfigUI.Gameplay.BuildNameplatesAccordion then
        ConfigUI.Gameplay:BuildNameplatesAccordion(topLayout, helpers, panel)
    end
end
