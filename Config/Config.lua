-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Config.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI

local mainFrame = nil
local idCounter = 0

function ConfigUI.NextId(prefix)
    idCounter = idCounter + 1
    return "AAS_" .. (prefix or "Elem") .. "_" .. idCounter
end

function ConfigUI.GetContext()
    if AAS.UIContext then
        return AAS.UIContext
    end
    local AF = LibStub("AscensionFactory", true)
    if AF and AF.createContext then
        AAS.UIContext = AF:createContext(nil, "AscensionAccountSync")
        return AAS.UIContext
    end
    return nil
end

--------------------------------------------------------------------------------
-- DATABASE SYNC TOGGLE HELPERS
--------------------------------------------------------------------------------
function ConfigUI.GetSyncToggle(category, subcategory, key, defaultVal)
    if defaultVal == nil and type(key) == "boolean" then
        defaultVal = key
        key = subcategory
        subcategory = nil
    end

    if not AAS.db or not AAS.db.profile then return defaultVal end
    local sync = AAS.db.profile.syncModules or {}
    if sync[category] and type(sync[category]) == "table" then
        if subcategory and sync[category][subcategory] and sync[category][subcategory][key] ~= nil then
            return sync[category][subcategory][key]
        end
        if sync[category][key] ~= nil then
            return sync[category][key]
        end
    end
    return defaultVal
end

function ConfigUI.SetSyncToggle(category, subcategory, key, val)
    if val == nil then
        val = key
        key = subcategory
        subcategory = nil
    end

    if not AAS.db or not AAS.db.profile then return end
    AAS.db.profile.syncModules = AAS.db.profile.syncModules or {}
    AAS.db.profile.syncModules[category] = AAS.db.profile.syncModules[category] or {}
    if subcategory then
        AAS.db.profile.syncModules[category][subcategory] = AAS.db.profile.syncModules[category][subcategory] or {}
        AAS.db.profile.syncModules[category][subcategory][key] = val
    else
        AAS.db.profile.syncModules[category][key] = val
    end
    AAS.ShowToast("Synchronization setting updated.", 4, "info")
end

--------------------------------------------------------------------------------
-- WINDOW TOGGLE / SHOW
--------------------------------------------------------------------------------
function ConfigUI:Toggle()
    if mainFrame and mainFrame:IsShown() then
        mainFrame:Hide()
        return
    end
    self:Show()
end

function ConfigUI:Show()
    if mainFrame then
        if mainFrame.refreshProfileLabels then
            mainFrame.refreshProfileLabels()
        end
        mainFrame:Show()
        return
    end

    local context = ConfigUI.GetContext()
    if not context then
        error("AscensionAccountSync requires AscensionFactory")
    end

    -- 1. Main Window Frame via Context:createMainFrame
    local f = context:createMainFrame({
        name = "AscensionAccountSyncConfigFrame",
        parent = _G.UIParent,
        width = 820,
        height = 580,
        minWidth = 240,
        minHeight = 200,
        anchor = "CENTER",
        strata = "DIALOG",
        movable = true,
        savePosition = false,
        resizable = true,
        saveSize = false,
        closableWithEscape = true,
        showCloseButton = true,
    })

    -- 2. Window Title Header via Context:createHeader
    local title = context:createHeader({
        name = "AscensionAccountSyncConfigTitle",
        parent = f,
        text = "Ascension Account Sync",
        fontSize = 22,
        point = "TOPLEFT",
        relativeTo = f,
        relativePoint = "TOPLEFT",
        x = 16,
        y = -14,
    })

    -- 3. Left Navigation Tabs via Context:createTabbedInterface
    local tabNames = { "Gameplay", "Profiles" }
    local tabSystem = context:createTabbedInterface({
        name = "AscensionAccountSyncTabs",
        parent = f,
        startY = -44,
        tabs = tabNames,
        sidebarWidth = 155,
        collapsedWidth = 40,
        collapseThreshold = 550,
        collapsibleSidebar = true,
        autoScroll = true,
        initialIndex = 1,
        onTabSelected = function(index)
            if index == 4 and f.refreshProfileLabels then
                f.refreshProfileLabels()
            end
        end
    })
    f.tabSystem = tabSystem

    -- Build all 4 panels
    if self.BuildGameplayTab then
        self:BuildGameplayTab(tabSystem.panels[1], context)
    end
    if self.BuildProfilesTab then
        self:BuildProfilesTab(tabSystem.panels[2], context, f)
    end

    -- Re-select tab 1 to trigger initial scroll range and layout calculations
    tabSystem.selectTab(1)

    mainFrame = f
    f:Show()
end
