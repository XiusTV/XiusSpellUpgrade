--[[
    Registers Spell Ranks with the Xius Core settings window using top sub-tabs:
    Upgrades, Kept Ranks, and Settings.
]]

local addonName, ns = ...
local NS = ns

if NS.disabled then
    return
end

local pairs = pairs
local type = type
local wipe = wipe or function(t)
    for k in pairs(t) do
        t[k] = nil
    end
    return t
end

local Lib = _G.XiusCoreSettingsLib or _G.XiusUISettingsLib
if not Lib or not Lib.RegisterModule then
    return
end

local function DB()
    if not NS.db then
        NS.InitDB()
    end
    return NS.db
end

local function Flag(key)
    local db = DB()
    if not db or db[key] == nil then
        local defaults = NS.DEFAULTS or {}
        return defaults[key] and true or false
    end
    return db[key] and true or false
end

local function SetFlag(key, value)
    local db = DB()
    if not db then
        return
    end
    db[key] = value and true or false
    if NS.Notify then
        NS.Notify(key)
    end
end

local function ResetSpellDefaults()
    local db = DB()
    if not db or not NS.DEFAULTS then
        return
    end
    db.enabled = true
    db.openAfterTrainer = true
    db.warnSelf = false
    db.whisperGroup = false
    if NS.SyncEvents then
        NS.SyncEvents()
    end
    NS.Print("Spell Rank switches restored. Kept ranks were left as they are.")
    if Lib.RefreshPage then
        Lib:RefreshPage()
    end
end

local function BuildSettingsTab(_, api)
    api:AddSection("Review")
    api:AddCheckbox("Enable Spell Ranks", function()
        return Flag("enabled")
    end, function(value)
        SetFlag("enabled", value)
    end, "Turns scanning, upgrading, and both reminders on or off.")
    api:AddCheckbox("Open after a trainer when upgrades are waiting", function()
        return Flag("openAfterTrainer")
    end, function(value)
        SetFlag("openAfterTrainer", value)
    end, "After you close a class trainer, opens Xius Core to Spell Ranks if a bar still holds an older rank.")

    api:AddSection("Reminders")
    api:AddCheckbox("Tell me in chat when I cast an outdated rank", function()
        return Flag("warnSelf")
    end, function(value)
        SetFlag("warnSelf", value)
    end, "Prints one chat line when you cast a rank lower than the one in your spellbook. Ranks you marked Keep stay quiet. The same spell waits 45 seconds before it can mention itself again.")
    api:AddCheckbox("Whisper group or raid members about outdated ranks", function()
        return Flag("whisperGroup")
    end, function(value)
        SetFlag("whisperGroup", value)
    end, "Whispers a party or raid member when they cast a rank their level can already replace. Off until you enable it. One spell per person every 20 minutes, with at least a minute between different reminders to that person.")
    api:AddNote("Group whispers only send when the client confirms a higher rank for that class and level. /xspell ignore <spellID> skips one rank. /xspell allow <spellID> puts it back.")

    api:AddButtonGroup({
        {
            text = "Clear whisper ignore list",
            width = 165,
            onClick = function()
                local db = DB()
                if db and type(db.ignoredAlly) == "table" then
                    wipe(db.ignoredAlly)
                end
                NS.Print("Group whisper ignore list cleared.")
            end,
        },
        {
            text = "Defaults",
            width = 110,
            onClick = ResetSpellDefaults,
        },
    })
end

NS.label = "Spell Ranks"
NS.ResetDefaults = ResetSpellDefaults
NS.ApplySettings = function()
    if NS.SyncEvents then
        NS.SyncEvents()
    end
    if NS.RefreshWindow then
        NS.RefreshWindow()
    end
end

do
    local core = _G.XiusCore
    if core and core.RegisterModule then
        core:RegisterModule("SpellRanks", NS)
    end
end

local function EnsureTabFrames(host)
    if not host then
        return nil
    end
    if not host.subTabFrames then
        local function MakeContainer()
            local frame = CreateFrame("Frame", nil, host)
            frame:SetAllPoints(host)
            frame:Hide()
            return frame
        end
        host.subTabFrames = {
            upgrades = MakeContainer(),
            kept = MakeContainer(),
            settings = MakeContainer(),
        }
    end
    NS.tabFrames = host.subTabFrames
    return host.subTabFrames
end

local function ShowActiveTabFrame(host, activeId)
    local frames = (host and host.subTabFrames) or NS.tabFrames
    if not frames then
        return
    end
    local target = activeId or "upgrades"
    if frames.upgrades then
        frames.upgrades:SetShown(target == "upgrades")
    end
    if frames.kept then
        frames.kept:SetShown(target == "kept")
    end
    if frames.settings then
        frames.settings:SetShown(target == "settings")
    end
end

Lib:RegisterModule({
    id = "SpellRanks",
    title = "Spell Ranks",
    menuTitle = "Spell Ranks",
    group = "Utilities & System",
    order = 70,
    noCache = true,
    hidePageTitle = true,
    activeSubTab = "upgrades",
    subTabs = {
        {
            id = "upgrades",
            width = 132,
            getText = function()
                local count = #(NS.rows or {})
                if count > 0 then
                    return "Upgrades (" .. count .. ")"
                end
                return "Upgrades"
            end,
        },
        {
            id = "kept",
            width = 136,
            getText = function()
                local count = NS.ProtectedCount and NS.ProtectedCount() or 0
                if count > 0 then
                    return "Kept Ranks (" .. count .. ")"
                end
                return "Kept Ranks"
            end,
        },
        {
            id = "settings",
            width = 120,
            text = "Settings",
        },
    },
    getSubTabStatus = function()
        if NS.StatusLine then
            return NS.StatusLine()
        end
        return ""
    end,
    onSubTabChanged = function(tabId)
        ShowActiveTabFrame(nil, tabId)
    end,
    defaults = NS.DEFAULTS,
    getDB = function()
        return DB()
    end,
    onResetDefaults = ResetSpellDefaults,
    buildContent = function(host, api, spec, tabId)
        local subTab = tabId or (spec and spec.activeSubTab) or "upgrades"
        local frames = EnsureTabFrames(host)
        local targetFrame = frames and frames[subTab]
        local prevParent = api.parent
        if targetFrame then
            api.parent = targetFrame
        end
        if subTab == "upgrades" and NS.BuildUpgradesTab then
            NS.BuildUpgradesTab(targetFrame or host, api)
        elseif subTab == "kept" and NS.BuildKeptTab then
            NS.BuildKeptTab(targetFrame or host, api)
        else
            BuildSettingsTab(targetFrame or host, api)
        end
        api.parent = prevParent
        ShowActiveTabFrame(host, subTab)
    end,
})
