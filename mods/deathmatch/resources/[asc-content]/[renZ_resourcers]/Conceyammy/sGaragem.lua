--[[

     ██╗   ██╗ █████╗ ███╗   ███╗███╗   ███╗██╗   ██╗     
	 ╚██╗ ██╔╝██╔══██╗████╗ ████║████╗ ████║╚██╗ ██╔╝     
	  ╚████╔╝ ███████║██╔████╔██║██╔████╔██║ ╚████╔╝      
	   ╚██╔╝  ██╔══██║██║╚██╔╝██║██║╚██╔╝██║  ╚██╔╝       
		██║   ██║  ██║██║ ╚═╝ ██║██║ ╚═╝ ██║   ██║███████╗
		╚═╝   ╚═╝  ╚═╝╚═╝     ╚═╝╚═╝     ╚═╝   ╚═╝╚══════╝
                                                     
				» CopyRight © 2020
			» Script feito por » Yammy_#9999																			
]]--

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Save Date             ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

function passarGaragem(source)
    if getElementType(source) == "player" then
        local result = dbPoll(dbQuery(database, "SELECT * FROM playersConce"), -1)
        local conce = {}
        if (#result > 0) then
            for _, v in ipairs(result) do
                if v["Conta"] == getAccountName(getPlayerAccount(source)) and #v["Conta"] > 0 then
                    local owner = v["Conta"]
                    local model = v["Model"]
                    local state = v["Estado"]
                    local vName = v["Veiculo"]
                    table.insert(conce, {o = owner, m = model, s = state, n = vName})
                end
            end
        end
        if (#conce > 0) then
            triggerClientEvent(source, "Yammy.passarGaragem", source, conce)
        else
            return false
        end
    end
end
addEvent("Yammy.changeEventG", true)
addEventHandler("Yammy.changeEventG", root, passarGaragem)


--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Códigos               ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

local vehicleConces = {} 

function carregarDados()
    -- local file = fileExists("license.lua")
    -- if not file then
    --     outputDebugString("[Yammy] O arquivo 'license.luac' não existe!", 1, 255, 0, 0)
    --     cancelEvent()
    -- end
    local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce"), -1)
    if query and #query > 0 then
        for i, v in ipairs(query) do
            if v["Estado"] == "Livre" then
                dbExec(database, "UPDATE playersConce SET Estado = ?", "Garagem")
            end
        end
    end

    for i, v in ipairs(Config["GARAGEM"]) do
        local markerFalso = createMarker(v.x, v.y, v.z -1.6, "cylinder", 1.2, 115, 0, 0, 255)
        local markerReal = createMarker(v.x, v.y, v.z, "cylinder", 1.5, 0, 0, 0, 0)
        local blip = createBlipAttachedTo(markerReal, v.blip, 4, 255, 255, 255, 255, 1)
        
        addEventHandler("onMarkerHit", markerReal, 
            function(source)
                triggerClientEvent(source, "Yammy.openGaragem", source)
            end
        )
    end
end
addEventHandler("onResourceStart", getResourceRootElement(getThisResource()), carregarDados)

addEvent("Yammy.addVeh", true)
addEventHandler("Yammy.addVeh", root,
    function(source, model)
        local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Conta = ?", getAccountName(getPlayerAccount(source))), -1)

        if query and #query > 0 then
            if vehicleConces[source] then
                if isPedInVehicle(source) then
                    local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(vehicleConces[source], true)
                    local conceSQL = {
                        vehLife = getElementHealth(vehicleConces[source]),
                    
                        vehColor = {
                            r1, g1, b1, 
                            r2, g2, b2, 
                            r3, g3, b3,
                        },
                    
                        vehTunning = {},
                        vehUpgrade = {},
                    }

                    destroyElement(vehicleConces[source])
                    vehicleConces[source] = nil
                    
                    removeElementData(source, "Yammy.vehicleBank")

                    dxMsg(source, "O seu veículo foi colocado na garagem com sucesso!", "success")
                    dbExec(database, "UPDATE playersConce SET Estado = ?, Dados = ? WHERE Conta = ? AND Model = ?", "Garagem", toJSON(conceSQL), getAccountName(getPlayerAccount(source)), model)
                else
                    dxMsg(source, "Entre dentro de um veículo para tentar novamente.", "info")
                end
            else
                dxMsg(source, "Você não possui um veículo fora da garagem!", "info")
            end
        end
    end
)

addEvent("Yammy.removeVeh", true)
addEventHandler("Yammy.removeVeh", root,
    function(source, model)
        if not isPedInVehicle(source) then
            local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Conta = ?", getAccountName(getPlayerAccount(source))), -1)

            if query and #query > 0 then
                if not vehicleConces[source] then
                    for i = 1, #query do
                        if query[i]["Model"] == model then
                            life = fromJSON(query[i]["Dados"])["vehLife"]
                            color = fromJSON(query[i]["Dados"])["vehColor"]
                            chassi = query[i]["Chassi"]
                        end
                    end

                    local x, y, z = getElementPosition(source)

                    vehicleConces[source] = createVehicle(model, x, y, z)
                    warpPedIntoVehicle(source, vehicleConces[source])
                    
                    setElementHealth(vehicleConces[source], life)
                    setVehicleColor(vehicleConces[source], color[1], color[2], color[3], color[4], color[5], color[6], color[7], color[8], color[9])
                    
                    setElementData(vehicleConces[source], "Yammy.vehicleBank", chassi)

                    dxMsg(source, "O seu veículo foi retirado da garagem com sucesso!", "success")
                    dbExec(database, "UPDATE playersConce SET Estado = ? WHERE Conta = ? AND Model = ?", "Livre", getAccountName(getPlayerAccount(source)), model)
                else
                    dxMsg(source, "Você já possui um veículo fora da garagem!", "info")
                end
            end
        else
            dxMsg(source, "Você não pode retirar um veículo dentro de outro veículo.", "info")
        end
    end
)

addCommandHandler(Config["SELL"],
    function(source, _, id)
        if getElementType(source) == "player" then
            local model = getElementModel(getPedOccupiedVehicle(source))
            if id then
                local pID = getPlayerID(tonumber(id))
                if pID then
                    local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Model = ?", tonumber(model)), -1)
                    if query and #query > 0 then
                        for i = 1, #query do
                            if query[i]["Chassi"] == getElementData(vehicleConces[source], "Yammy.vehicleBank") then
                                local query_02 = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Model = ? AND Chassi = ?", tonumber(model), query[i]["Chassi"]), -1)
                                if query and #query_02 > 0 then
                                    dbExec(database, "DELETE FROM playersConce WHERE Model = ? AND Chassi = ?", tonumber(model), query[i]["Chassi"])
                                    dbExec(database, "UPDATE playersConce SET Conta = ? WHERE Model = ? and Chassi =?", getAccountName(getPlayerAccount(pID)), tonumber(model), query[i]["Chassi"])
                                end
                            end
                        end
                    end
                else
                    dxMsg(source, "O(A) ID inserido não foi encontrado!", "warning")
                end
            else
                dxMsg(source, "Você não inseriu o ID do(a) jogador(a) desejado.", "info")
            end
        end
    end
)

function removeVehicleFromOwner(element, model)
    if element then
        if model then
            local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Model = ?", tonumber(model)), -1)
            if query and #query > 0 then
                for i = 1, #query do
                    if query[i]["Chassi"] == getElementData(vehicleConces[source], "Yammy.vehicleBank") then
                        local query_02 = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Model = ? AND Chassi = ?", tonumber(model), query[i]["Chassi"]), -1)
                        if query and #query_02 > 0 then
                            destroyElement(vehicleConces[source])
                            dbExec(database, "DELETE FROM playersConce WHERE Model = ? AND Chassi = ?", tonumber(model), query[i]["Chassi"])
                        else
                            outputDebugString("[Yammy] Veículo desejado não encontrado!")
                            return
                        end
                    else
                        outputDebugString("[Yammy] Veículo desejado não encontrado!")
                        return
                    end
                end
            end 
        else
            outputDebugString("[Yammy] Você não inseriu o Model (ID) do veículo.", 2)
        end
    else
        outputDebugString("[Yammy] Você não inseriu o Elemento (Source) do jogador.", 2)
    end
end

addEventHandler("onPlayerQuit", root,
    function()
        if source then
         if getElementType(source) == "player" then
                if vehicleConces[source] ~= nil then
                    local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce"), -1)
                    if query and #query > 0 then
                        for i, v in ipairs(query) do
                            if v["Estado"] == "Livre" then
                                dbExec(database, "UPDATE playersConce SET Estado = ? WHERE Conta = ?", "Garagem", getAccountName(getPlayerAccount(source)))
                                destroyElement(vehicleConces[source])
                                vehicleConces[source] = nil
                            end
                        end
                    end
                end
            end
        end
    end
)

addEvent("Yammy.bindLock", true)
addEventHandler("Yammy.bindLock", root, 
    function(source)
        if getElementType(source) == "player" then
            if vehicleConces[source] then
                local x, y, z = getElementPosition(source)
                local cx, cy, cz = getElementPosition(vehicleConces[source])
                if getDistanceBetweenPoints3D(x, y, z, cx, cy, cz) < 10 then
                    if isVehicleLocked(vehicleConces[source]) then
                        setVehicleLocked(vehicleConces[source], false)
                        dxMsg(source, "Você destrancou seu veículo!", "success")
                    else
                        setVehicleLocked(vehicleConces[source], true) 
                        dxMsg(source, "Você trancou seu veículo!", "success")
                    end
                else
                    dxMsg(source, "Você está muito longe do veículo desejado!", "warning")
                end
            else
                dxMsg(source, "Você não possui um veículo para ser trancado / destrancado!", "info")
            end
        end
    end
)

addEventHandler("onVehicleStartEnter", root, 
    function(source)
        for i, v in ipairs(getElementsByType("vehicle")) do
            local x, y, z = getElementPosition(source)
            local cx, cy, cz = getElementPosition(v)
            if getDistanceBetweenPoints3D(x, y, z, cx, cy, cz) < 20 then
                if isVehicleLocked(v) then
                    dxMsg(source, "O veículo está trancado! Destranque-o e tente novamente.", "warning")
                    cancelEvent()
                end
            end
        end
    end
)

addEventHandler("onVehicleStartExit", root, 
    function(source)
        if isVehicleLocked(getPedOccupiedVehicle(source)) then
            dxMsg(source, "O veículo está trancado! Destranque-o e tente novamente.", "warning")
            cancelEvent()
        end
    end
)