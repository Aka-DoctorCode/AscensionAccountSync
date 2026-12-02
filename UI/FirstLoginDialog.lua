-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: FirstLoginDialog.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.FirstLoginDialog = {}
local Dialog = AAS.FirstLoginDialog

local dialogFrame = nil

local function getContext()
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

local function createDialog()
    if dialogFrame then return dialogFrame end

    local context = getContext()
    if not context then return nil end

    local f = context:createFrame({
        name = "AscensionAccountSyncFirstLoginDialog",
        parent = _G.UIParent,
        width = 430,
        height = 240,
        point = "CENTER",
        relativePoint = "CENTER",
        xOffset = 0,
        yOffset = 80,
        strata = "DIALOG",
        clamped = true,
        movable = true,
        savePosition = false,
        resizable = false,
        showCloseButton = false,
        closableWithEscape = false,
        borderInset = 2,
    })
    f:EnableMouse(true)
    f:Hide()

    local icon = context:acquireElement("Texture", f, {
        drawLayer = "ARTWORK",
        width = 32,
        height = 32,
        anchorPoint = "TOPLEFT",
        relativeTo = f,
        relativePoint = "TOPLEFT",
        xOffset = 18,
        yOffset = -16,
        texturePath = "Interface\\AddOns\\AscensionAccountSync\\Media\\AkaDoctorCode.png",
    })
    f.icon = icon

    local title = context:createHeader({
        name = "AscensionAccountSyncFirstLoginTitle",
        parent = f,
        text = "Ascension Account Sync",
        fontSize = 20,
        point = "LEFT",
        relativeTo = icon,
        relativePoint = "RIGHT",
        xOffset = 10,
        yOffset = 0,
        elasticWidth = false,
        wordWrap = false,
    })
    f.title = title

    local subTitle = context:createLabel({
        name = "AscensionAccountSyncFirstLoginSubTitle",
        parent = f,
        text = "Welcome to Ascension Account Sync!",
        fontSize = 15,
        point = "TOPLEFT",
        relativeTo = icon,
        relativePoint = "BOTTOMLEFT",
        xOffset = 0,
        yOffset = -14,
        rightOffset = -18,
    })
    f.subTitle = subTitle

    local desc = context:createParagraph({
        name = "AscensionAccountSyncFirstLoginDesc",
        parent = f,
        text = "How would you like to configure this character?\n\nYou can link it to your shared Account Profile to synchronize your options across characters, or keep an independent profile for this character.",
        fontSize = 12,
        point = "TOPLEFT",
        relativeTo = subTitle,
        relativePoint = "BOTTOMLEFT",
        xOffset = 0,
        yOffset = -8,
        width = 394,
    })
    f.desc = desc

    local buttonGroup = context:createDialogButtonGroup({
        name = "AscensionAccountSyncFirstLoginButtonGroup",
        parent = f,
        point = "BOTTOMLEFT",
        relativeTo = f,
        relativePoint = "BOTTOMLEFT",
        xOffset = 20,
        yOffset = 20,
        buttonWidth = 190,
        buttonHeight = 32,
        gap = 10,
        stackThreshold = 400,
        buttons = {
            {
                name = "AscensionAccountSyncFirstLoginBtnAccount",
                text = "Use Account Profile",
                variant = "accept",
                tooltip = "Link this character to the shared Default account profile.",
                onClick = function()
                    f:Hide()
                    AAS.SyncEngine:SetProfileForCharacter("Default")
                    AAS.SyncEngine:ApplyCurrentProfile(true)
                    AAS.ShowToast("Linked to Account Profile.", 4, "success")
                end,
            },
            {
                name = "AscensionAccountSyncFirstLoginBtnIndependent",
                text = "Independent Profile",
                variant = "neutral",
                tooltip = "Create a separate profile exclusive to this character.",
                onClick = function()
                    f:Hide()
                    local charKey = AAS:GetCharacterKey()
                    AAS.SyncEngine:SetProfileForCharacter(charKey)
                    AAS.ShowToast("Independent profile created for this character.", 4, "info")
                end,
            },
        },
    })
    f.buttonGroup = buttonGroup

    dialogFrame = f
    return f
end

function Dialog:ShowPrompt()
    local f = createDialog()
    if f then
        f:Show()
    end
end
