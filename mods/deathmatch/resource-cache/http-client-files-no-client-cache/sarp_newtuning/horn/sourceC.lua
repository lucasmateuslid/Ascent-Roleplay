horns = {
    "files/sounds/horn/1.mp3",
    "files/sounds/horn/2.mp3",
    "files/sounds/horn/3.mp3",
    "files/sounds/horn/4.mp3",
    "files/sounds/horn/5.mp3",
    "files/sounds/horn/6.mp3",
    "files/sounds/horn/7.mp3",
    "files/sounds/horn/8.mp3",
    "files/sounds/horn/9.mp3",
    "files/sounds/horn/10.mp3",
}

local sounds = {}
local soundTimers = {}

function getMaximumHorns()
    local val = 0
    if horns then 
        val = tonumber(#horns or 0)
    end 

    return val
end

addEventHandler("onClientPlayerVehicleExit", getRootElement(),
    function (vehicle, seat)
        if source == localPlayer and seat == 0 then
            if isElement(colshapeMaximum2) then
                destroyElement(colshapeMaximum2)
            end
        end
    end
)


function onHorn(button, press)
    if localPlayer.vehicle then 
        if not isElement(colshapeMaximum2) then
            colshapeMaximum2 = createColSphere(localPlayer.position, 32)
            colshapeMaximum2:attach(localPlayer)
        end

        if button == "h" and press then
            local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
            if tonumber(tuningData["horn"] or 0) > 0 then 
                if not isElement(sounds[localPlayer.vehicle]) then 
                    sounds[localPlayer.vehicle] = playSound3D(horns[tonumber(tuningData["horn"] or 0)], localPlayer.vehicle.position, true)
                    sounds[localPlayer.vehicle]:attach(localPlayer.vehicle)

                    if isTimer(soundTimers[localPlayer.vehicle]) then killTimer(soundTimers[localPlayer.vehicle]) end 
                    local players = getNearbyPlayerss()
                    soundTimers[localPlayer.vehicle] = setTimer(triggerLatentServerEvent, 500, 1, "syncHorn", 5000, false, localPlayer, players, localPlayer, true)
                end 

                cancelEvent()
            end 
        elseif button == "h" and not press then 
            local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
            if tonumber(tuningData["horn"] or 0) > 0 then 
                if isElement(sounds[localPlayer.vehicle]) then 
                    sounds[localPlayer.vehicle]:destroy()
                    sounds[localPlayer.vehicle] = nil 
                    collectgarbage("collect")

                    if isTimer(soundTimers[localPlayer.vehicle]) then killTimer(soundTimers[localPlayer.vehicle]) end 
                    local players = getNearbyPlayerss()
                    soundTimers[localPlayer.vehicle] = setTimer(triggerLatentServerEvent, 500, 1, "syncHorn", 5000, false, localPlayer, players, localPlayer, false)
                end 
                cancelEvent()
            end 
        end
    end 
end
addEventHandler("onClientKey", root, onHorn)

function playHornSound(e, state)
    if e.vehicle then 
        local tuningData = e.vehicle:getData("vehicle.tuningData") or {}
        if tonumber(tuningData["horn"] or 0) > 0 then 
            if state then 
                if not isElement(sounds[e.vehicle]) then 
                    sounds[e.vehicle] = playSound3D(horns[tonumber(tuningData["horn"] or 0)], e.vehicle.position, true)
                    sounds[e.vehicle]:attach(e.vehicle)
                end 
            else
                if isElement(sounds[e.vehicle]) then 
                    sounds[e.vehicle]:destroy()
                    sounds[e.vehicle] = nil 
                    collectgarbage("collect")
                    destroyElement(colshapeMaximum2)
                end 
            end 
        end 
    end 
end 
addEvent("playHornSound", true)
addEventHandler("playHornSound", root, playHornSound)

function getNearbyPlayerss()
    local players = getElementsWithinColShape(colshapeMaximum2, "player") 

    for k,v in pairs(players) do

        if v == localPlayer then 
            table.remove(players, k)
            break 
        end 
    end 

    return players
end
