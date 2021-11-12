tuningMarkers = {
    {1057.1802978516, -896.59899902344, 43.081165313721},
    {1041.8533935547, -898.34283447266, 42.484001159668},
    {2910.1384277344, -697.21820068359, 10.420207977295},
}

tuningPrices = {
    --[[
    [tuningName] = {
        [level] = {price, isPP},
    },
    ]]
    ["engine"] = {
        [1] = {0, false},
        [2] = {5000000, false},
        [3] = {10000000, false},
        [4] = {15000000, false},
        [5] = {2000, true},
    },

    ["turbo"] = {
        [1] = {0, false},
        [2] = {50000000, false},
        [3] = {75000000, false},
        [4] = {100000000, false},
        [5] = {2000, true},
    },

    ["ecu"] = {
        [1] = {0, false},
        [2] = {50000000, false},
        [3] = {75000000, false},
        [4] = {100000000, false},
        [5] = {2000, true},
    },

    ["gearbox"] = {
        [1] = {0, false},
        [2] = {50000000, false},
        [3] = {75000000, false},
        [4] = {100000000, false},
        [5] = {2000, true},
    },

    ["suspension"] = {
        [1] = {0, false},
        [2] = {50000000, false},
        [3] = {75000000, false},
        [4] = {100000000, false},
        [5] = {2000, true},
    },

    ["brakes"] = {
        [1] = {0, false},
        [2] = {50000000, false},
        [3] = {75000000, false},
        [4] = {100000000, false},
        [5] = {2000, true},
    },

    ["weight"] = {
        [1] = {0, false},
        [2] = {50000000, false},
        [3] = {75000000, false},
        [4] = {100000000, false},
        [5] = {2000, true},
    },
}

tuningNames = {
    "Kiszerelés",
    "Alap",
    "Profi",
    "Verseny",
    "Chip",
}

tuningButtons = {
    {
        ["name"] = "Teljesítmény tuning",
        ["buttons"] = {
            {
                ["name"] = "Motor",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["engine"] or 1),
                            ["max"] = 5,
                            ["type"] = 1,
                            ["data"] = "engine",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["engine"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["engine"][val][1]
                                    local isPP = tuningPrices["engine"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["engine"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["engine"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Turbó",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["turbo"] or 1),
                            ["max"] = 5,
                            ["type"] = 1,
                            ["data"] = "turbo",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["turbo"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["turbo"][val][1]
                                    local isPP = tuningPrices["turbo"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["turbo"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["turbo"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "ECU",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["ecu"] or 1),
                            ["max"] = 4,
                            ["type"] = 1,
                            ["data"] = "ecu",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["ecu"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["ecu"][val][1]
                                    local isPP = tuningPrices["ecu"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["ecu"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["ecu"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Váltó",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["gearbox"] or 1),
                            ["max"] = 4,
                            ["type"] = 1,
                            ["data"] = "gearbox",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["gearbox"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["gearbox"][val][1]
                                    local isPP = tuningPrices["gearbox"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["gearbox"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["gearbox"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Felfüggesztés",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["suspension"] or 1),
                            ["max"] = 4,
                            ["type"] = 1,
                            ["data"] = "suspension",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["suspension"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["suspension"][val][1]
                                    local isPP = tuningPrices["suspension"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["suspension"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["suspension"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Fékek",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["brakes"] or 1),
                            ["max"] = 4,
                            ["type"] = 1,
                            ["data"] = "brakes",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["brakes"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["brakes"][val][1]
                                    local isPP = tuningPrices["brakes"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["brakes"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["brakes"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Súlycsökkentés",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["weight"] or 1),
                            ["max"] = 4,
                            ["type"] = 1,
                            ["data"] = "weight",

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["weight"] or 1)
                                local val = selectorCache["now"]
                                
                                if val ~= val1 then
                                    local price = tuningPrices["weight"][val][1]
                                    local isPP = tuningPrices["weight"][val][2]
                                    local playerMoney = getElementData(localPlayer, "char.Money")
                                    local playerPP = getElementData(localPlayer, "acc.premium")

                                    if isPP then
                                        if playerPP >= price then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["weight"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                        
                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            setElementData(localPlayer, "acc.premium", (playerPP-price))

                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elegendő Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            if playerMoney >= price then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["weight"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                                exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))
                                                exports.sarp_core:takeMoney(localPlayer, price, false)
                                                exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },
        },
    },
    {
        ["name"] = "Optikai Tuning",
        ["buttons"] = {
            {
                ["name"] = "Első lökhárító",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 14,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.14"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 14),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 14),
                            ["price"] = {7500000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.14"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 7500000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 14, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 7500000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },
            {
                ["name"] = "Hátsó lökhárító",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 15,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.15"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 15),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 15),
                            ["price"] = {7500000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.15"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 7500000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 15, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 7500000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },
            {
                ["name"] = "Küszöb",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 3,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.3"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 3),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 3),
                            ["price"] = {5000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.3"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 5000000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 3, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end                           
                            end,
                        }
                    )
                end,
            },
            {
                ["name"] = "Motorháztető",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 0,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.0"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 0),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 0),
                            ["price"] = {5000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.0"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 5000000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 0, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end                            
                            end,
                        }
                    )
                end,
            },
            {
                ["name"] = "Kerék",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 12,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.12"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 12),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 12),
                            ["price"] = {10000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.12"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 10000000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 12, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 10000000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end                               
                            end,
                        }
                    )
                end,
            },
            {
                ["name"] = "Spoiler",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 2,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.2"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 2),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 2),
                            ["price"] = {2000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.2"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 2000000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 2, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 2000000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end                             
                            end,
                        }
                    )
                end,
            },
            {
                ["name"] = "Kipufogó",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 13,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.13"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 13),
                            ["type"] = 2,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 13),
                            ["price"] = {5000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.13"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 5000000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 13, selectorCache["now"])
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end                             
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Hidraulika",

                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 9,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical.9"] or 0),
                            ["max"] = #getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 9),
                            ["type"] = 15,
                            ["specData"] = getVehicleCompatibleUpgrades(getPedOccupiedVehicle(localPlayer), 9),
                            ["price"] = {2000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["optical.9"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 2000000 then
                                            triggerLatentServerEvent("addOpticalTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 9, selectorCache["now"])
                                            
                                            if selectorCache["now"] > 0 then
                                                exports.sarp_core:takeMoney(localPlayer, 2000000, false)
                                            end
                                            exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end                                   
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end                             
                            end,
                        }
                    )
                end
            },
        },
    },
    {
        ["name"] = "Fényezés",
        ["buttons"] = {
            {
                ["name"] = "Szín 1",
                ["onEnter"] = function()
                    createPicker(
                        {
                            ["vehicle"] = getPedOccupiedVehicle(localPlayer),
                            ["colortype"] = "color1",
                            ["old"] = {
                                ["color"] = {getVehicleColor(getPedOccupiedVehicle(localPlayer), true)},
                                ["headlight"] = {getVehicleHeadLightColor(getPedOccupiedVehicle(localPlayer))},
                            },
                            ["price"] = {5000000, false},

                            ["onEnter"] = function()
                                local playerMoney = getElementData(localPlayer, "char.Money")

                                if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                    if playerMoney >= 5000000 then
                                        pickerData["old"] = nil

                                        triggerLatentServerEvent("updateVehicleColor", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), pickerData["colortype"], pickerData["color"])

                                        exports.sarp_hud:showInfobox("info", "Sikeresen megvásároltad az új színt.")
                                        exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                    else
                                        exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                end 
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Szín 2",
                ["onEnter"] = function()
                    createPicker(
                        {
                            ["vehicle"] = getPedOccupiedVehicle(localPlayer),
                            ["colortype"] = "color2",
                            ["old"] = {
                                ["color"] = {getVehicleColor(getPedOccupiedVehicle(localPlayer), true)},
                                ["headlight"] = {getVehicleHeadLightColor(getPedOccupiedVehicle(localPlayer))},
                            },
                            ["price"] = {5000000, false},
                            
                            ["onEnter"] = function()
                                local playerMoney = getElementData(localPlayer, "char.Money")

                                if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                    if playerMoney >= 5000000 then
                                        pickerData["old"] = nil
                                        triggerLatentServerEvent("updateVehicleColor", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), pickerData["colortype"], pickerData["color"])
                                        
                                        exports.sarp_hud:showInfobox("info", "Sikeresen megvásároltad az új színt.")
                                        exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                    else
                                        exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                end 
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Szín 3",
                ["onEnter"] = function()
                    createPicker(
                        {
                            ["vehicle"] = getPedOccupiedVehicle(localPlayer),
                            ["colortype"] = "color3",
                            ["old"] = {
                                ["color"] = {getVehicleColor(getPedOccupiedVehicle(localPlayer), true)},
                                ["headlight"] = {getVehicleHeadLightColor(getPedOccupiedVehicle(localPlayer))},
                            },
                            ["price"] = {5000000, false},
                            
                            ["onEnter"] = function()
                                local playerMoney = getElementData(localPlayer, "char.Money")

                                if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                    if playerMoney >= 5000000 then
                                        pickerData["old"] = nil
                                        triggerLatentServerEvent("updateVehicleColor", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), pickerData["colortype"], pickerData["color"])
                                        
                                        exports.sarp_hud:showInfobox("info", "Sikeresen megvásároltad az új színt.")
                                        exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                    else
                                        exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                end 
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Szín 4",
                ["onEnter"] = function()
                    createPicker(
                        {
                            ["vehicle"] = getPedOccupiedVehicle(localPlayer),
                            ["colortype"] = "color4",
                            ["old"] = {
                                ["color"] = {getVehicleColor(getPedOccupiedVehicle(localPlayer), true)},
                                ["headlight"] = {getVehicleHeadLightColor(getPedOccupiedVehicle(localPlayer))},
                            },
                            ["price"] = {5000000, false},
                            
                            ["onEnter"] = function()
                                local playerMoney = getElementData(localPlayer, "char.Money")

                                if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                    if playerMoney >= 5000000 then
                                        pickerData["old"] = nil
                                        triggerLatentServerEvent("updateVehicleColor", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), pickerData["colortype"], pickerData["color"])
                                        
                                        exports.sarp_hud:showInfobox("info", "Sikeresen megvásároltad az új színt.")
                                        exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                    else
                                        exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                end 
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Izzó szín",
                ["onEnter"] = function()
                    createPicker(
                        {
                            ["vehicle"] = getPedOccupiedVehicle(localPlayer),
                            ["colortype"] = "headlight",
                            ["old"] = {
                                ["color"] = {getVehicleColor(getPedOccupiedVehicle(localPlayer), true)},
                                ["headlight"] = {getVehicleHeadLightColor(getPedOccupiedVehicle(localPlayer))},
                            },
                            ["price"] = {5000000, false},
                            
                            ["onEnter"] = function()
                                local playerMoney = getElementData(localPlayer, "char.Money")

                                if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                    if playerMoney >= 5000000 then
                                        pickerData["old"] = nil
                                        triggerLatentServerEvent("updateVehicleColor", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), pickerData["colortype"], pickerData["color"])
                                        
                                        exports.sarp_hud:showInfobox("info", "Sikeresen megvásároltad az új színt.")
                                        exports.sarp_core:takeMoney(localPlayer, 5000000, false)
                                    else
                                        exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                end 
                            end,
                        }
                    )
                end,
            },
        },
    },
    {
        ["name"] = "Extrák",
        ["buttons"] = {
            {
                ["name"] = "LSD Ajtó",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["lsdDoor"] or 0),
                            ["max"] = 1,
                            ["type"] = 4,
                            ["lsdDoor"] = true,
                            ["price"] = {2000, true},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["lsdDoor"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local pp = getElementData(localPlayer, "acc.premium")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if val > 0 then
                                            if pp >= 2000 then
                                                tuningData["lsdDoor"] = val
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)

                                                exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                                setElementData(localPlayer, "acc.premium", (pp-2000))
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég Prémium Pontod.")
                                            end
                                        else
                                            tuningData["lsdDoor"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)

                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Paintjob",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["paintjob"] or 0),
                            ["max"] = exports.sarp_paintjobs:getVehiclePaintjobs(getPedOccupiedVehicle(localPlayer)),
                            ["type"] = 7,
                            ["paintjob"] = true,
                            ["price"] = {1000, true},
                            
                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["paintjob"] or 0)
                                local val = selectorCache["now"]
                                
                                if val1 ~= val then
                                    local pp = getElementData(localPlayer, "acc.premium")

                                    if val > 0 then
                                        if pp >= 1000 then
                                            tuningData["paintjob"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            exports.sarp_paintjobs:setVehiclePaintjob(getPedOccupiedVehicle(localPlayer), val)

                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.paintjob", val)

                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                            setElementData(localPlayer, "acc.premium", (pp-1000))
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            tuningData["paintjob"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            exports.sarp_paintjobs:setVehiclePaintjob(getPedOccupiedVehicle(localPlayer), val)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Elsőkerék szélesség",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 3,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["frontwheel"] or 3),
                            ["max"] = 5,
                            ["type"] = 5,
                            ["specData"] = {
                                {"verynarrow", "Nagyon vékony", 1000000},
                                {"narrow", "Vékony", 1000000},
                                {"default", "Alap", 1000000},
                                {"wide", "Széles", 1000000},
                                {"verywide", "Nagyon széles", 1000000},
                            },
                            ["price"] = {1000000, false},
                            
                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["frontwheel"] or 3)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= selectorCache["specData"][val][3] then
                                            tuningData["frontwheel"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            triggerLatentServerEvent("setVehicleHandlingFlags", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 3, selectorCache["specData"][val][1])

                                            exports.sarp_core:takeMoney(localPlayer, selectorCache["specData"][val][3], false)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Hátsókerék szélesség",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 4,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["rearwheel"] or 3),
                            ["max"] = 5,
                            ["type"] = 5,
                            ["specData"] = {
                                {"verynarrow", "Nagyon vékony", 1000000},
                                {"narrow", "Vékony", 1000000},
                                {"default", "Alap", 1000000},
                                {"wide", "Széles", 1000000},
                                {"verywide", "Nagyon széles", 1000000},
                            },
                            ["price"] = {1000000, false},
                            
                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["rearwheel"] or 3)
                                local val = selectorCache["now"]
                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= selectorCache["specData"][val][3] then
                                            tuningData["rearwheel"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            triggerLatentServerEvent("setVehicleHandlingFlags", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), 4, selectorCache["specData"][val][1])

                                            exports.sarp_core:takeMoney(localPlayer, selectorCache["specData"][val][3], false)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Rendszám",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = localPlayer.vehicle.plateText,
                            ["type"] = 8,
                            ["price"] = {25000, true},

                            ["onEnter"] = function()
                                local val1 = localPlayer.vehicle.plateText
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local pp = getElementData(localPlayer, "acc.premium")

                                    if pp >= 25000 then
                                        triggerLatentServerEvent("setVehiclePlateText.tuning", 5000, false, localPlayer, localPlayer, localPlayer.vehicle, selectorCache["now"])

                                        setElementData(localPlayer, "acc.premium", (pp-25000))
                                        exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                    else
                                        exports.sarp_hud:showInfobox("error", "Nincs elég Prémium Pontod.")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Variáns",
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = getVehicleVariant(getPedOccupiedVehicle(localPlayer)),
                            ["max"] = 255,
                            ["type"] = 9,
                            ["specData"] = {
                                {"Gyári", 255},
                                {"Variáns 1", 0},
                                {"Variáns 2", 1},
                                {"Variáns 3", 2},
                                {"Variáns 4", 3},
                                {"Variáns 5", 4},
                                {"Variáns 6", 5},
                                {"Variáns 7", 6},
                            },
                            ["price"] = {25000000, false},

                            ["onEnter"] = function()
                                local val1 = selectorCache["old"]
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if val < 255 then
                                            if playerMoney >= 25000000 then
                                                selectorCache["old"] = selectorCache["now"]
                                                triggerLatentServerEvent("addVariantTuning", 5000, false, localPlayer, localPlayer.vehicle, selectorCache["now"])

                                                exports.sarp_core:takeMoney(localPlayer, 25000000, false)
                                                exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            selectorCache["old"] = selectorCache["now"]
                                            triggerLatentServerEvent("addVariantTuning", 5000, false, localPlayer, localPlayer.vehicle, selectorCache["now"])

                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Egyedi duda",
                
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["horn"] or 0),
                            ["max"] = getMaximumHorns(),
                            ["type"] = 10,
                            ["isHorn"] = true,
                            ["price"] = {50000, true},       
                            
                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["horn"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    local pp = getElementData(localPlayer, "acc.premium")

                                    if val > 0 then
                                        if pp >= 50000 then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["horn"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                            setElementData(localPlayer, "acc.premium", (pp-50000))
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["horn"] = val
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Nitró",
                
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["nitro"] or 0),
                            ["max"] = 1,
                            ["type"] = 11,
                            ["price"] = {3000000, false},
                            
                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["nitro"] or 0)
                                local val = selectorCache["now"]
                                
                                if val1 ~= val then
                                    local playerMoney = getElementData(localPlayer, "char.Money")

                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        if playerMoney >= 3000000 then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["nitro"] = val
                                            
                                            if tuningData["nitro"] == 1 then
                                                tuningData["nitroLevel"] = 1
                                            else
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.nitro.activated", false)
                                                tuningData["nitroLevel"] = 0
                                            end
                                            
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)                  
                                            exports.sarp_core:takeMoney(localPlayer, 3000000, false)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Backfire",

                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["backfire"] or 0),
                            ["max"] = 1,
                            ["type"] = 11,
                            ["price"] = {75000, true},
                            
                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["backfire"] or 0)
                                local val = selectorCache["now"]
                                
                                if val1 ~= val then
                                    local pp = getElementData(localPlayer, "acc.premium")

                                    if val > 0 then
                                        if pp >= 75000 then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                            tuningData["backfire"] = val
                                            
                                            setElementData(localPlayer, "acc.premium", (pp-75000))
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég Prémium Pontod.")
                                        end
                                    else
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            --if pp >= 75000 then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["backfire"] = val
                                                
                                                setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                                exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                            --else
                                                --exports.sarp_hud:showInfobox("error", "Nincs elég Prémium Pontod.")
                                            --end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Meghajtás",
                
                ["onEnter"] = function()
                    createSelector(
                        {
                            ["tuningID"] = 4,
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["driveType"] or 0),
                            ["max"] = 4,
                            ["type"] = 14,
                            ["price"] = {1000000, false},
                            ["specData"] = {
                                {"fwd", "Elsőkerék"},
                                {"awd", "Összkerék"},
                                {"rwd", "Hátsókerék"},
                            },

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["driveType"] or 0)
                                local val = selectorCache["now"]
                                
                                if val1 ~= val then
                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        local playerMoney = getElementData(localPlayer, "char.Money")

                                        if playerMoney >= 1000000 then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}

                                            tuningData["driveType"] = selectorCache["now"]
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)
                                    
                                            triggerLatentServerEvent("setVehicleHandling", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), "driveType", selectorCache["specData"][selectorCache["now"]][1])
                                            
                                            exports.sarp_core:takeMoney(localPlayer, 1000000, false)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end,
                        }
                    )
                end,
            },

            {
                ["name"] = "Fordulókör",

                ["onEnter"] = function()
                    createSelector(
                        {
                            ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["steeringLock"] or 0),
                            ["max"] = exports.sarp_newhandling:getVehicleMaximumTuningLevel(getPedOccupiedVehicle(localPlayer), "steeringLock"),
                            ["type"] = 13,
                            ["price"] = {1000000, false},

                            ["onEnter"] = function()
                                local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                local val1 = tonumber(tuningData["steeringLock"] or 0)
                                local val = selectorCache["now"]

                                if val1 ~= val then
                                    if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                        local playerMoney = getElementData(localPlayer, "char.Money")

                                        if playerMoney >= 1000000 then
                                            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}

                                            tuningData["steeringLock"] = selectorCache["now"]
                                            setElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData", tuningData)

                                            exports.sarp_newhandling:refreshHandling(getPedOccupiedVehicle(localPlayer))

                                            exports.sarp_core:takeMoney(localPlayer, 1000000, false)
                                            exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")
                                        else
                                            exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                    end
                                else
                                    exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                end
                            end
                        }
                    )
                end,
            },

            {
                ["name"] = "Air-ride",

                ["onEnter"] = function()
                    local val = tonumber((localPlayer.vehicle:getData("vehicle.tuningData") or {})["optical.9"] or 0)

                    if val == 0 then
                        createSelector(
                            {
                                ["now"] = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["airride"] or 0),
                                ["max"] = 1,
                                ["type"] = 16,
                                ["price"] = {10000000, false},
                                
                                ["onEnter"] = function()
                                    local tuningData = (getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})
                                    local val1 = tonumber(tuningData["airride"] or 0)
                                    local val = selectorCache["now"]
                                    
                                    if val1 ~= val then
                                        if tonumber(getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.owner")) == getElementData(localPlayer, "char.ID") or getElementData(localPlayer, "acc.adminLevel") >= 9 then
                                            local playerMoney = getElementData(localPlayer, "char.Money")

                                            if playerMoney >= 10000000 then
                                                local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}
                                                tuningData["airrideLevel"] = 3
                                                tuningData["airride"] = val
                                                localPlayer.vehicle:setData("vehicle.tuningData", tuningData)
                                                if selectorCache["now"] > 0 then
                                                    exports.sarp_core:takeMoney(localPlayer, 10000000, false)
                                                end
                                                exports.sarp_hud:showInfobox("info", "Sikeresen vásárlás.")    
                                            else
                                                exports.sarp_hud:showInfobox("error", "Nincs elég pénzed.")
                                            end
                                        else
                                            exports.sarp_hud:showInfobox("error", "Ez a kocsi nem a tiéd, így nem tuningolhatod!")
                                        end
                                    else
                                        exports.sarp_hud:showInfobox("warning", "Ez a tuning már be van szerelve a kocsidba.")
                                    end
                                end,
                            }
                        )
                    else
                        exports.sarp_hud:showInfobox("warning", "Hidraulika miatt nem szerelhetsz be Air-rideot!")
                    end
                end,
            },
        }
    },
}