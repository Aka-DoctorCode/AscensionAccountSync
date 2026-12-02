-------------------------------------------------------------------------------
-- Project: AscensionAccountSync
-- Author: Aka-DoctorCode
-- File: Config/Gameplay/Social/socialUI.lua
-------------------------------------------------------------------------------
---@diagnostic disable: undefined-global, undefined-field, inject-field

local addonName, AAS = ...

AAS.ConfigUI = AAS.ConfigUI or {}
local ConfigUI = AAS.ConfigUI
ConfigUI.Gameplay = ConfigUI.Gameplay or {}

function ConfigUI.Gameplay:BuildSocialAccordion(topLayout, helpers, panel)
    local nextId = helpers.nextId
    local getSyncToggle = helpers.getSyncToggle
    local setSyncToggle = helpers.setSyncToggle
    local addSyncCheckbox = helpers.addSyncCheckbox
    local sectionStates = helpers.sectionStates

    topLayout:addSpace(8)
    topLayout:accordion(nextId("Acc_social"), {
        title = "Social & Chat",
        expanded = sectionStates["social"],
        rightOffset = -16,
        onToggle = function(isExp)
            sectionStates["social"] = isExp
            if panel and panel.updateScrollRange then
                panel:updateScrollRange()
            end
        end,
        populate = function(accLayout, accContent, accordion)

            accLayout:header(nextId("Hdr"), "Chat & Invites", { fontSize = 18 })
            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Disable Chat", "Synchronize Disable Chat option.",
                function() return getSyncToggle("gameplay", "social", "disableChat", true) end,
                function(v) setSyncToggle("gameplay", "social", "disableChat", v) end)
            addSyncCheckbox(accLayout, "Chat Filtering", "Synchronize Chat Filtering option.",
                function() return getSyncToggle("gameplay", "social", "chatFiltering", true) end,
                function(v) setSyncToggle("gameplay", "social", "chatFiltering", v) end)
            addSyncCheckbox(accLayout, "Mature Language Filter", "Synchronize Mature Language / Profanity Filter.",
                function() return getSyncToggle("gameplay", "social", "profanityFilter", true) end,
                function(v) setSyncToggle("gameplay", "social", "profanityFilter", v) end)
            addSyncCheckbox(accLayout, "Guild Member Alert", "Synchronize Guild Member Alert toast notifications.",
                function() return getSyncToggle("gameplay", "social", "guildMemberAlert", true) end,
                function(v) setSyncToggle("gameplay", "social", "guildMemberAlert", v) end)
            addSyncCheckbox(accLayout, "Block Trades", "Synchronize Block Trades option.",
                function() return getSyncToggle("gameplay", "social", "blockTrades", true) end,
                function(v) setSyncToggle("gameplay", "social", "blockTrades", v) end)
            addSyncCheckbox(accLayout, "Block Guild Invites", "Synchronize Block Guild Invites option.",
                function() return getSyncToggle("gameplay", "social", "blockGuildInvites", true) end,
                function(v) setSyncToggle("gameplay", "social", "blockGuildInvites", v) end)
            addSyncCheckbox(accLayout, "Block Neighborhood Invites", "Synchronize Block Neighborhood Invites option.",
                function() return getSyncToggle("gameplay", "social", "blockNeighborhoodInvites", true) end,
                function(v) setSyncToggle("gameplay", "social", "blockNeighborhoodInvites", v) end)
            addSyncCheckbox(accLayout, "Restrict Calendar Invites", "Synchronize Restrict Calendar Invites option.",
                function() return getSyncToggle("gameplay", "social", "restrictCalendarInvites", true) end,
                function(v) setSyncToggle("gameplay", "social", "restrictCalendarInvites", v) end)
            addSyncCheckbox(accLayout, "Block Chat Channel Invites", "Synchronize Block Chat Channel Invites option.",
                function() return getSyncToggle("gameplay", "social", "blockChannelInvites", true) end,
                function(v) setSyncToggle("gameplay", "social", "blockChannelInvites", v) end)
            addSyncCheckbox(accLayout, "Discord Display Name", "Synchronize Discord display name in chat.",
                function() return getSyncToggle("gameplay", "social", "discordDisplayName", true) end,
                function(v) setSyncToggle("gameplay", "social", "discordDisplayName", v) end)
            addSyncCheckbox(accLayout, "Enable Discord", "Synchronize Enable Discord Functionality option.",
                function() return getSyncToggle("gameplay", "social", "discordClientEnabled", true) end,
                function(v) setSyncToggle("gameplay", "social", "discordClientEnabled", v) end)
            accLayout:endColumn()

            accLayout:beginColumn({ width = 0.48, gap = 12 })
            addSyncCheckbox(accLayout, "Online Friends", "Synchronize Online Friends toast alerts.",
                function() return getSyncToggle("gameplay", "social", "onlineFriendsToast", true) end,
                function(v) setSyncToggle("gameplay", "social", "onlineFriendsToast", v) end)
            addSyncCheckbox(accLayout, "Offline Friends", "Synchronize Offline Friends toast alerts.",
                function() return getSyncToggle("gameplay", "social", "offlineFriendsToast", true) end,
                function(v) setSyncToggle("gameplay", "social", "offlineFriendsToast", v) end)
            addSyncCheckbox(accLayout, "Broadcast Updates", "Synchronize Broadcast Updates toast alerts.",
                function() return getSyncToggle("gameplay", "social", "broadcastUpdatesToast", true) end,
                function(v) setSyncToggle("gameplay", "social", "broadcastUpdatesToast", v) end)
            addSyncCheckbox(accLayout, "Location Visibility", "Synchronize Location Visibility for Recent Allies.",
                function() return getSyncToggle("gameplay", "social", "locationVisibility", true) end,
                function(v) setSyncToggle("gameplay", "social", "locationVisibility", v) end)
            addSyncCheckbox(accLayout, "Battle.net Friend Requests", "Synchronize Battle.net Friend Requests toast alerts.",
                function() return getSyncToggle("gameplay", "social", "friendRequestsToast", true) end,
                function(v) setSyncToggle("gameplay", "social", "friendRequestsToast", v) end)
            addSyncCheckbox(accLayout, "Show Toast Window", "Synchronize Show Toast Window option.",
                function() return getSyncToggle("gameplay", "social", "showToastWindow", true) end,
                function(v) setSyncToggle("gameplay", "social", "showToastWindow", v) end)
            addSyncCheckbox(accLayout, "Auto Accept Quick Join Requests", "Synchronize Auto Accept Quick Join Requests.",
                function() return getSyncToggle("gameplay", "social", "autoAcceptQuickJoin", true) end,
                function(v) setSyncToggle("gameplay", "social", "autoAcceptQuickJoin", v) end)
            addSyncCheckbox(accLayout, "Chat Style", "Synchronize Chat Edit Box Style (Classic / IM).",
                function() return getSyncToggle("gameplay", "social", "chatStyle", true) end,
                function(v) setSyncToggle("gameplay", "social", "chatStyle", v) end)
            addSyncCheckbox(accLayout, "New Whispers", "Synchronize New Whispers placement (Inline / Popout).",
                function() return getSyncToggle("gameplay", "social", "whisperMode", true) end,
                function(v) setSyncToggle("gameplay", "social", "whisperMode", v) end)
            addSyncCheckbox(accLayout, "Chat Timestamps", "Synchronize Chat Timestamps format.",
                function() return getSyncToggle("gameplay", "social", "chatTimestamps", true) end,
                function(v) setSyncToggle("gameplay", "social", "chatTimestamps", v) end)
            accLayout:endColumn()
            accLayout:columnsFinalize(accContent, 14)
        end
    })
end
