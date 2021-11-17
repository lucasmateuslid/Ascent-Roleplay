addEvent("Suspiro.algemarJogador",true)
addEventHandler ( "Suspiro.algemarJogador", getRootElement(), function(source, player)

    local cx, cy, cz = getElementPosition(player)
    local px, py, pz = getElementPosition(source)
    local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)
    local algemado = getElementData(player, "Suspiro.Algemado") or false

    if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end

    if (algemado) == false then
        toggleAllControls(player, false)
        setElementFrozen(player, true)
        setPedAnimation(player, "GRAVEYARD", "mrnM_loop", -1, true, false, false, false)

        setElementData(player, "Suspiro.Algemado", true)
        exports.infobox:addBox(player, "info", "Você foi algemado por "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
    else
        toggleAllControls(player, true)
        setElementFrozen(player, false)
        setPedAnimation(player, false)

        setElementData(player, "Suspiro.Algemado", false)
        exports.infobox:addBox(player, "info", "Você foi desalgemado por "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
    end

end)

addCommandHandler("ag", function(source, player, id)

    if source and id then
        local idPlayer = tonumber(id)
        if not idPlayer then return end
        local player = getPlayerID(idPlayer)
        if player then
            local cx, cy, cz = getElementPosition(player)
            local px, py, pz = getElementPosition(source)
            local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)
            local algemado = getElementData(player, "Suspiro.Algemado") or false

            if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end

            if (algemado) == false then
                toggleAllControls(player, false)
                setElementFrozen(player, true)
                setPedAnimation(player, "GRAVEYARD", "mrnM_loop", -1, true, false, false, false)

                setElementData(player, "Suspiro.Algemado", true)
                exports.infobox:addBox(player, "info", "Você foi algemado por "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
            else
                toggleAllControls(player, true)
                setElementFrozen(player, false)
                setPedAnimation(player, false)

                setElementData(player, "Suspiro.Algemado", false)
                exports.infobox:addBox(player, "info", "Você foi desalgemado por "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
            end
        end
    end




end)



addEvent("Suspiro.payPlayerMoney", true)
addEventHandler("Suspiro.payPlayerMoney", root, function(source, valor, id)
    if (id) then
        local idPlayer = tonumber(id)
        if idPlayer then
            local target = getPlayerID(idPlayer)
            if target then
                local carteira = getPlayerMoney(source)
                local grana = tonumber(valor)
                if grana < 1 then exports.infobox:addBox(source, "error", "Insira um valor maior que $1.") return end
                if carteira >= grana then
                    takePlayerMoney(source, grana)
                    setElementData(source, "receiverInteraction", false)
                    removeElementData(source, "receiverInteraction")
                    exports.infobox:addBox(source, "success", "Você enviou $"..convertNumber(grana).." de "..removeHex(getPlayerName(target)).." ["..(getElementData(target, config['serverInfo']['id']) or 0).."].")

                    givePlayerMoney(target, grana)
                    exports.infobox:addBox(target, "info", "Você recebeu $"..convertNumber(grana).." de "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
                else
                    exports.infobox:addBox(source, "error", "Dinheiro insuficiente.")
                end
            end
        end
    end
end)

addEvent("Suspiro.abordarJogador",true)
addEventHandler ( "Suspiro.abordarJogador", getRootElement(), function(source, player)
    local cx, cy, cz = getElementPosition(player)
    local px, py, pz = getElementPosition(source)
    local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

    if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end

    for slot = 0, 12 do
        local Armas = getPedWeapon ( player, slot )
        local Municao = getPedTotalAmmo ( player, slot )
        if Armas > 0 then
            if Municao > 0 then
                weapon_nome = getWeaponNameFromID ( Armas )
                outputChatBox ("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador possui "..weapon_nome.." ["..Municao.."].", source, 255, 255, 255, true )
            end
        end
    end
end)



VeiculoPolicial = {}

addEventHandler ('onPlayerVehicleEnter', root, function(vei, assento, vitima)
    VeiculoPolicial[source] = vei
end)

addCommandHandler("rv", function(source, cmd, id)
    if source and id then
        local idPlayer = tonumber(id)
        if not idPlayer then return end
        local player = getPlayerID(idPlayer)
        if player then
            local cx, cy, cz = getElementPosition(player)
            local px, py, pz = getElementPosition(source)
            local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)
            local colocado = getElementData(player, "Suspiro.noVeiculo") or false
            if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end
            if VeiculoPolicial[source] then
                local viatura = VeiculoPolicial[source]
                if viatura then
                    local RotVX, RotVY, RotVZ = getElementRotation(viatura)
                    local PosX, PosY, PosZ = getElementPosition(player)
                    if (colocado) == true then
                        detachElements (player, viatura)
                        setPedAnimation(player, false)
                        setElementPosition(player, PosX, PosY + 2, PosZ)

                        setElementData(player, "Suspiro.noVeiculo", false)
                        removeElementData(player, "Suspiro.noVeiculo")
                        exports.infobox:addBox(player, "info", ""..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."] te removeu do veiculo.")


                    else
                       attachElements(player, viatura)
                       setPedAnimation(player, "ped", "CAR_dead_LHS", false, false)
                       setElementRotation(player, RotVX, RotVY, RotVZ + 65)

                       setElementData(player, "Suspiro.noVeiculo", true)
                       exports.infobox:addBox(player, "info", ""..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."] te colocou no veiculo.")


                    end
                end
            end
        end
    end
end
)

addEvent("Suspiro.colocarNoVeiculo",true)
addEventHandler ( "Suspiro.colocarNoVeiculo", getRootElement(), function(source, player)

    local cx, cy, cz = getElementPosition(player)
    local px, py, pz = getElementPosition(source)
    local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)
    local colocado = getElementData(player, "Suspiro.noVeiculo") or false
    if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end

    if VeiculoPolicial[source] then
        local viatura = VeiculoPolicial[source]
        if viatura then
            local RotVX, RotVY, RotVZ = getElementRotation(viatura)
            local PosX, PosY, PosZ = getElementPosition(player)
            if (colocado) == false then
                attachElements(player, viatura, 0.2, -1.5, 0, 0,0,90)
                setPedAnimation(player, "ped", "CAR_dead_LHS", false, false)
                setElementRotation(player, RotVX, RotVY, RotVZ + 65)

                setElementData(player, "Suspiro.noVeiculo", true)
                exports.infobox:addBox(player, "info", ""..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."] te colocou no veiculo.")
            else
                detachElements (player, viatura)
                setPedAnimation(player, false)
                setElementPosition(player, PosX, PosY + 2, PosZ)

                setElementData(player, "Suspiro.noVeiculo", false)
                removeElementData(player, "Suspiro.noVeiculo")
                exports.infobox:addBox(player, "info", ""..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."] te removeu do veiculo.")
            end
        end
    end

end)


addEvent("Suspiro.apreenderIlegais",true)
addEventHandler ( "Suspiro.apreenderIlegais", getRootElement(), function(source, player, type)

    local cx, cy, cz = getElementPosition(player)
    local px, py, pz = getElementPosition(source)
    local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)
    local colocado = getElementData(player, "Suspiro.noVeiculo") or false
    if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end

    if type == "arma" then
        takeAllWeapons(player)

        exports.infobox:addBox(player, "info", "Suas armas foram apreendidas por "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
        exports.infobox:addBox(source, "success", "Os armamentos de "..removeHex(getPlayerName(player)).." ["..(getElementData(player, config['serverInfo']['id']) or 0).."] foram apreendidos.")
    elseif type == "porte" then
        local porte = getElementData(player, config['Interactions'].porte) or false
        if (porte == false) then exports.infobox:addBox(source, "error", "O jogador não possui porte de armas.") return end

        setElementData(player, config['Interactions'].porte, false)
        removeElementData(player, config['Interactions'].porte)

        exports.infobox:addBox(player, "info", "Seu porte foi apreendido por "..removeHex(getPlayerName(source)).." ["..(getElementData(source, config['serverInfo']['id']) or 0).."].")
        exports.infobox:addBox(source, "success", "O porte de "..removeHex(getPlayerName(player)).." ["..(getElementData(player, config['serverInfo']['id']) or 0).."] foi apreendido.")
    end

end)

local Mascara = { }

addEvent("Suspiro.encapuzarJogador",true)
addEventHandler ( "Suspiro.encapuzarJogador", getRootElement(), function(source, player)

    local cx, cy, cz = getElementPosition(player)
    local px, py, pz = getElementPosition(source)
    local distancia	= getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

    if distancia > 5 then exports.infobox:addBox(player, "info", "Chegue mais perto do jogador.") return end

    if not isElement(Mascara[player]) then
        Mascara[player] = createObject(1455, cx, cy, cz)
        exports['pAttach']:attach(Mascara[player], player, 8, 0, 0.60, 0.25, -90, -23, 0)

        triggerClientEvent(player, "Suspiro.openCapuzDX", player)
        exports.infobox:addBox(source, "success", "Você encapuzou "..removeHex(getPlayerName(player)).." ["..(getElementData(player, config['serverInfo']['id']) or 0).."]")
    else
        if isElement(Mascara[player]) then
         destroyElement(Mascara[player])
        end
        Mascara[player] = {}
        triggerClientEvent(player, "Suspiro.openCapuzDX", player)
        exports.infobox:addBox(source, "success", "Você removeu o capuz de "..removeHex(getPlayerName(player)).." ["..(getElementData(player, config['serverInfo']['id']) or 0).."]")
    end

end)

setTimer(function()
    for i,v in ipairs(getElementsByType("player")) do
        local algemado = getElementData(v, "Suspiro.Algemado") or false
        local colocado = getElementData(v, "Suspiro.noVeiculo") or false
        if (algemado) == true and (colocado) == false then
            toggleAllControls(v, false)
            setElementFrozen(v, true)
            setPedAnimation(v, "GRAVEYARD", "mrnM_loop", -1, true, false, false, false)
        end
    end
end, 1000, 0)


addEvent("Suspiro.Jogador",true)
addEventHandler ( "Suspiro.revistarJogador", getRootElement(), function(source, player)
    if isElement(source) and isElement(player) then
        if not isPedInVehicle(source) then
        local money = getPlayerMoney(player)
        local weaponType = getPedWeapon ( source )
            if weaponType == 0 or weaponType == 28 then
                exports.infobox:addBox(source, "error", "Você está desarmado.") return end
            outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador "..removeHex(getPlayerName(player)).." "..config['serverInfo']['cor'][4].."["..(getElementData(player, config['serverInfo']['id']) or 0).."] #ffffffpossui $"..convertNumber(math.floor(money)).."#ffffff.", source, 255, 255, 255, true)
            outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador "..removeHex(getPlayerName(source)).." "..config['serverInfo']['cor'][4].."["..(getElementData(source, config['serverInfo']['id']) or 0).."] #ffffffestá revistando você, passe $"..convertNumber(math.floor(money)).."#ffffff.", player, 255, 255, 255, true)
            setPedAnimation(source, "POLICE", "plc_drgbst_01", 3100, true, false, false, false)
        end
    end
end)

addCommandHandler("rev", function(source, cmd, id)
    if source and id then
        local idPlayer = tonumber(id)
        if not idPlayer then return end
        local player = getPlayerID(idPlayer)
        if player then
            local cx, cy, cz = getElementPosition(player)
            local px, py, pz = getElementPosition(source)
            local distancia = getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

            if isElement(source) and isElement(player) then
                if not isPedInVehicle(source) then
                    local money = getPlayerMoney(player)
                    local weaponType = getPedWeapon (source)
                        if weaponType == 0 or weaponType == 28 then
                            exports["infobox"]:addBox(source, "error", "Você esta desarmado.") return end
                        outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador "..removeHex(getPlayerName(player)).." "..config['serverInfo']['cor'][4].."["..(getElementData(player, config['serverInfo']['id']) or 0).."] #ffffffpossui $"..convertNumber(math.floor(money)).."#ffffff.", source, 255, 255, 255, true)
                        outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador "..removeHex(getPlayerName(source)).." "..config['serverInfo']['cor'][4].."["..(getElementData(source, config['serverInfo']['id']) or 0).."] #ffffffestá revistando você, passe $"..convertNumber(math.floor(money)).."#ffffff.", player, 255, 255, 255, true)
                        setPedAnimation(source, "POLICE", "plc_drgbst_01", 3100, true, false, false, false)
                end
            end
        end
    end
end)

function AgarrarSoltar(source, target)
    local ID = getElementData(target , config['serverInfo']['id']) or 0

    local rotpX = 0
    local rotpY = 0
    local rotpZ = getElementRotation(target)

    local rotvX,rotvY,rotvZ = getElementRotation(source)

    local rotX = rotpX - rotvX
    local rotY = rotpY - rotvY
    local rotZ = rotpZ - rotvZ

    local Agarrado = getElementData(target, "SS:Agarrado") or false

    if Agarrado == false then
        attachElements(target, source,  0, 0.5 , -0 , rotX, rotY, rotZ)
        setElementData(target,"SS:Agarrado",true)
        setPedAnimation(target, "kissing", "prtial_gngtlkA", false, false)
        exports.infobox:addBox(source, "info", "Você Soltou "..removeHex(getPlayerName(target)).." ["..(getElementData(target, config['serverInfo']['id']) or 0).."].")
    else
        detachElements(target)
        setElementData(target,"SS:Agarrado",false)
        setPedAnimation(target)
        exports.infobox:addBox(source, "info", "Você Agarrou "..removeHex(getPlayerName(target)).." ["..(getElementData(target, config['serverInfo']['id']) or 0).."].")
    end
end
addEvent ( "SS:Agarrar", true )
addEventHandler ( "SS:Agarrar", root, AgarrarSoltar)

addCommandHandler("cr", function(source, cmd, id)
    if source and id then
        local idPlayer = tonumber(id)
        if not idPlayer then return end
        local player = getPlayerID(idPlayer)
        if player then
            local cx, cy, cz = getElementPosition(player)
            local px, py, pz = getElementPosition(target)
            local distancia = getDistanceBetweenPoints3D(cx, cy, cz, px, py, pz)

            local Agarrado = getElementData(player, "SS:Agarrado") or false

            if Agarrado == false then
                attachElements(player, source, 0, 0.5, -0, rotX, rotY, rotZ)
                setElementData(player,"SS:Agarrado", true)
                setPedAnimation(player, "kissing", "prtial_gngtlkA", false, false)
                exports.infobox:addBox(source, "info", "Você Agarrou  "..removeHex(getPlayerName(player)).."["..(getElementData(player, config['serverInfo'][id]) or 0).."].")

            else
                detachElements(player)
                setElementData(player, "SS:Agarrado", false)
                setPedAnimation(player)
                exports.infobox:addBox(source, "info", "Você soltou "..removeHex(getPlayerName(target)).." ["..(getElementData(target, config['serverInfo']['id']) or 0).."].")
            end
        end
    end

end)


addEvent("Suspiro.KissSolicitation", true)
addEventHandler("Suspiro.KissSolicitation", root,
function (source, targetPlayer)

    if targetPlayer == source then return outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Você não pode se beijar.", source , 255, 255, 255, true) end
    local px, py, pz = getElementPosition(source)
    local rx, ry, rz = getElementPosition(targetPlayer)
    local distancia = getDistanceBetweenPoints3D(px, py, pz, rx, ry, rz)
    local solicitedID = getElementData(source, config['serverInfo']['id']) or 0

    if distancia > 4 then
        outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador está muito longe.", source , 255, 255, 255, true)
    else
        if (getElementData(targetPlayer, "kiss.solicitation") or 0) ~= 0 then exports.infobox:addBox(source, "info", "O jogador já possui uma solicitação de beijo.") return end
        outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Voce enviou uma solicitaçao de beijo para o jogador "..removeHex(getPlayerName(targetPlayer)).." "..config['serverInfo']['cor'][4].."["..(getElementData(targetPlayer, config['serverInfo']['id']) or 0).."] #ffffff.", source , 255, 255, 255, true)

        outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador "..removeHex(getPlayerName(source)).." "..config['serverInfo']['cor'][4].."["..(getElementData(source, config['serverInfo']['id']) or 0).."] #fffffflhe enviou uma solicitação de beijo.", targetPlayer , 255, 255, 255, true)
        outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Para responder digite '/aceitarb' #ffffffou '/recusarb'#ffffff.", targetPlayer , 255, 255, 255, true)
        setElementData (targetPlayer, "kiss.solicitation", tonumber(solicitedID))

        setTimer (function ()
            if (getElementData(targetPlayer, "kiss.solicitation") or 0) ~= 0 then
                setElementData (targetPlayer, "kiss.solicitation", (tonumber(0)))
            end
        end, 15000, 1)
    end

end
)

function aceitarBJ (source)
	local idOrName = getElementData(source, "kiss.solicitation") or 0
	local targetPlayer = getPlayerID(tonumber(idOrName))
	if idOrName == 0 then
		outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Você não tem nehuma solicitação de beijo pendente.", source , 255, 255, 255, true)
		return
	else
		local px1, py1, pz1 = getElementPosition(targetPlayer)
		local rx, ry, rz = getElementPosition(source)
		local distancia = getDistanceBetweenPoints3D(px1, py1, pz1, rx, ry, rz)
		if distancia < 3 then
			setElementPosition(source, px1, py1-1, pz1)
			setPedAnimation(source, "kissing", "grlfrd_kiss_02", -1, true, false, false, true)
			setPedAnimation(targetPlayer, "kissing", "playa_kiss_02", -1, true, false, false, true)
			setElementRotation(source, 0, 0, 0)
			setElementRotation(targetPlayer, 0, 0, 180)
			setElementData (source, "kiss.solicitation", (tonumber(0)))
			setTimer (function ()
				setPedAnimation(source, "kissing", "grlfrd_kiss_02", 0, false, false, false, false)
				setPedAnimation(targetPlayer, "kissing", "grlfrd_kiss_02", 0, false, false, false, false)
			end, 11000, 1)
		else
			outputChatBox("• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• O jogador está muito longe.", source , 255, 255, 255, true)
		end
	end
end
addCommandHandler ("aceitarb", aceitarBJ)


function RecusarBJ (source,targetPlayer, cmd)
	local idOrName = getElementData(source, "kiss.solicitation") or 0
	local targetPlayer = getPlayerID (tonumber(idOrName))
	if targetPlayer then
		setElementData (source, "kiss.solicitation", (tonumber(0)))
	end
end
addCommandHandler ("recusarb", RecusarBJ)

local Blip_Caido = {}

addEvent("SS:Curar_Jogador", true)
addEventHandler("SS:Curar_Jogador", root, function(source, target)

    if (getElementHealth(target) > 30) then exports.infobox:addBox(source, 'info', 'O jogador não está ferido.') return end

    local medico_X, medico_Y, medico_Z = getElementPosition ( source )
    local vitima_X, vitima_Y, vitima_Z = getElementPosition ( target )
    local dist = getDistanceBetweenPoints3D ( medico_X, medico_Y, medico_Z, vitima_X, vitima_Y, vitima_Z )
    local Xp = tonumber(getElementData(source, "Exp")) or 0
    local Recompensa = math.random(100, 450)
    local dinheiro = math.random(500, 1500)
    local curando = getElementData(source, "SS:Curando") or false

    if curando == false then
        setPedAnimation(source, "MEDIC", "CPR", 4500, true, false, false, false)
        setElementData(source, "SS:Curando", true)
        setTimer ( function()
            setElementData(source, "SS:Curando", false)
            givePlayerMoney(source, dinheiro)
            setElementData(source, "Exp", Xp + Recompensa)
            setPedAnimation(source,false)
            outputChatBox ( "• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Você curou o jogador "..removeHex(getPlayerName(target)).." "..config['serverInfo']['cor'][4].."["..(getElementData(target, config['serverInfo']['id']) or 0).."] #ffffffe recebeu "..config['serverInfo']['cor'][4].."$"..convertNumber(dinheiro).." #ffffffe "..config['serverInfo']['cor'][4].."+"..Recompensa.."#ffffff.", source, 255,255,255,true)

            takeAllWeapons(target)
            setElementHealth(target, 100)
            setCameraTarget(target)
            setPedAnimation(target, "FAT", "idle_tired", 5000, true, false, false)

            setTimer(function()
                setPedAnimation(target, false)
                toggleAllControls(target, true)
                setElementFrozen(target, false)
            end, 5000, 1)
            outputChatBox ( "• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Você foi curado por "..removeHex(getPlayerName(source)).." "..config['serverInfo']['cor'][4].."["..(getElementData(source, config['serverInfo']['id']) or 0).."]#ffffff.", target, 255,255,255,true)

            if isElement(Blip_Caido[target]) then
                destroyElement(Blip_Caido[target])
                Blip_Caido[target] = nil
            end

        end, 4500, 1 )
    else
        outputChatBox ( "• "..config['serverInfo']['cor'][4].."["..config['serverInfo']['name'].." info] #ffffff• Você já está curando um jogador.", source, 255,255,255,true)
    end

end)

function getPlayerID(id)
    for i, player in ipairs (getElementsByType("player")) do
        if getElementData(player, config['serverInfo']['id']) == id then
            return player
        end
    end
    return false
end

function removeHex(s)
    if type(s) == "string" then
        while(string.find(s, "#%x%x%x%x%x%x")) do
            s = string.gsub(s, "#%x%x%x%x%x%x","")
        end
    end
    return s
  end

function convertNumber ( number )
    local formatted = number
    while true do
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1.%2')
        if ( k==0 ) then
            break
        end
    end
    return formatted
end
