-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/ActionBars/actionBarsUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildActionBarsAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_actionBars"), {
        title = "Action Bars",
        expanded = sectionStates["actionBars"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["actionBars"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "Action Bars", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Action Bar 2", "Synchronize Action Bar 2 (Bottom Left) visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar2", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar2", v) end)
            addSyncCheckbox(accLayout, "Action Bar 3", "Synchronize Action Bar 3 (Bottom Right) visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar3", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar3", v) end)
            addSyncCheckbox(accLayout, "Action Bar 4", "Synchronize Action Bar 4 (Right Bar 1) visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar4", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar4", v) end)
            addSyncCheckbox(accLayout, "Action Bar 5", "Synchronize Action Bar 5 (Right Bar 2) visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar5", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar5", v) end)
            addSyncCheckbox(accLayout, "Action Bar 6", "Synchronize Action Bar 6 visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar6", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar6", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Action Bar 7", "Synchronize Action Bar 7 visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar7", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar7", v) end)
            addSyncCheckbox(accLayout, "Action Bar 8", "Synchronize Action Bar 8 visibility.",
                function() return getSyncToggle("gameplay", "actionBars", "actionBar8", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "actionBar8", v) end)
            addSyncCheckbox(accLayout, "Lock Action Bars", "Synchronize Lock Action Bars setting.",
                function() return getSyncToggle("gameplay", "actionBars", "lockActionBars", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "lockActionBars", v) end)
            addSyncCheckbox(accLayout, "Lock Modifier Key", "Synchronize pickup action modifier key (Shift/Alt/Ctrl).",
                function() return getSyncToggle("gameplay", "actionBars", "pickupActionKey", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "pickupActionKey", v) end)
            addSyncCheckbox(accLayout, "Numbers for Cooldowns", "Synchronize numeric countdown timers on cooldowns.",
                function() return getSyncToggle("gameplay", "actionBars", "countdownForCooldowns", true) end,
                function(v) setSyncToggle("gameplay", "actionBars", "countdownForCooldowns", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
