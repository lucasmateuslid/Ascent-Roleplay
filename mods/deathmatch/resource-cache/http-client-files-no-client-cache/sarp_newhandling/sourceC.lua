addEventHandler("onClientVehicleEnter", root, 
    function(player, seat)
        if player == localPlayer and seat == 0 then 
            checkHandling(source)
        end 
    end 
)

addEventHandler("onClientVehicleExit", root, 
    function(player, seat)
        if player == localPlayer and seat == 0 then 
            checkHandling(source)
        end 
    end 
)

function checkHandling(vehicle)
    if vehicle then
        local data = handlingData[vehicle.model]

        if data then
            local realHandling = {}

            for k, v in pairs(data) do
                realHandling[k] = v
            end

            local tuningData = vehicle:getData("vehicle.tuningData")

            if data["tuningFlags"] and tuningData then
                for k, v in pairs(data["tuningFlags"]) do
                    if tuningData[k] then
                        local val = tuningData[k]
                        local val2 = data["tuningFlags"][k][val]

                        if val2 then
                            for k, v in pairs(val2) do
                                if realHandling[k] then 
                                    realHandling[k] = (realHandling[k] + v or 0) or 0
                                else 
                                    realHandling[k] = v 
                                end
                            end
                        end
                    end
                end
            end

            local nowHandling = getVehicleHandling(vehicle)
            for k,v in pairs(realHandling) do 
                if nowHandling[k] then 
                    if nowHandling[k] ~= v then 
                        setVehicleHandling(vehicle, k, v)
                        triggerLatentServerEvent("setVehicleHandling", 5000, false, localPlayer, vehicle, k, v)
                    end 
                end 
            end

            if tuningData["driveType"] and tuningData then
                local data = {
                    {"fwd"},
                    {"awd"},
                    {"rwd"},
                }
                
                setVehicleHandling(vehicle, "driveType", data[tuningData["driveType"]][1])
                triggerLatentServerEvent("setVehicleHandling", 5000, false, localPlayer, vehicle, "driveType", data[tuningData["driveType"]][1])
            end
        end
    end
end

function refreshHandling(vehicle)
    if vehicle then
        local data = handlingData[vehicle.model]

        if data then
            local realHandling = {}

            for k, v in pairs(data) do
                realHandling[k] = v
            end

            local tuningData = vehicle:getData("vehicle.tuningData")

            if data["tuningFlags"] and tuningData then
                for k,v in pairs(data["tuningFlags"]) do 
                    if tuningData[k] then 
                        local val = tuningData[k]
                        local val2 = data["tuningFlags"][k][val]

                        if val2 then 
                            for k,v in pairs(val2) do 
                                if realHandling[k] then 
                                    realHandling[k] = realHandling[k] + v
                                else 
                                    realHandling[k] = v 
                                end 
                            end 
                        end 
                    end
                end
            end

            local nowHandling = getVehicleHandling(vehicle)
            for k,v in pairs(realHandling) do 
                if nowHandling[k] then 
                    if nowHandling[k] ~= v then 
                        setVehicleHandling(vehicle, k, v)
                        triggerLatentServerEvent("setVehicleHandling", 5000, false, localPlayer, vehicle, k, v)
                    end 
                end 
            end 
        end
    end
end

function getVehicleMinimumHandlingData(vehicle, propertyName)
    if vehicle then 
        local data = handlingData[vehicle.model]
        if data and data[propertyName] then 
            return data[propertyName]
        else 
            return getVehicleHandling(vehicle)[propertyName]
        end 
    end 
end

function getVehicleMaximumHandlingData(vehicle, propertyName)
    if vehicle then 
        local data = handlingData[vehicle.model]
        if data and data[propertyName] then 
            local realHandling = {}

            for k,v in pairs(data) do 
                realHandling[k] = v
            end 

            if data["tuningFlags"] then 
                for k,v in pairs(data["tuningFlags"]) do 
                    local val = data["tuningFlags"][k]["maxLevel"]
                    local val2 = data["tuningFlags"][k][val]

                    if val2 then 
                        for k,v in pairs(val2) do 
                            if realHandling[k] then 
                                realHandling[k] = realHandling[k] + v
                            else 
                                realHandling[k] = v 
                            end 
                        end 
                    end 
                end 
            end 

            return realHandling[propertyName]
        else 
            return getVehicleHandling(vehicle)[propertyName]
        end 
    end 
end

function getVehicleMaximumTuningLevel(vehicle, tuningName)
    if vehicle then 
        local data = handlingData[vehicle.model]
        if data then 
            if data["tuningFlags"] and data["tuningFlags"][tuningName] then 
                return data["tuningFlags"][tuningName]["maxLevel"]
            end 
        end 
    end 

    return 0
end 