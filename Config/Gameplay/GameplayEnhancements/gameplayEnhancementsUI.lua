-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/GameplayEnhancements/gameplayEnhancementsUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildGameplayEnhancementsAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_gameplayEnhancements"), {
        title = "Gameplay Enhancements",
        expanded = sectionStates["gameplayEnhancements"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["gameplayEnhancements"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "Gameplay Enhancements", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Reduce Highlights on Abilities", "Synchronize Reduce Highlights on Abilities setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "assistedCombatReduceHighlights", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "assistedCombatReduceHighlights", v) end)
            addSyncCheckbox(accLayout, "Assisted Highlight", "Synchronize Assisted Highlight setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "assistedCombatHighlight", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "assistedCombatHighlight", v) end)
            addSyncCheckbox(accLayout, "Enable Boss Warnings", "Synchronize Enable Boss Warnings setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterWarningsEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterWarningsEnabled", v) end)
            addSyncCheckbox(accLayout, "Enable Text Warnings", "Synchronize Enable Text Warnings setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterWarningsLevel", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterWarningsLevel", v) end)
            addSyncCheckbox(accLayout, "Hide When Not Targeted", "Synchronize Hide When Not Targeted setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterWarningsHideIfNotTargetingPlayer", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterWarningsHideIfNotTargetingPlayer", v) end)
            addSyncCheckbox(accLayout, "Enable Boss Abilities", "Synchronize Enable Boss Abilities setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineEnabled", v) end)
            addSyncCheckbox(accLayout, "Hide Long Countdowns", "Synchronize Hide Long Countdowns setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineHideLongCountdowns", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineHideLongCountdowns", v) end)
            addSyncCheckbox(accLayout, "Hide Queued Countdowns", "Synchronize Hide Queued Countdowns setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineHideQueuedCountdowns", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineHideQueuedCountdowns", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Hide for Other Roles", "Synchronize Hide Countdowns for Other Roles setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineHideForOtherRoles", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineHideForOtherRoles", v) end)
            addSyncCheckbox(accLayout, "Spell Support Iconography", "Synchronize Spell Support Iconography setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineIconographyEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "encounterTimelineIconographyEnabled", v) end)
            addSyncCheckbox(accLayout, "Enable Cooldown Manager", "Synchronize Enable Cooldown Manager setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "cooldownViewerEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "cooldownViewerEnabled", v) end)
            addSyncCheckbox(accLayout, "Enable External Defensives", "Synchronize Enable External Defensives setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "externalDefensivesEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "externalDefensivesEnabled", v) end)
            addSyncCheckbox(accLayout, "Enable Damage Meter", "Synchronize Enable Damage Meter setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "damageMeterEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "damageMeterEnabled", v) end)
            addSyncCheckbox(accLayout, "Auto Reset Damage Meter", "Synchronize Auto Reset Damage Meter setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "damageMeterResetOnNewInstance", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "damageMeterResetOnNewInstance", v) end)
            addSyncCheckbox(accLayout, "Diminishing Returns Tracking", "Synchronize Diminishing Returns Tracking setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "spellDiminishPVPEnemiesEnabled", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "spellDiminishPVPEnemiesEnabled", v) end)
            addSyncCheckbox(accLayout, "Only Castable by Me", "Synchronize Only Castable by Me setting.",
                function() return getSyncToggle("gameplay", "gameplayEnhancements", "spellDiminishPVPOnlyTriggerableByMe", true) end,
                function(v) setSyncToggle("gameplay", "gameplayEnhancements", "spellDiminishPVPOnlyTriggerableByMe", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
