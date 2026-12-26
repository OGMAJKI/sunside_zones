local lastZone = nil
local isReady = false

local function getFormattedTime()
    return string.format('%02d:%02d', GetClockHours(), GetClockMinutes())
end

local function showZoneCard(zoneCode, coords)
    local zoneData = Config.Zones[zoneCode]
    local zoneLabel = zoneData and zoneData.label or GetLabelText(zoneCode)
    if not zoneLabel or zoneLabel == 'NULL' then
        zoneLabel = zoneCode
    end

    local streetName = ''
    if Config.ShowStreet then
        local streetHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
        streetName = GetStreetNameFromHashKey(streetHash) or ''
    end

    local statusLabel = zoneData and zoneData.status or Config.DefaultStatus.label
    local accentColor = zoneData and zoneData.color or Config.DefaultStatus.color

    SendNUIMessage({
        action = 'showZone',
        zone = zoneLabel,
        street = streetName,
        status = statusLabel,
        color = accentColor,
        time = Config.ShowGameTime and getFormattedTime() or '',
        duration = Config.DisplayDuration,
        position = Config.Position
    })
end

CreateThread(function()
    Wait(2000) -- Wait for NUI readiness / Bufor na załadowanie NUI
    isReady = true

    while true do
        local ped = PlayerPedId()
        if ped and ped ~= 0 and isReady then
            local coords = GetEntityCoords(ped)
            local zoneCode = GetNameOfZone(coords.x, coords.y, coords.z)

            if zoneCode ~= lastZone then
                lastZone = zoneCode
                showZoneCard(zoneCode, coords)
            end
        end

        Wait(Config.CheckInterval)
    end
end)

RegisterCommand('testzone', function()
    local coords = GetEntityCoords(PlayerPedId())
    showZoneCard(GetNameOfZone(coords.x, coords.y, coords.z), coords)
end, false)
