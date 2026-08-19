local QBCore = exports['qb-core']:GetCoreObject()

CreateThread(function()
    for _, coords in ipairs(Config.Locations) do
        exports['qb-target']:AddBoxZone("PvPStash_" .. math.random(1, 99999), coords, 1.5, 1.5, {
            name = "PvPStash",
            heading = 0,
            debugPoly = false,
            minZ = coords.z - 1.0,
            maxZ = coords.z + 1.0,
        }, {
            options = {
                {
                    type = "client",
                    event = "qb-pvpstash:client:OpenStash",
                    icon = "fas fa-box",
                    label = "Open PvP Stash",
                },
            },
            distance = 2.0
        })
    end
end)

RegisterNetEvent('qb-pvpstash:client:OpenStash', function()
    TriggerServerEvent("inventory:server:OpenInventory", "stash", Config.StashName, {
        maxweight = Config.StashWeight,
        slots = Config.StashSlots,
    })
    TriggerEvent("inventory:client:SetCurrentStash", Config.StashName)
end)
