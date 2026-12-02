-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Interface/interfaceUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildInterfaceAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_interface"), {
        title = "Interface",
        expanded = sectionStates["interface"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["interface"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "Display", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "In Game Navigation", "Synchronize In Game Navigation toggle.",
                function() return getSyncToggle("gameplay", "interface", "inGameNavigation", true) end,
                function(v) setSyncToggle("gameplay", "interface", "inGameNavigation", v) end)
            addSyncCheckbox(accLayout, "Tutorials", "Synchronize Tutorials display toggle.",
                function() return getSyncToggle("gameplay", "interface", "tutorials", true) end,
                function(v) setSyncToggle("gameplay", "interface", "tutorials", v) end)
            addSyncCheckbox(accLayout, "Outline Mode", "Synchronize Outline Mode target highlight setting.",
                function() return getSyncToggle("gameplay", "interface", "outlineMode", true) end,
                function(v) setSyncToggle("gameplay", "interface", "outlineMode", v) end)
            addSyncCheckbox(accLayout, "Status Text", "Synchronize Status Text numeric display style.",
                function() return getSyncToggle("gameplay", "interface", "statusText", true) end,
                function(v) setSyncToggle("gameplay", "interface", "statusText", v) end)
            addSyncCheckbox(accLayout, "Target 3D Portraits", "Synchronize 3D class portraits for target & player frames.",
                function() return getSyncToggle("gameplay", "interface", "replaceOtherPlayerPortraits", true) end,
                function(v) setSyncToggle("gameplay", "interface", "replaceOtherPlayerPortraits", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Chat Bubbles", "Synchronize Chat Bubbles toggle.",
                function() return getSyncToggle("gameplay", "interface", "chatBubbles", true) end,
                function(v) setSyncToggle("gameplay", "interface", "chatBubbles", v) end)
            addSyncCheckbox(accLayout, "Party Chat Bubbles", "Synchronize Party Chat Bubbles toggle.",
                function() return getSyncToggle("gameplay", "interface", "chatBubblesParty", true) end,
                function(v) setSyncToggle("gameplay", "interface", "chatBubblesParty", v) end)
            addSyncCheckbox(accLayout, "Raid Chat Bubbles", "Synchronize Instance and Raid Chat Bubbles toggle.",
                function() return getSyncToggle("gameplay", "interface", "chatBubblesRaid", true) end,
                function(v) setSyncToggle("gameplay", "interface", "chatBubblesRaid", v) end)
            addSyncCheckbox(accLayout, "Player 3D Portrait", "Synchronize 3D class portrait for player frame.",
                function() return getSyncToggle("gameplay", "interface", "replaceMyPlayerPortrait", true) end,
                function(v) setSyncToggle("gameplay", "interface", "replaceMyPlayerPortrait", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Quests", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Warband Completed Quests", "Synchronize Warband Completed Quests map tracking.",
                function() return getSyncToggle("gameplay", "interface", "showWarbandCompletedQuests", true) end,
                function(v) setSyncToggle("gameplay", "interface", "showWarbandCompletedQuests", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Low-Level Quests", "Synchronize Low-Level (trivial) Quests tracking.",
                function() return getSyncToggle("gameplay", "interface", "showLowLevelQuests", true) end,
                function(v) setSyncToggle("gameplay", "interface", "showLowLevelQuests", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Raid Frames", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Incoming Heals", "Synchronize Display Incoming Heals on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidIncomingHeals", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidIncomingHeals", v) end)
            addSyncCheckbox(accLayout, "Power Bars", "Synchronize Display Power Bars on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidPowerBars", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidPowerBars", v) end)
            addSyncCheckbox(accLayout, "Only Healer Power Bars", "Synchronize Display Only Healer Power Bars on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidOnlyHealerPowerBars", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidOnlyHealerPowerBars", v) end)
            addSyncCheckbox(accLayout, "Aggro Highlight", "Synchronize Display Aggro Highlight on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidAggroHighlight", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidAggroHighlight", v) end)
            addSyncCheckbox(accLayout, "Class Colors", "Synchronize Display Class Colors on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidClassColors", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidClassColors", v) end)
            addSyncCheckbox(accLayout, "Health Bar Color Background", "Synchronize Health Bar Color Background on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidHealthBarColorBG", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidHealthBarColorBG", v) end)
            addSyncCheckbox(accLayout, "Show Pets", "Synchronize Display Pets on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidPets", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidPets", v) end)
            addSyncCheckbox(accLayout, "Main Tank & Assist", "Synchronize Display Main Tank and Assist on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidMainTankAndAssist", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidMainTankAndAssist", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Show Debuffs", "Synchronize Display Debuffs on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidDebuffs", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidDebuffs", v) end)
            addSyncCheckbox(accLayout, "Bigger Role-Targeted Debuffs", "Synchronize Bigger Role-Targeted Debuffs on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidBiggerRoleDebuffs", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidBiggerRoleDebuffs", v) end)
            addSyncCheckbox(accLayout, "Only Dispellable Debuffs", "Synchronize Display Only Dispellable Debuffs on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidOnlyDispellableDebuffs", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidOnlyDispellableDebuffs", v) end)
            addSyncCheckbox(accLayout, "Center Big Defensives", "Synchronize Center Big Defensives on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidCenterBigDefensives", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidCenterBigDefensives", v) end)
            addSyncCheckbox(accLayout, "Dispel Indicator Type", "Synchronize Dispel Indicator Type on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidDispelIndicatorType", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidDispelIndicatorType", v) end)
            addSyncCheckbox(accLayout, "Dispel Indicator Color", "Synchronize Dispel Indicator Color on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidDispelIndicatorColor", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidDispelIndicatorColor", v) end)
            addSyncCheckbox(accLayout, "Dispel Indicator Flashing", "Synchronize Dispel Indicator Flashing on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidDispelIndicatorFlashing", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidDispelIndicatorFlashing", v) end)
            addSyncCheckbox(accLayout, "Animated Dispel Border", "Synchronize Dispel Indicator Animated Border on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidDispelIndicatorAnimatedBorder", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidDispelIndicatorAnimatedBorder", v) end)
            addSyncCheckbox(accLayout, "Health Text", "Synchronize Display Health Text on raid frames.",
                function() return getSyncToggle("gameplay", "interface", "raidHealthText", true) end,
                function(v) setSyncToggle("gameplay", "interface", "raidHealthText", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Arena Enemy Frames", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Power Bars", "Synchronize Display Power Bars on arena enemy frames.",
                function() return getSyncToggle("gameplay", "interface", "arenaPowerBars", true) end,
                function(v) setSyncToggle("gameplay", "interface", "arenaPowerBars", v) end)
            addSyncCheckbox(accLayout, "Only Healer Power Bars", "Synchronize Display Only Healer Power Bars on arena enemy frames.",
                function() return getSyncToggle("gameplay", "interface", "arenaOnlyHealerPowerBars", true) end,
                function(v) setSyncToggle("gameplay", "interface", "arenaOnlyHealerPowerBars", v) end)
            addSyncCheckbox(accLayout, "Class Colors", "Synchronize Display Class Colors on arena enemy frames.",
                function() return getSyncToggle("gameplay", "interface", "arenaClassColors", true) end,
                function(v) setSyncToggle("gameplay", "interface", "arenaClassColors", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Show Pets", "Synchronize Display Pets on arena enemy frames.",
                function() return getSyncToggle("gameplay", "interface", "arenaPets", true) end,
                function(v) setSyncToggle("gameplay", "interface", "arenaPets", v) end)
            addSyncCheckbox(accLayout, "Health Text", "Synchronize Display Health Text on arena enemy frames.",
                function() return getSyncToggle("gameplay", "interface", "arenaHealthText", true) end,
                function(v) setSyncToggle("gameplay", "interface", "arenaHealthText", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Housing", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Light Radius Indicators", "Synchronize Light Radius Indicators in housing editor.",
                function() return getSyncToggle("gameplay", "interface", "housingLightRadius", true) end,
                function(v) setSyncToggle("gameplay", "interface", "housingLightRadius", v) end)
            addSyncCheckbox(accLayout, "Selected Decor", "Synchronize Selected Decor highlight mode.",
                function() return getSyncToggle("gameplay", "interface", "housingSelectedDecor", true) end,
                function(v) setSyncToggle("gameplay", "interface", "housingSelectedDecor", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Other Decor", "Synchronize Other Decor highlight mode.",
                function() return getSyncToggle("gameplay", "interface", "housingOtherDecor", true) end,
                function(v) setSyncToggle("gameplay", "interface", "housingOtherDecor", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Map Coordinates", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Player Map Coords", "Synchronize Player Map Coordinates on world map.",
                function() return getSyncToggle("gameplay", "interface", "playerMapCoords", true) end,
                function(v) setSyncToggle("gameplay", "interface", "playerMapCoords", v) end)
            addSyncCheckbox(accLayout, "Cursor Map Coords", "Synchronize Cursor Map Coordinates on world map.",
                function() return getSyncToggle("gameplay", "interface", "cursorMapCoords", true) end,
                function(v) setSyncToggle("gameplay", "interface", "cursorMapCoords", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Player Minimap Coords", "Synchronize Player Minimap Coordinates.",
                function() return getSyncToggle("gameplay", "interface", "playerMinimapCoords", true) end,
                function(v) setSyncToggle("gameplay", "interface", "playerMinimapCoords", v) end)
            addSyncCheckbox(accLayout, "Precision in Tenths", "Synchronize Coordinates precision in tenths.",
                function() return getSyncToggle("gameplay", "interface", "coordsInTenths", true) end,
                function(v) setSyncToggle("gameplay", "interface", "coordsInTenths", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
