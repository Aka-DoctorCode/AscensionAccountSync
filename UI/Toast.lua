-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Toast.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.Toast = {}
local Toast = AAS.Toast

local toastsConfigured = false

local function getContext()
    if not AAS.UIContext then
        local AF = LibStub("AscensionFactory", true)
        if AF and AF.createContext then
            AAS.UIContext = AF:createContext(nil, "AscensionAccountSync")
        end
    end
    if AAS.UIContext and not toastsConfigured and AAS.UIContext.configureToasts then
        AAS.UIContext:configureToasts({
            maxVisible = 3,
        })
        toastsConfigured = true
    end
    return AAS.UIContext
end

local lastToastTimes = {}
local TOAST_COOLDOWN = 1.5

--- Shows a non-intrusive notification toast via AscensionFactory
--- @param message string Text message to display
--- @param duration number|nil Optional duration in seconds (default 4s)
--- @param toastType string|nil Optional semantic type ("info", "success", "warning", "error")
--- @param onClick function|nil Optional click callback function(toast)
function Toast:Show(message, duration, toastType, onClick)
    if not message or message == "" then return end

    local now = _G.GetTime and _G.GetTime() or 0
    if lastToastTimes[message] and (now - lastToastTimes[message]) < TOAST_COOLDOWN then
        return
    end
    lastToastTimes[message] = now

    local ctx = getContext()
    if not ctx or not ctx.showToast then return end

    ctx:showToast({
        message = message,
        duration = duration or 4,
        type = toastType or "info",
        showProgress = true,
        onClick = onClick,
    })
end

AAS.ShowToast = function(msg, dur, toastType, onClick)
    Toast:Show(msg, dur, toastType, onClick)
end
