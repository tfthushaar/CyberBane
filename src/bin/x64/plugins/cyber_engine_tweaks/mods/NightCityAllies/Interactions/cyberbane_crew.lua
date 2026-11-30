-- Cyberbane: "Join my crew" on a Night City Allies companion of yours.
--
-- They become one of your crew in Cyberbane, called, kitted and ranked there like the rest, and leave Night City Allies
-- in the same moment the way its own Fire does it (your weapons back, sent off, free to be hired again later), so the
-- two mods never have the same person at once. Needs Cyberbane 2.8.2 or later; without it the choice never shows.

local function crewDoor()
    local container = Game.GetScriptableSystemsContainer()
    if container == nil then
        return nil
    end
    return container:Get("CBCrewDoor")
end

-- Off Night City Allies' books, as its Fire button does: weapons back to V, out of the world if out, unhired.
local function leaveAllies(npc)
    local nca = GetMod("NightCityAllies")
    if nca ~= nil and nca.Equipment ~= nil then
        pcall(function()
            nca:Equipment():ReturnAllWeapons(npc:GetRecordID())
        end)
    end
    if npc:IsSpawned() then
        npc:Dismiss()
    end
    npc:SetAcquirable()
end

local function join(npc)
    local door = crewDoor()
    if door == nil then
        return
    end
    local record = npc:GetRecordID()
    if not door:CanJoin(record) then
        door:SayWhyNot(record)
        return
    end
    -- The look they wear now, or the outfit picked for them here when they have no body yet.
    local look = npc:GetSelectedAppearance()
    local body = npc:GetEntity()
    if body ~= nil then
        look = body:GetCurrentAppearanceName()
    end
    local id = door:Join(record, look, npc:GetName(), CName.new("NightCityAllies"), npc:GetFriendship())
    if id > 0 then
        leaveAllies(npc)
    end
end

-- Built each time the menu opens, so the words follow Cyberbane's language. Shown on every companion of yours who is a
-- person, in the squad or waiting at home; when they cannot come (crew full, switched off, already yours), choosing it
-- says why instead of the choice going missing.
return function(npc)
    local door = crewDoor()
    if door == nil or npc == nil or npc:IsMech() or npc:IsDrone() then
        return {}
    end
    if not npc:IsSquad() and not npc:IsStandby() then
        return {}
    end
    local open = door:CanJoin(npc:GetRecordID())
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
