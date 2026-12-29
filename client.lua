local isAllowed = false

local weapons = {
    { hash = `WEAPON_UNARMED`, name = "UNARMED", type = "MELEE" },
    { hash = `WEAPON_PISTOL`, name = "PISTOL", type = "HANDGUN" },
    { hash = `WEAPON_COMBATPISTOL`, name = "COMBAT PISTOL", type = "HANDGUN" },
    { hash = `WEAPON_SMG`, name = "SMG", type = "SUBMACHINE GUN" },
    { hash = `WEAPON_CARBINERIFLE`, name = "CARBINE RIFLE", type = "ASSAULT RIFLE" },
    { hash = `WEAPON_PUMPSHOTGUN`, name = "PUMP SHOTGUN", type = "SHOTGUN" }
}

local currentIndex = 1
local lastWeapon = `WEAPON_UNARMED`

RegisterNetEvent('no-wheel-hud:setAccess', function(status)
    isAllowed = status
end)

CreateThread(function()
    TriggerServerEvent('no-wheel-hud:checkAccess')
end)

local function ShowWeaponBox(status, weaponName, weaponType)
    SendNUIMessage({
        action = "show",
        status = status,
        name = weaponName,
        type = weaponType
    })
end

local function EquipByIndex(index)
    local ped = PlayerPedId()
    local selected = weapons[index]
    if not selected then return end

    if selected.hash == `WEAPON_UNARMED` then
        local prevName = "WEAPON"
        local prevType = "FIREARM"
        for _, w in ipairs(weapons) do
            if w.hash == lastWeapon then
                prevName = w.name
                prevType = w.type
            end
        end
        SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
        if lastWeapon ~= `WEAPON_UNARMED` then
            ShowWeaponBox("HOLSTERED", prevName, prevType)
        end
        lastWeapon = `WEAPON_UNARMED`
    elseif HasPedGotWeapon(ped, selected.hash, false) then
        SetCurrentPedWeapon(ped, selected.hash, true)
        ShowWeaponBox("EQUIPPED", selected.name, selected.type)
        lastWeapon = selected.hash
    end
end

local function CycleWeapon(direction)
    local ped = PlayerPedId()
    local checked = 0
    repeat
        currentIndex = currentIndex + direction
        if currentIndex > #weapons then currentIndex = 1 end
        if currentIndex < 1 then currentIndex = #weapons end
        checked = checked + 1
    until weapons[currentIndex].hash == `WEAPON_UNARMED` or HasPedGotWeapon(ped, weapons[currentIndex].hash, false) or checked >= #weapons

    EquipByIndex(currentIndex)
end

CreateThread(function()
    while true do
        if isAllowed then
            Wait(0)
            HideHudComponentThisFrame(19)
            HideHudComponentThisFrame(20)
            DisableControlAction(0, 37, true)
            BlockWeaponWheelThisFrame()

            if IsControlJustPressed(0, 175) then
                CycleWeapon(1)
            elseif IsControlJustPressed(0, 174) then
                CycleWeapon(-1)
            end
        else
            Wait(1000)
        end
    end
end)
