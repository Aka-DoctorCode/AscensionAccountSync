-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Profiles/Profiles.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI

function ConfigUI:BuildProfilesTab(panel, context, rootFrame)
    local contentParent = panel:getContent()
    local layout = context:createLayoutModel(contentParent, {
        threshold = 420
    })

    local nextId = ConfigUI.NextId

    layout:addIndent(10)
    layout:header(nextId("ProfHeader"), "Account Profile Management", { rightOffset = -16 })

    local currentProfile = (AAS.db and AAS.db.GetCurrentProfile and AAS.db:GetCurrentProfile()) or "Default"
    local charKey = AAS:GetCharacterKey()

    layout:addIndent(10)
    local activeProfileLabel = layout:label(nextId("ProfActiveLabel"), "Active Profile: |cffEDBA1F" .. currentProfile .. "|r", {
        fontSize = 15,
        rightOffset = -16
    })

    layout:addIndent(10)
    local charLabel = layout:label(nextId("ProfCharLabel"), "Current Character: |cffFFFFFF" .. charKey .. "|r", {
        fontSize = 15,
        rightOffset = -16
    })

    layout:addIndent(10)
    local descLabel = layout:label(nextId("ProfDescLabel"), "Choose whether this character shares settings account-wide or stays independent:", {
        fontSize = 14,
        rightOffset = -16
    })

    local function refreshProfileLabels()
        local curProf = (AAS.db and AAS.db.GetCurrentProfile and AAS.db:GetCurrentProfile()) or "Default"
        local curChar = AAS:GetCharacterKey()
        if activeProfileLabel and activeProfileLabel.SetText then
            activeProfileLabel:SetText("Active Profile: |cffEDBA1F" .. curProf .. "|r")
        end
        if charLabel and charLabel.SetText then
            charLabel:SetText("Current Character: |cffFFFFFF" .. curChar .. "|r")
        end
    end

    if rootFrame then
        rootFrame.refreshProfileLabels = refreshProfileLabels
    end

    layout:addSpace(14)

    -- Row 1: Profile Switching via Two Columns with Neutral Variant Buttons
    layout:beginColumn({ width = 0.48, xOffset = 10, gap = 12 })
    layout:button(nextId("ProfBtnLinkAccount"), {
        text = "Link to Account Profile (Default)",
        variant = "neutral",
        tooltip = "Connect this character to the shared global account profile.",
        height = 30,
        onClick = function()
            AAS.SyncEngine:SetProfileForCharacter("Default")
            AAS.SyncEngine:ApplyCurrentProfile(true)
            refreshProfileLabels()
            AAS.ShowToast("Linked to Account Profile.", 4, "success")
        end
    })
    layout:endColumn()

    layout:beginColumn({ width = 0.48, gap = 12 })
    layout:button(nextId("ProfBtnUseChar"), {
        text = "Create/Use Character Profile",
        variant = "neutral",
        tooltip = "Create an independent profile exclusive to this character without affecting your account.",
        height = 30,
        onClick = function()
            local ck = AAS:GetCharacterKey()
            AAS.SyncEngine:SetProfileForCharacter(ck)
            refreshProfileLabels()
            AAS.ShowToast("Using independent profile: " .. ck, 4, "info")
        end
    })
    layout:endColumn()
    layout:columnsFinalize(nil, 14)

    layout:addSpace(16)
    layout:addIndent(10)
    layout:header(nextId("ProfSyncActionsHeader"), "Manual Synchronization Actions", { rightOffset = -16 })

    layout:addSpace(12)

    -- Row 2: Manual Sync Actions via Two Columns with Neutral Variant Buttons
    layout:beginColumn({ width = 0.48, xOffset = 10, gap = 12 })
    layout:button(nextId("ProfBtnSaveOptions"), {
        text = "Save Options to Account",
        variant = "neutral",
        tooltip = "Save the current settings of this character to the active account profile.",
        height = 30,
        onClick = function()
            AAS.SyncEngine:SaveCurrentProfile(true)
        end
    })
    layout:endColumn()

    layout:beginColumn({ width = 0.48, gap = 12 })
    layout:button(nextId("ProfBtnApplyOptions"), {
        text = "Apply Options from Account",
        variant = "neutral",
        tooltip = "Download and apply active profile settings onto this character.",
        height = 30,
        onClick = function()
            AAS.SyncEngine:ApplyCurrentProfile(true)
        end
    })
    layout:endColumn()
    layout:columnsFinalize(nil, 14)

    layout:addSpace(16)
    layout:addIndent(10)
    layout:header(nextId("ProfOnboardingHeader"), "First Login Experience", { rightOffset = -16 })

    layout:addIndent(10)
    layout:label(nextId("ProfOnboardingLabel"), "If you want to view the initial onboarding modal again for this character:", {
        fontSize = 14,
        rightOffset = -16
    })

    layout:addSpace(12)
    layout:addIndent(10)

    layout:button(nextId("ProfBtnShowWelcomePrompt"), {
        name = "AAS_BtnShowWelcomePrompt",
        text = "Show Welcome Prompt Again",
        variant = "neutral",
        width = 240,
        height = 30,
        tooltip = "Re-open the profile choice dialog for this character.",
        onClick = function()
            AAS.FirstLoginDialog:ShowPrompt()
        end
    })

    -- Update scroll range dynamically via panel if available
    if panel and panel.updateScrollRange then
        panel:updateScrollRange()
    end
end
