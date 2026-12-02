-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/PingSystem/pingSystemUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildPingSystemAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_pingSystem"), {
        title = "Ping System",
        expanded = sectionStates["pingSystem"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["pingSystem"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "Ping System", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Enable Pings", "Synchronize Enable Pings option.",
                function() return getSyncToggle("gameplay", "pingSystem", "enablePings", true) end,
                function(v) setSyncToggle("gameplay", "pingSystem", "enablePings", v) end)
            addSyncCheckbox(accLayout, "Ping Mode", "Synchronize Ping Mode (Quick Ping vs Ping Wheel).",
                function() return getSyncToggle("gameplay", "pingSystem", "pingMode", true) end,
                function(v) setSyncToggle("gameplay", "pingSystem", "pingMode", v) end)
            addSyncCheckbox(accLayout, "Ping Sounds", "Synchronize Ping audio alerts and volume.",
                function() return getSyncToggle("gameplay", "pingSystem", "pingSounds", true) end,
                function(v) setSyncToggle("gameplay", "pingSystem", "pingSounds", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Ping Target", "Synchronize Ping Target display setting.",
                function() return getSyncToggle("gameplay", "pingSystem", "pingTarget", true) end,
                function(v) setSyncToggle("gameplay", "pingSystem", "pingTarget", v) end)
            addSyncCheckbox(accLayout, "Show Pings in Chat", "Synchronize Show Pings in Chat option.",
                function() return getSyncToggle("gameplay", "pingSystem", "showPingsInChat", true) end,
                function(v) setSyncToggle("gameplay", "pingSystem", "showPingsInChat", v) end)
            addSyncCheckbox(accLayout, "Show Pings on Raid Frames", "Synchronize Show Pings on Raid Frames option.",
                function() return getSyncToggle("gameplay", "pingSystem", "showPingsOnRaidFrames", true) end,
                function(v) setSyncToggle("gameplay", "pingSystem", "showPingsOnRaidFrames", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
