local ccChat = nil
local ok, result = pcall(function() return exports['cc-chat'] end)
if ok then
    ccChat = result
else
    print("[RestrictVehicles] WARNING: cc-chat export not available. Chat messages will not be shown.")
end

local CHECK_INTERVAL = 1000   -- ms between vehicle checks
local CONTROL_WAIT   = 500    -- ms to wait for network entity control transfer

-- Detect when a player enters a vehicle (fires server event only on entry, not every second)
Citizen.CreateThread(function()
    local wasInVehicle = false

    while true do
        Citizen.Wait(CHECK_INTERVAL)

        local playerPed = PlayerPedId()
        local isInVehicle = IsPedInAnyVehicle(playerPed, false)

        if isInVehicle and not wasInVehicle then
            local vehicle = GetVehiclePedIsIn(playerPed, false)
            local vehicleModel = GetEntityModel(vehicle)
            local vehicleName = GetDisplayNameFromVehicleModel(vehicleModel):lower()

            -- Notify server to check access
            TriggerServerEvent("restrictVehicles:checkVehicleAccess", vehicleName)
        end

        wasInVehicle = isInVehicle
    end
end)

-- Client-side event to deny vehicle access
RegisterNetEvent("restrictVehicles:denyAccess")
AddEventHandler("restrictVehicles:denyAccess", function(groupName)
    local playerPed = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(playerPed, false)
    local timestamp = ccChat and ccChat:getTimestamp() or ""
    local subtitle  = "~r~SERVER"
    local color     = "FF0000"
    local icon      = "fa-duotone fa-solid fa-circle-xmark"

    if vehicle and vehicle ~= 0 then
        -- Delete the vehicle
        NetworkRequestControlOfEntity(vehicle)
        Citizen.Wait(CONTROL_WAIT)
        SetEntityAsMissionEntity(vehicle, true, true)
        DeleteVehicle(vehicle)

        -- Send message to client
        if ccChat then
            TriggerEvent('chat:addMessage', { templateId = 'ccChat', multiline = false, args = { color, icon, subtitle, timestamp, {"You do not have permission to drive this " .. groupName .. " vehicle! The vehicle has been removed."} } })
        end
    end
end)
