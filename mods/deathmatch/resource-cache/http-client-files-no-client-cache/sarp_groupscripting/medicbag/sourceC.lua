local healPed = nil

addEventHandler("onClientResourceStart", resourceRoot, function()
	healPed = createPed(275, 1176.7102050781, -1308.8591308594, 13.935419082642, -90)
	setElementFrozen(healPed, true)
	setElementData(healPed, "invulnerable", true)
	setElementData(healPed, "visibleName", "Ápoló")
	setElementData(healPed, "pedNameType", "Mentős")
end)


addEvent("sarp_medicbagS:calculateMedicbag", true)
addEventHandler("sarp_medicbagS:calculateMedicbag", root, function()

    local r = getPedRotation(source)
    local x, y, z = getElementPosition(source)
    x = x + ( ( math.cos ( math.rad ( r ) ) ) * 0.5 )
    y = y + ( ( math.sin ( math.rad ( r ) ) ) * 0.5 )

    local distance = getElementDistanceFromCentreOfMassToBaseOfModel(source) - 0.15

    triggerServerEvent("sarp_medicbagS:dropMedicbag", source, source, {x, y, z - distance, r})
end)

addEventHandler("onClientClick", root, function(button, state, absoluteX, absoluteY, worldX, worldY, worldZ, clickedWorld)
	if button == "right" and state == "down" then
		if clickedWorld == healPed then
			local playerPosX, playerPosY, playerPosZ = getElementPosition(localPlayer)
			local pedPosX, pedPosY, pedPosZ = getElementPosition(healPed)	
	
			if getDistanceBetweenPoints3D(playerPosX, playerPosY, playerPosZ, pedPosX, pedPosY, pedPosZ) <= 3 then
				if isElement(localPlayer) then
					if getElementData(localPlayer, "bloodLevel") < 100 then
						setElementHealth(localPlayer, 100)
						setElementData(localPlayer, "isPlayerDeath", false)
						setElementData(localPlayer, "bulletDamages", false)
						--setElementData(playerElement, "boneDamages", false)
						setElementData(localPlayer, "bloodLevel", 100)
						setElementData(localPlayer, "deathReason", false)
						setElementData(localPlayer, "customDeath", false)
						exports.sarp_hud:showInfobox("info", "Sikeresen meggyógyittotad magad.")
					else
						exports.sarp_hud:showInfobox("error", "Nem használhatod.")
					end
				end			
			end
		end
	end
end)