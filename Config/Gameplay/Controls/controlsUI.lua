-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Controls/controlsUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildControlsAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_controls"), {
        title = "Controls",
        expanded = sectionStates["controls"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["controls"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "General Controls", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Sticky Targeting", "Synchronize Sticky Targeting option.",
                function() return getSyncToggle("gameplay", "controls", "stickyTargeting", true) end,
                function(v) setSyncToggle("gameplay", "controls", "stickyTargeting", v) end)
            addSyncCheckbox(accLayout, "Auto Dismount in Flight", "Synchronize Auto Dismount in Flight option.",
                function() return getSyncToggle("gameplay", "controls", "autoDismountInFlight", true) end,
                function(v) setSyncToggle("gameplay", "controls", "autoDismountInFlight", v) end)
            addSyncCheckbox(accLayout, "Auto Cancel Away Mode", "Synchronize Auto Cancel Away Mode option.",
                function() return getSyncToggle("gameplay", "controls", "autoCancelAwayMode", true) end,
                function(v) setSyncToggle("gameplay", "controls", "autoCancelAwayMode", v) end)
            addSyncCheckbox(accLayout, "Interact On Left Click", "Synchronize Interact On Left Click option.",
                function() return getSyncToggle("gameplay", "controls", "interactOnLeftClick", true) end,
                function(v) setSyncToggle("gameplay", "controls", "interactOnLeftClick", v) end)
            addSyncCheckbox(accLayout, "Open Loot at Mouse", "Synchronize Open Loot Window at Mouse option.",
                function() return getSyncToggle("gameplay", "controls", "openLootWindowAtMouse", true) end,
                function(v) setSyncToggle("gameplay", "controls", "openLootWindowAtMouse", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Auto Loot", "Synchronize Auto Loot option.",
                function() return getSyncToggle("gameplay", "controls", "autoLoot", true) end,
                function(v)
                    setSyncToggle("gameplay", "controls", "autoLoot", v)
                    if v and AAS.Modules.Controls then AAS.Modules.Controls:SaveSettings(true, "autoLoot") end
                end)
            addSyncCheckbox(accLayout, "Combine Bags", "Synchronize Combine Bags single window layout option.",
                function() return getSyncToggle("gameplay", "controls", "combineBags", true) end,
                function(v) setSyncToggle("gameplay", "controls", "combineBags", v) end)
            addSyncCheckbox(accLayout, "Interact Key", "Synchronize Enable Interact Key option.",
                function() return getSyncToggle("gameplay", "controls", "enableInteractKey", true) end,
                function(v) setSyncToggle("gameplay", "controls", "enableInteractKey", v) end)
            addSyncCheckbox(accLayout, "Interact Sound Cue", "Synchronize Interact Key Sound Cue audio alert.",
                function() return getSyncToggle("gameplay", "controls", "interactKeySoundCue", true) end,
                function(v) setSyncToggle("gameplay", "controls", "interactKeySoundCue", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Mouse", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Lock Cursor to Window", "Synchronize Lock Cursor to Window option.",
                function() return getSyncToggle("gameplay", "controls", "lockCursorToWindow", true) end,
                function(v) setSyncToggle("gameplay", "controls", "lockCursorToWindow", v) end)
            addSyncCheckbox(accLayout, "Invert Mouse", "Synchronize Invert Mouse pitch option.",
                function() return getSyncToggle("gameplay", "controls", "invertMouse", true) end,
                function(v) setSyncToggle("gameplay", "controls", "invertMouse", v) end)
            addSyncCheckbox(accLayout, "Mouse Look Speed", "Synchronize Mouse Look Speed camera sensitivity.",
                function() return getSyncToggle("gameplay", "controls", "mouseLookSpeed", true) end,
                function(v) setSyncToggle("gameplay", "controls", "mouseLookSpeed", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Mouse Sensitivity", "Synchronize Enable Mouse Sensitivity option and slider.",
                function() return getSyncToggle("gameplay", "controls", "enableMouseSensitivity", true) end,
                function(v) setSyncToggle("gameplay", "controls", "enableMouseSensitivity", v) end)
            addSyncCheckbox(accLayout, "Click-to-Move", "Synchronize Click-to-Move auto-interaction option.",
                function() return getSyncToggle("gameplay", "controls", "clickToMove", true) end,
                function(v) setSyncToggle("gameplay", "controls", "clickToMove", v) end)
            addSyncCheckbox(accLayout, "Click-to-Move Camera", "Synchronize Click-to-Move Camera Style dropdown selection.",
                function() return getSyncToggle("gameplay", "controls", "clickToMoveCameraStyle", true) end,
                function(v) setSyncToggle("gameplay", "controls", "clickToMoveCameraStyle", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(nil, 12)

            accLayout:header(nextId("Hdr"), "Camera", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Water Collision", "Synchronize Water Collision camera behavior.",
                function() return getSyncToggle("gameplay", "controls", "waterCollision", true) end,
                function(v) setSyncToggle("gameplay", "controls", "waterCollision", v) end)
            addSyncCheckbox(accLayout, "Auto Follow Speed", "Synchronize Auto Follow Speed camera slider value.",
                function() return getSyncToggle("gameplay", "controls", "autoFollowSpeed", true) end,
                function(v) setSyncToggle("gameplay", "controls", "autoFollowSpeed", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Camera Following Style", "Synchronize Camera Following Style dropdown selection.",
                function() return getSyncToggle("gameplay", "controls", "cameraFollowingStyle", true) end,
                function(v) setSyncToggle("gameplay", "controls", "cameraFollowingStyle", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
