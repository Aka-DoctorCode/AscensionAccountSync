-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Combat/combatUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildCombatAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_combat"), {
        title = "Combat",
        expanded = sectionStates["combat"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["combat"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "Combat", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Personal Resource Display", "Synchronize Personal Resource Display on character.",
                function() return getSyncToggle("gameplay", "combat", "personalResourceDisplay", true) end,
                function(v) setSyncToggle("gameplay", "combat", "personalResourceDisplay", v) end)
            addSyncCheckbox(accLayout, "Self Highlight", "Synchronize self character highlight mode (Circle/Outline).",
                function() return getSyncToggle("gameplay", "combat", "selfHighlight", true) end,
                function(v) setSyncToggle("gameplay", "combat", "selfHighlight", v) end)
            addSyncCheckbox(accLayout, "Silhouette when Obscured", "Synchronize self highlight silhouette when obscured.",
                function() return getSyncToggle("gameplay", "combat", "selfHighlightSilhouette", true) end,
                function(v) setSyncToggle("gameplay", "combat", "selfHighlightSilhouette", v) end)
            addSyncCheckbox(accLayout, "Target of Target", "Synchronize Target of Target frame display.",
                function() return getSyncToggle("gameplay", "combat", "targetOfTarget", true) end,
                function(v) setSyncToggle("gameplay", "combat", "targetOfTarget", v) end)
            addSyncCheckbox(accLayout, "Do Not Flash at Low Health", "Synchronize low health screen flash warning setting.",
                function() return getSyncToggle("gameplay", "combat", "doNotFlashLowHealth", true) end,
                function(v) setSyncToggle("gameplay", "combat", "doNotFlashLowHealth", v) end)
            addSyncCheckbox(accLayout, "Loss of Control Alerts", "Synchronize Loss of Control alert messages.",
                function() return getSyncToggle("gameplay", "combat", "lossOfControlAlerts", true) end,
                function(v) setSyncToggle("gameplay", "combat", "lossOfControlAlerts", v) end)
            addSyncCheckbox(accLayout, "Scrolling Combat Text for Self", "Synchronize Floating Combat Text scrolling over self.",
                function() return getSyncToggle("gameplay", "combat", "floatingCombatTextSelf", true) end,
                function(v) setSyncToggle("gameplay", "combat", "floatingCombatTextSelf", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Mouseover Cast", "Synchronize base mouseover casting and modifier key.",
                function() return getSyncToggle("gameplay", "combat", "mouseoverCast", true) end,
                function(v) setSyncToggle("gameplay", "combat", "mouseoverCast", v) end)
            addSyncCheckbox(accLayout, "Self Cast & Key", "Synchronize Auto Self Cast mode and modifier key.",
                function() return getSyncToggle("gameplay", "combat", "selfCast", true) end,
                function(v) setSyncToggle("gameplay", "combat", "selfCast", v) end)
            addSyncCheckbox(accLayout, "Focus Cast Key", "Synchronize Focus Cast modifier key.",
                function() return getSyncToggle("gameplay", "combat", "focusCastKey", true) end,
                function(v) setSyncToggle("gameplay", "combat", "focusCastKey", v) end)
            addSyncCheckbox(accLayout, "Empowered Spell Input", "Synchronize Empowered Spell Input method (Hold vs Tap).",
                function() return getSyncToggle("gameplay", "combat", "empoweredSpellInput", true) end,
                function(v) setSyncToggle("gameplay", "combat", "empoweredSpellInput", v) end)
            addSyncCheckbox(accLayout, "Spell Alert Opacity", "Synchronize Spell Activation Overlay alert opacity.",
                function() return getSyncToggle("gameplay", "combat", "spellAlertOpacity", true) end,
                function(v) setSyncToggle("gameplay", "combat", "spellAlertOpacity", v) end)
            addSyncCheckbox(accLayout, "Press and Hold Casting", "Synchronize Press and Hold continuous spell casting.",
                function() return getSyncToggle("gameplay", "combat", "pressAndHoldCasting", true) end,
                function(v) setSyncToggle("gameplay", "combat", "pressAndHoldCasting", v) end)
            addSyncCheckbox(accLayout, "Enable Action Targeting", "Synchronize Action / Soft Targeting auto-targeting.",
                function() return getSyncToggle("gameplay", "combat", "actionTargeting", true) end,
                function(v) setSyncToggle("gameplay", "combat", "actionTargeting", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
