-- Vehicle restrictions based on Discord roles
-- Vehicle names must be lowercase to match the client-side :lower() normalization
local vehicleRestrictions = Config.vehicleRestrictions

-- Function to check if a player has a required Discord role
function hasDiscordRole(player, requiredRoleID)
    local ok, roles = pcall(function()
        return exports.zdiscord:getRoles(player)
    end)
    if not ok or not roles then
        print("[RestrictVehicles] ERROR: Failed to retrieve roles for player " .. tostring(player))
        return false
    end
    for _, role in pairs(roles) do
        if tostring(role) == requiredRoleID then
            return true
        end
    end
    return false
end

-- Event listener for vehicle entry check
RegisterNetEvent("restrictVehicles:checkVehicleAccess")
AddEventHandler("restrictVehicles:checkVehicleAccess", function(vehicleName)
    local player = source

    for groupName, data in pairs(vehicleRestrictions) do
        for _, restrictedVehicle in pairs(data.vehicles) do
            if vehicleName == restrictedVehicle then
                if hasDiscordRole(player, data.roleID) then
                    -- Access granted; no action needed
                else
                    print("[RestrictVehicles] Player " .. tostring(player) .. " denied access to " .. vehicleName .. " (" .. groupName .. ")")
                    TriggerClientEvent("restrictVehicles:denyAccess", player, groupName)
                end
                return
            end
        end
    end
end)
