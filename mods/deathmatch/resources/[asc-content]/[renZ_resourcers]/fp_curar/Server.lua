Tempo_Reanimar = {}

function Remove_Colete (hitElement, Danos)
	setPedArmor(hitElement, getPedArmor(hitElement) -Danos)
end
addEvent("DNL:setPedAmor(Danos)", true)
addEventHandler("DNL:setPedAmor(Danos)", root, Remove_Colete)

	                               --=============================--
                                   -------- VERIFICAR HT PED -------
                                   --=============================--
function getHealthPlayer ()
	for i, player in pairs (getElementsByType("player")) do
		if getElementHealth(player) > 0 and getElementHealth(player) < 30 then
			if getElementData(player, "DNL:Derrubado") == false then
				setElementFrozen(player, true)
				setElementData(player, "DNL:Derrubado", true)
				removePedFromVehicle(player)
				setPedAnimation(player, "PED", "KO_shot_front", -1, false, false, false, true)
				triggerClientEvent(player, "DNL:HP_30", root)
				exports["infobox"]:addBox(player, "info", "Você está ferido chame '/193'   ")
						Tempo_Reanimar = setTimer(function()
					if getElementData(player, "DNL:Derrubado") == true then
						killPed(player)
						setElementFrozen(player, false )
						setElementData(player, "DNL:Derrubado", false)
						killPed(player)
				--		outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê não foi reanimado e morreu", player, 255,255,255,true)
					end
				end, 180000, 1)
			end
		end
		if getElementHealth(player) > 30 and getElementData(player, "DNL:Derrubado") == true then
			setElementData(player, "DNL:Derrubado", false)
			setPedAnimation(player, false)
			setElementFrozen(player, false )
			triggerClientEvent(player, "DNL:Fechar_HP_30", root)
	--		outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê foi reanimado e não irá morrer", player, 255,255,255,true)
		end
	end
end
setTimer(getHealthPlayer, 30, 0)

function Verificar_Anim ()
	for i, player in pairs (getElementsByType("player")) do
		if getElementHealth(player) > 0 and getElementHealth(player) < 30 then
			if getElementData(player, "DNL:Derrubado") == true then
			end
		end
	end
end
setTimer(Verificar_Anim, 1400, 0)


-- Ped Invecivel

addEventHandler ( "onPlayerDamage", getRootElement(), function ()
local health = getElementHealth( source )
    if health <= Config.Vida_Min then
        triggerClientEvent( source, 'openKilled', source )
    end
end)



















	                               --=============================--
                                   ----------- CURAR PED -----------
                                   --=============================--
function Curar_Cidadao (source, _, id)
if(id) then
local playerID = tonumber(id)
if(playerID) then
	local Player_2 = getPlayerID(playerID)
		if isElement(Player_2) then
            if isObjectInACLGroup ("user."..getAccountName (getPlayerAccount(source)), aclGetGroup ( "Samu") ) then
				if Player_2 == source then outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê não pode se curar", source, 255,255,255,true) return end
				local medico_X, medico_Y, medico_Z = getElementPosition ( source )
				local vitima_X, vitima_Y, vitima_Z = getElementPosition ( Player_2 )
				local dist = getDistanceBetweenPoints3D ( medico_X, medico_Y, medico_Z, vitima_X, vitima_Y, vitima_Z )
				if ( dist < 5 )  then
					if getElementData(source, "DNL:Curando") == false then
						if getElementData(Player_2, "DNL:Derrubado") == true then
							setPedAnimation( source, "MEDIC", "CPR", 4500, true, false, false, false)
							setElementData(source, "DNL:Curando", true)
							setTimer ( function()
								setElementHealth(Player_2, 100)
								setElementData(source, "DNL:Curando", false)
							--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê Foi Curador Pelo Cidadao #00ff00"..getPlayerName(source).."", Player_2, 255,255,255,true)

								givePlayerMoney(source, 4500)
								outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê Curou o Cidadão #00ff00 e recebeu um extra de $ 4500 #00ff00 "..getPlayerName(Player_2).."", source, 255,255,255,true)
							end, 4500, 1 )
						else
						--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffEsse Cidadao não precisa ser curado", source, 255,255,255,true)
						end
					else
					--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê já está curando algum Cidadao", source, 255,255,255,true)
					end
				else
				--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffVocê precisa chegar mais perto do Cidadao", source, 255,255,255,true)
				end
			else
			--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffApenas membros do resgate pode curar Cidadaoes", source, 255,255,255,true)
			end
		else
		--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffO Cidadao(a) Não Foi Encontrado", source, 255,255,255,true)
		end
    else
	--	outputChatBox ( "#00ff00✘#ffffffINFO#00ff00✘➺ #ffffffUse /curar [#00ff00Nick#ffffff]", source, 255,255,255,true)
	end
end
end
addCommandHandler("curar", Curar_Cidadao)

	                               --=============================--
                                   ----------- ANTI BUG ------------
                                   --=============================--
function Morrer ()
	if getElementData(source, "DNL:Derrubado") == true then
		setElementData(source, "DNL:Derrubado", false)
		setPedAnimation(source, false)
		setElementFrozen(source, false )
		triggerClientEvent(source, "DNL:Fechar_HP_30", source)
	end
end
addEventHandler("onPlayerWasted", root, Morrer)

 ------------- IGNORA ------------
function getPlayerID(id)
    v = false
    for i, player in ipairs (getElementsByType("player")) do
        if getElementData(player, "ID") == id then
            v = player
            break
        end
    end
    return v
end