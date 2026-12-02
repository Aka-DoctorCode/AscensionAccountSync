-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Nameplates/nameplatesSyncLogic.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.Modules = AAS.Modules or {}
AAS.Modules.Nameplates = {}
local Nameplates = AAS.Modules.Nameplates

local DEFINITIONS = {
    -- Names
    { key = "myName",                  title = "My Name",                  cvar = "UnitNameOwn",                      type = "cvar_bool" },
    { key = "npcNames",                title = "NPC Names",                cvar = "UnitNameNPC",                      type = "cvar_bool" },
    { key = "crittersAndCompanions",   title = "Critters and Companions",  cvar = "UnitNameNonCombatCreatureName",    type = "cvar_bool" },
    { key = "friendlyPlayers",         title = "Friendly Players",         cvar = "UnitNameFriendlyPlayerName",       type = "cvar_bool" },
    { key = "friendlyPlayersMinions",  title = "Friendly Minions",         cvar = "UnitNameFriendlyMinionName",       type = "cvar_bool" },
    { key = "enemyPlayers",            title = "Enemy Players",            cvar = "UnitNameEnemyPlayerName",          type = "cvar_bool" },
    { key = "enemyPlayersMinions",     title = "Enemy Minions",            cvar = "UnitNameEnemyMinionName",          type = "cvar_bool" },
    -- Nameplates
    { key = "alwaysShowNameplates",    title = "Always Show Nameplates",   cvar = "nameplateShowAll",                 type = "cvar_bool" },
    { key = "enemyUnitNameplate",      title = "Enemy Unit Nameplate",     cvar = "nameplateShowEnemies",             type = "cvar_bool" },
    { key = "enemyUnitMinions",        title = "Enemy Unit Minions",       cvar = "nameplateShowEnemyMinions",        type = "cvar_bool" },
    { key = "enemyUnitMinor",          title = "Enemy Unit Minor",         cvar = "nameplateShowEnemyMinus",          type = "cvar_bool" },
    { key = "friendlyPlayerNameplates",title = "Friendly Player Nameplates",cvar = "nameplateShowFriends",            type = "cvar_bool" },
    { key = "friendlyPlayerMinions",   title = "Friendly Player Minions",  cvar = "nameplateShowFriendlyMinions",     type = "cvar_bool" },
    { key = "onlyShowNames",           title = "Only Show Names",          cvar = "nameplateShowOnlyNames",           type = "cvar_bool" },
    { key = "useClassColorForNames",   title = "Use Class Color for Names",cvar = "ShowClassColorInFriendlyNameplate",type = "cvar_bool" },
    { key = "showOffscreenNameplates", title = "Show Offscreen Nameplates",cvar = "nameplateShowOffscreen",           type = "cvar_bool" },
    { key = "nameplateSize",           title = "Size",                     cvar = "nameplateGlobalScale",             type = "cvar_number" },
    { key = "buffDebuffScale",         title = "Buff/Debuff Scale",        cvar = "nameplateAuraScale",               type = "cvar_number" },
    { key = "nameplateStyle",          title = "Style",                    cvar = "nameplateStyle",                   type = "cvar_number" },
    { key = "nameplateInfoDisplay",    title = "Nameplate Information",    cvar = "nameplateInfoDisplay",             type = "cvar_number" },
    { key = "castBarInfoDisplay",      title = "Cast Bar Information",     cvar = "nameplateCastBarDisplay",          type = "cvar_number" },
    { key = "aggroDisplay",            title = "Aggro Display",            cvar = "nameplateAggroDisplay",            type = "cvar_number" },
    { key = "enemyNPCBuffsDebuffs",    title = "Enemy NPC Buffs/Debuffs",  cvar = "nameplateEnemyNPCBuffs",           type = "cvar_number" },
    { key = "enemyPlayerBuffsDebuffs", title = "Enemy Player Buffs/Debuffs",cvar = "nameplateEnemyPlayerBuffs",       type = "cvar_number" },
    { key = "friendlyPlayerBuffsDebuffs",title = "Friendly Player Buffs/Debuffs",cvar = "nameplateFriendlyPlayerBuffs",type = "cvar_number" },
    { key = "debuffPadding",           title = "Debuff Padding",           cvar = "nameplateDebuffPadding",           type = "cvar_number" },
    { key = "simplifyNameplates",      title = "Simplify Nameplates",      cvar = "nameplateSimplify",                type = "cvar_number" },
}

local function getSettingValue(def)
    if def.type == "cvar_bool" then
        return C_CVar and C_CVar.GetCVarBool and C_CVar.GetCVarBool(def.cvar) or false
    elseif def.type == "cvar_number" then
        local v = C_CVar and C_CVar.GetCVar and C_CVar.GetCVar(def.cvar)
        return tonumber(v)
    end
    return nil
end

local function applySettingValue(def, val)
    if val == nil then return false end
    if not C_CVar or not C_CVar.SetCVar then return false end

    if def.type == "cvar_bool" then
        local cur = C_CVar.GetCVarBool(def.cvar)
        if cur ~= val then
            C_CVar.SetCVar(def.cvar, val and "1" or "0")
            return true
        end
    elseif def.type == "cvar_number" then
        local cur = tonumber(C_CVar.GetCVar(def.cvar))
        if cur ~= val then
            C_CVar.SetCVar(def.cvar, tostring(val))
            return true
        end
    end
    return false
end

function Nameplates:ApplySettings(data, notify)
    if not data then return false end
    local changed = false
    for _, def in ipairs(DEFINITIONS) do
        if AAS.SyncEngine:IsModuleSyncEnabled(def.key, "gameplay", "nameplates") then
            if applySettingValue(def, data[def.key]) then
                changed = true
            end
        end
    end
    if notify and changed and AAS.ShowToast then
        AAS.ShowToast("Nameplates synchronization applied.", 4, "success")
    end
    return changed
end

function Nameplates:SaveSettings(notify)
    if not AAS.db or not AAS.db.profile then return end
    AAS.db.profile.gameplay = AAS.db.profile.gameplay or {}
    AAS.db.profile.gameplay.nameplates = AAS.db.profile.gameplay.nameplates or {}
    local target = AAS.db.profile.gameplay.nameplates

    for _, def in ipairs(DEFINITIONS) do
        if AAS.SyncEngine:IsModuleSyncEnabled(def.key, "gameplay", "nameplates") then
            target[def.key] = getSettingValue(def)
        end
    end

    if notify and AAS.ShowToast then
        AAS.ShowToast("Nameplates settings saved to profile.", 4, "success")
    end
end
