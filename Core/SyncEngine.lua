-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: SyncEngine.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.SyncEngine = {}
local SyncEngine = AAS.SyncEngine

--- Checks whether sync is enabled for a given module/cvar in the active profile
--- @param moduleKey string
--- @param category string|nil Optional category (e.g., "gameplay", "accessibility", "system")
--- @param subcategory string|nil Optional subcategory (e.g., "controls", "interface")
--- @return boolean
function SyncEngine:IsModuleSyncEnabled(moduleKey, category, subcategory)
    if not AAS.db or not AAS.db.profile or not AAS.db.profile.syncModules then
        return true
    end

    local sync = AAS.db.profile.syncModules

    if category and subcategory and sync[category] and type(sync[category]) == "table" and sync[category][subcategory] then
        if sync[category][subcategory][moduleKey] ~= nil then
            return sync[category][subcategory][moduleKey]
        end
    end

    if category and sync[category] and type(sync[category]) == "table" then
        if sync[category][moduleKey] ~= nil then
            return sync[category][moduleKey]
        end
    end

    if sync[moduleKey] ~= nil then
        return sync[moduleKey]
    end

    if sync.gameplay and type(sync.gameplay) == "table" and sync.gameplay[moduleKey] ~= nil then
        return sync.gameplay[moduleKey]
    end

    return true
end

--- Sets the active profile for the current character
--- @param profileName string
function SyncEngine:SetProfileForCharacter(profileName)
    if not AAS.db then return end
    AAS.db:SetProfile(profileName)
    local charKey = AAS:GetCharacterKey()
    AAS.db.global.firstLoginDone[charKey] = true
end

--- Applies all enabled modules from the active profile to the current character
--- @param notify boolean
function SyncEngine:ApplyCurrentProfile(notify)
    if not AAS.db or not AAS.db.profile then return end

    local gp = AAS.db.profile.gameplay or {}
    local anyChanged = false

    local modules = {
        { mod = AAS.Modules.Controls,             data = gp.controls or AAS.db.profile.controls },
        { mod = AAS.Modules.Interface,            data = gp.interface or AAS.db.profile.interface },
        { mod = AAS.Modules.ActionBars,           data = gp.actionBars or AAS.db.profile.actionBars },
        { mod = AAS.Modules.Combat,               data = gp.combat or AAS.db.profile.combat },
        { mod = AAS.Modules.Social,               data = gp.social or AAS.db.profile.social },
        { mod = AAS.Modules.PingSystem,           data = gp.pingSystem or AAS.db.profile.pingSystem },
        { mod = AAS.Modules.GameplayEnhancements, data = gp.gameplayEnhancements or AAS.db.profile.gameplayEnhancements },
        { mod = AAS.Modules.Nameplates,           data = gp.nameplates or AAS.db.profile.nameplates },
    }

    for _, entry in ipairs(modules) do
        if entry.mod and entry.mod:ApplySettings(entry.data, false) then
            anyChanged = true
        end
    end

    if notify and anyChanged and AAS.ShowToast then
        AAS.ShowToast("Account profile synchronized.", 4, "success")
    end
end

--- Saves current state of all enabled modules into the active profile
--- @param notify boolean
function SyncEngine:SaveCurrentProfile(notify)
    if not AAS.db or not AAS.db.profile then return end

    -- Save Controls
    if AAS.Modules.Controls then
        AAS.Modules.Controls:SaveSettings(notify)
    end

    -- Save Interface
    if AAS.Modules.Interface then
        AAS.Modules.Interface:SaveSettings(notify)
    end

    -- Save Action Bars
    if AAS.Modules.ActionBars then
        AAS.Modules.ActionBars:SaveSettings(notify)
    end

    -- Save Combat
    if AAS.Modules.Combat then
        AAS.Modules.Combat:SaveSettings(notify)
    end

    -- Save Social
    if AAS.Modules.Social then
        AAS.Modules.Social:SaveSettings(notify)
    end

    -- Save Ping System
    if AAS.Modules.PingSystem then
        AAS.Modules.PingSystem:SaveSettings(notify)
    end

    -- Save Gameplay Enhancements
    if AAS.Modules.GameplayEnhancements then
        AAS.Modules.GameplayEnhancements:SaveSettings(notify)
    end

    -- Save Nameplates
    if AAS.Modules.Nameplates then
        AAS.Modules.Nameplates:SaveSettings(notify)
    end
end
