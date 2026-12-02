-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Nameplates/nameplatesUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

local ITEMS = {
    { key = "myName",                     label = "My Name" },
    { key = "npcNames",                   label = "NPC Names" },
    { key = "crittersAndCompanions",      label = "Critters and Companions" },
    { key = "friendlyPlayers",            label = "Friendly Players" },
    { key = "friendlyPlayersMinions",     label = "Friendly Players: Minions" },
    { key = "enemyPlayers",               label = "Enemy Players" },
    { key = "enemyPlayersMinions",        label = "Enemy Players: Minions" },
    { key = "alwaysShowNameplates",       label = "Always Show Nameplates" },
    { key = "enemyUnitNameplate",         label = "Enemy Unit Nameplate" },
    { key = "enemyUnitMinions",           label = "Enemy Unit: Minions" },
    { key = "enemyUnitMinor",             label = "Enemy Unit: Minor" },
    { key = "friendlyPlayerNameplates",   label = "Friendly Player Nameplates" },
    { key = "friendlyPlayerMinions",      label = "Friendly Player: Minions" },
    { key = "onlyShowNames",              label = "Only Show Names" },
    { key = "useClassColorForNames",      label = "Use Class Color for Names" },
    { key = "showOffscreenNameplates",    label = "Show Offscreen Nameplates" },
    { key = "nameplateSize",              label = "Nameplate Size" },
    { key = "buffDebuffScale",            label = "Buff/Debuff Scale" },
    { key = "nameplateStyle",             label = "Style" },
    { key = "nameplateInfoDisplay",       label = "Nameplate Information" },
    { key = "castBarInfoDisplay",         label = "Cast Bar Information" },
    { key = "aggroDisplay",               label = "Aggro Display" },
    { key = "enemyNPCBuffsDebuffs",       label = "Enemy NPC Buffs/Debuffs" },
    { key = "enemyPlayerBuffsDebuffs",    label = "Enemy Player Buffs/Debuffs" },
    { key = "friendlyPlayerBuffsDebuffs", label = "Friendly Player Buffs/Debuffs" },
    { key = "debuffPadding",              label = "Debuff Padding" },
    { key = "simplifyNameplates",         label = "Simplify Nameplates" },
}

function ConfigUI.Gameplay:BuildNameplatesAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_nameplates"), {
        title = "Nameplates",
        expanded = sectionStates["nameplates"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["nameplates"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)
            for _, item in ipairs(ITEMS) do
                addSyncCheckbox(accLayout, item.label, nil,
                    function() return getSyncToggle("gameplay", "nameplates", item.key, true) end,
                    function(v)
                        setSyncToggle("gameplay", "nameplates", item.key, v)
                        if v and AAS.Modules.Nameplates then
                            AAS.Modules.Nameplates:SaveSettings(true)
                        end
                    end
                )
            end
        end
    })
end
