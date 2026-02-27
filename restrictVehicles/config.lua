-- Configuration for Restrict-Vehicles
-- Edit this file to add/remove vehicle groups and Discord role IDs.
-- Vehicle names must be lowercase (they are normalized client-side with :lower()).
-- Role IDs are Discord role snowflakes (as strings).

Config = {}

Config.vehicleRestrictions = {
    ["Doge"] = {
        roleID = "1153314665795960844",  -- Replace with your Discord role ID
        vehicles = { "11imp", "14charg", "14tahoe" }
    },
    ["Fan"] = {
        roleID = "1153314665795960849",  -- Replace with your Discord role ID
        vehicles = { "18tahoe", "18tau" }
    },
    ["test"] = {
        roleID = "333333333333333333",   -- Replace with your Discord role ID
        vehicles = { "police1", "police2", "police3" }
    }
}
