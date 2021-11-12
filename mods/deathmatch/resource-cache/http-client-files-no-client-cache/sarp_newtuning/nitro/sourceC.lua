local isNitroActive
lastClickTick = getTickCount()
bindKey("n", "down", 
    function()
        if localPlayer.vehicle then 
            if localPlayer.vehicleSeat ~= 0  then 
                return 
            end 

            local now = getTickCount()
            local a = 1
            if now <= lastClickTick + a * 1000 then
                return
            end

            lastClickTick = getTickCount()

            local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
            if tonumber(tuningData["nitro"] or 0) == 1 then 
                if not isNitroActive then 
                    isNitroActive = true
                    localPlayer.vehicle:addUpgrade(1010)
                    setVehicleNitroLevel(localPlayer.vehicle, tuningData["nitroLevel"])
                    setVehicleNitroActivated(localPlayer.vehicle, true)
                    localPlayer.vehicle:setData("vehicle.nitro.activated", true)
                    addEventHandler("onClientRender", root, checkNitroLevel)
                    addEventHandler("onClientElementDestroy", localPlayer.vehicle, endNitro)
                end
            end 
        end 
    end 
)

function endNitro(veh)
    if isNitroActive then 
        isNitroActive = false
        removeEventHandler("onClientRender", root, checkNitroLevel)
        setVehicleNitroActivated(veh, false)
        setVehicleNitroLevel(veh, 0)
        removeVehicleUpgrade(veh, 1010)
        veh:setData("vehicle.nitro.activated", false)
        removeEventHandler("onClientElementDestroy", veh, endNitro)
    end 
end 

function stopNitro()
    if localPlayer.vehicle then 
        endNitro(localPlayer.vehicle)
    end 
end 

addEventHandler("onClientVehicleExit", root, 
    function(thePlayer, seat)
        if thePlayer == localPlayer and seat == 0 then 
            endNitro()
        end 
    end 
)

addEventHandler("onClientPlayerWasted", localPlayer, stopNitro)
addEventHandler("onClientResourceStop", resourceRoot, stopNitro)

bindKey("n", "up", stopNitro)

function checkNitroLevel()
    local tuningData = localPlayer.vehicle:getData("vehicle.tuningData") or {}
    setVehicleNitroLevel(localPlayer.vehicle, tuningData["nitroLevel"])
    setVehicleNitroActivated(localPlayer.vehicle, true)
end 