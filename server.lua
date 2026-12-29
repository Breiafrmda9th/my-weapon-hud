local allowedLicenses = {
    ["EF3J4CD5"] = true
}

RegisterNetEvent('no-wheel-hud:checkAccess', function()
    local src = source
    local allowed = false

    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if allowedLicenses[id] then
            allowed = true
            break
        end
    end

    TriggerClientEvent('no-wheel-hud:setAccess', src, allowed)
end)
