 --==================================== ID System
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

--============================================================================================================================--
                                   --=============================--
                                   ----------- ID PLAYER ------------
                                   --=============================--







----------------- Fuel
addCommandHandler("setgas",
	function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				local veh = getPedOccupiedVehicle(targetPlayer)
				if targetPlayer then
                     setElementHealth ( targetPlayer, 100 )
					 setElementData(veh, "fuel", 100)
						exports["infobox"]:addBox(playerSource, "sucess", "Gasolina setada com sucesso.")
						exports["infobox"]:addBox(player, "info", "Um staff setou gasolina")

					else

					end
				end
			end
	end
	end
)
----------------
function setPlayerSkin2(thePlayer, commandName, skin)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(thePlayer)), aclGetGroup ("Staff")) then
			if getElementModel(thePlayer) == skin then
				--outputChatBox(error .. "O jogador já tem essa skin.", thePlayer, 255, 255, 255, true)
					exports["infobox"]:addBox(thePlayer, "error", "O jogador ja tem essa skin")
				return
			end
			setElementModel(thePlayer, skin)
			--outputChatBox("Você mudou com sucesso sua skin", thePlayer, 255, 255, 255, true)
			exports["infobox"]:addBox(thePlayer, "success", "Skin setada com sucesso")
	end
end
addCommandHandler("ss", setPlayerSkin2, false, false)
-----------
function fly(thePlayer, commandName)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(thePlayer)), aclGetGroup ("Staff")) then

		local onFLy = getElementData(thePlayer, "onCLientFlyToggle")

		if (onFLy == false) then
			setElementAlpha(thePlayer, 255)
			triggerClientEvent(thePlayer, "onClientFlyToggle", thePlayer)
			setElementData(thePlayer, "onClientFlyToggle", true)
			exports["infobox"]:addBox(thePlayer, "info", "Você entrou/saiu no modo fly")

		elseif(onFLy == true or onFLy == nil) then
			setElementAplha(thePlayer, 0)
			setElementData(thePlayer, "onClientFlyToggle", false)
			exports["infobox"]:addBox(thePlayer, "success", "Você saiu no modo fly")

		else
			exports["infobox"]:addBox(thePlayer, "error", "error-fly 604")
		end
	else
		exports["infobox"]:addBox(thePlayer, "error", "error-fly 504")
	end
end
addCommandHandler("fly", fly, false, false)
-----------
addCommandHandler("vida",
	function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				if targetPlayer then
                     setElementHealth ( targetPlayer, 100 )
										 exports["infobox"]:addBox(playerSource, "success", "Vida setada com sucesso")
					else
						exports["infobox"]:addBox(playerSource, "error", "Não foi possivel encontrar jogador")
					end
				end
			end
	end
	end
)

-----------
addCommandHandler("fix",
	function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				if targetPlayer then
                  local veh = getPedOccupiedVehicle(targetPlayer)
				     if veh then
						fixVehicle(veh)
       					setVehicleDamageProof (veh, false )
								 exports["infobox"]:addBox(playerSource, "success", "Veiculo reparado")
					else
						outputChatBox("o Jogador não está em um Veiculo", thePlayer, 255, 255, 255, true)
						exports["infobox"]:addBox(playerSource, "error", "Jogador não está em um veiculo")
			       end
            end
					else

					end
				end
			end
	end
)
--------------------------
addCommandHandler("dv",
		function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				if targetPlayer then
                  local veh = getPedOccupiedVehicle(targetPlayer)
				     if veh then
						destroyElement(veh)
       					setVehicleDamageProof (veh, false )
								 exports["infobox"]:addBox(playerSource, "success", "Veiculo destruido")
					else
						exports["infobox"]:addBox(playerSource, "error", "O jogador não esta em um veiculo")
			       end
                    end
					else

					end
				end
			end
	end
)

-------------------------------
addCommandHandler("colete",
	function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				if targetPlayer then
                     setPedArmor ( targetPlayer, 100 )
										 exports["infobox"]:addBox(playerSource, "success", "Colete setado")
					else
							exports["infobox"]:addBox(playerSource, "error", "Não foi possivel encontrar jogador")
					end
				end
			end
	end
	end
)
---------------------------------
addCommandHandler("setfome",
	function(playerSource,commandName,id, source)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				if targetPlayer then
              setElementData ( targetPlayer, "KND:Sede", 100 )
					 		setElementData ( targetPlayer, "hunger", 100 )
							 exports["infobox"]:addBox(playerSource, "info", "Fome restaurada por um staff")
					else
							exports["infobox"]:addBox(source, "error", "Jogador não encotrado")
					end
				end
			end
	end
	end
)
-----------------------------------------------------------------------------
                                   --=============================--
addCommandHandler("tp",
	function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer, targetPlayerName = getPlayerID(playerID)
				if targetPlayer then
					local x, y, z = getElementPosition(targetPlayer)
					local interior = getElementInterior(targetPlayer)
					local dimension = getElementDimension(targetPlayer)
					local r = getPedRotation(targetPlayer)
					setCameraInterior(playerSource, interior)
					if (isPedInVehicle(playerSource)) then
						local veh = getPedOccupiedVehicle(playerSource)
						setVehicleTurnVelocity(veh, 0, 0, 0)
						setElementInterior(playerSource, interior)
						setElementDimension(playerSource, dimension)
						setElementInterior(veh, interior)
						setElementDimension(veh, dimension)
						setElementPosition(veh, x, y, z + 1)
						warpPedIntoVehicle ( playerSource, veh )
						setTimer(setVehicleTurnVelocity, 50, 20, veh, 0, 0, 0)
						exports["infobox"]:addBox(playerSource, "info", "Você deu tp para um player no Veiculo")
						
					else
						setElementPosition(playerSource, x, y, z+2)
						setElementInterior(playerSource, interior)
						setElementDimension(playerSource, dimension)
						exports["infobox"]:addBox(playerSource, "info", "Você deu tp para um player")


					end

				else
					exports["infobox"]:addBox(playerSource, "error", "Player não esta online")

				end
			end
	end
	end
	end
)






---------------------- Puxar
addCommandHandler("puxar",
	function(playerSource,commandName,id)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("Staff")) then
    if(id) then
        local playerID = tonumber(id)
		if(playerID) then
				local targetPlayer = getPlayerID(playerID)
				if targetPlayer then
				local x, y, z = getElementPosition(playerSource)
				local interior = getElementInterior(playerSource)
				local dimension = getElementDimension(playerSource)
				local r = getPedRotation(playerSource)
				setCameraInterior(targetPlayer, interior)
				if (isPedInVehicle(targetPlayer)) then
					local veh = getPedOccupiedVehicle(targetPlayer)
					setVehicleTurnVelocity(veh, 0, 0, 0)
					setElementPosition(veh, x, y, z + 2)
					setTimer(setVehicleTurnVelocity, 50, 10, veh, 0, 0, 0)
					setElementInterior(veh, interior)
					setElementDimension(veh, dimension)
					exports["infobox"]:addBox(playerSource, "info", "Jogador com veiculo puxado")
				else
					setElementPosition(targetPlayer, x, y, z+2)
					setElementInterior(targetPlayer, interior)
					setElementDimension(targetPlayer, dimension)
					exports["infobox"]:addBox(playerSource, "info", "Jogador puxado")

				    end


				end

			else
				exports["infobox"]:addBox(playerSource, "error", "Jogador Offline")
			end
	end
	end
	end
)



-----------------------

function toggleInvisibility(thePlayer)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(thePlayer)), aclGetGroup ("Staff")) then
		local enabled = getElementData(thePlayer, "invisible")
		if (enabled == true) then
			setElementAlpha(thePlayer, 255)
			setElementData(thePlayer, "reconx", false)
			--outputChatBox ("Você desativou a invisible", thePlayer)
			setElementData(thePlayer, "invisible", false)
			exports["infobox"]:addBox(playerSource, "info", "Você desativou a invisibilidade")
		elseif (enabled == false or enabled == nil) then
			setElementAlpha(thePlayer, 0)
			setElementData(thePlayer, "reconx", true)
			--outputChatBox ("Você ficou invisible", thePlayer)
			setElementData(thePlayer, "invisible", true)
			exports["infobox"]:addBox(playerSource, "info", "Você ficou invisivel")
		else

		end
		else
		--outputChatBox ("Acesso negado", thePlayer)
		exports["infobox"]:addBox(playerSource, "error", "Acesso Negado")
	end
end
addCommandHandler("disappear", toggleInvisibility)
addCommandHandler("v", toggleInvisibility)

