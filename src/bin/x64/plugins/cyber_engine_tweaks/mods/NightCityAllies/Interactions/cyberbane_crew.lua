-- Cyberbane: "Join my crew" on a Night City Allies companion of yours.
--
-- They become one of your crew in Cyberbane, called, kitted and ranked there like the rest, and leave Night City Allies
-- in the same moment the way its own Fire does it (your weapons back, sent off, free to be hired again later), so the
-- two mods never have the same person at once. Needs Cyberbane 2.8.2 or later; without it the choice never shows.
--
-- Every call into Night City Allies is guarded: when one of its calls is missing or fails (another version of it), the
-- choice still shows on the companion rather than the whole menu losing it without a word.

local told = false

local function crewDoor()
    local container = Game.GetScriptableSystemsContainer()
    if container == nil then
        return nil
    end
    return container:Get("CBCrewDoor")
end

-- A companion's answer, or `fallback` when this version of Night City Allies cannot give it.
local function ask(npc, method, fallback)
    local ok, value = pcall(function()
        return npc[method](npc)
    end)
    if ok and value ~= nil then
        return value
    end
    return fallback
end

-- Off Night City Allies' books, as its Fire button does: weapons back to V, out of the world if out, unhired.
local function leaveAllies(npc)
    local nca = GetMod("NightCityAllies")
    if nca ~= nil and nca.Equipment ~= nil then
        pcall(function()
            nca:Equipment():ReturnAllWeapons(npc:GetRecordID())
        end)
    end
    if ask(npc, "IsSpawned", false) then
        pcall(function() npc:Dismiss() end)
    end
    pcall(function() npc:SetAcquirable() end)
end

local function join(npc)
    local door = crewDoor()
    if door == nil then
        print("[Cyberbane] Join my crew: Cyberbane's crew door is not there (Cyberbane missing, or older than 2.8.2).")
        return
    end
    local record = ask(npc, "GetRecordID", nil)
    if record == nil then
        return
    end
    if not door:CanJoin(record) then
        door:SayWhyNot(record)
        return
    end
    -- The look they wear now, or the outfit picked for them here when they have no body yet.
    local look = ask(npc, "GetSelectedAppearance", CName.new(""))
    local body = ask(npc, "GetEntity", nil)
    if body ~= nil then
        pcall(function() look = body:GetCurrentAppearanceName() end)
    end
    local id = door:Join(record, look, ask(npc, "GetName", ""), CName.new("NightCityAllies"), ask(npc, "GetFriendship", 50))
    if id > 0 then
        leaveAllies(npc)
    end
end

-- Built each time the menu opens, so the words follow Cyberbane's language. Shown on every companion of yours who is a
-- person, in the squad or waiting at home; when they cannot come (crew full, switched off, already yours), choosing it
-- says why instead of the choice going missing.
return function(npc)
    local door = crewDoor()
    if not told then
        told = true
        print(door ~= nil and "[Cyberbane] Join my crew is on Night City Allies' companions."
                          or "[Cyberbane] Join my crew: Cyberbane's crew door is not there (Cyberbane missing, or older than 2.8.2).")
    end
    if door == nil or npc == nil or ask(npc, "IsMech", false) or ask(npc, "IsDrone", false) then
        return {}
    end
    -- Hired: in the squad or waiting at home. A version that cannot say counts them as hired.
    if not ask(npc, "IsSquad", true) and not ask(npc, "IsStandby", true) then
        return {}
    end
    local record = ask(npc, "GetRecordID", nil)
    local open = record ~= nil and door:CanJoin(record)
    return {
        {
            label = door:JoinLabel(),
            icon = TweakDBInterface.GetChoiceCaptionIconPartRecord("ChoiceCaptionParts.HandshakeIcon"),
            type = open and gameinteractionsChoiceType.Blueline or gameinteractionsChoiceType.AlreadyRead,
            callback = function(who)
                join(who)
            end
        }
    }
end
