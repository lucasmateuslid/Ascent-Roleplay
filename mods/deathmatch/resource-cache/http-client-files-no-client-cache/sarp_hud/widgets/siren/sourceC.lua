local panelSizeX = respc(350)
local panelSizeY = respc(164)

local panelPosX = screenX / 2 - panelSizeX / 2
local panelPosY = screenY - panelSizeY - 86

function getSirenPanelPosition()
	return panelPosX, panelPosY
end

function setSirenPanelPosition(x, y)
	panelPosX, panelPosY = x, y
end

local buttons = {}
local activeButton = false

local allowedVehicles = {}
local activeControls = {
	sound = false,
	light = false,
	strobe = false
}

local controlPictures = {
	light = "lights",
	strobe = "lights",
	sound = "sound"
}

local canUseSirenPanel = false

local draggingPanel = false

addEventHandler("onClientResourceStart", getRootElement(),
	function(startedRes)
		if startedRes == getThisResource() then
			local groupscripting = getResourceFromName("sarp_groupscripting")

			if groupscripting and getResourceState(groupscripting) == "running" then
				allowedVehicles = exports.sarp_groupscripting:getAllowedVehicles()
			end

			if occupiedVehicle then
				canUseSirenPanel = getElementData(occupiedVehicle, "vehicle.sirenPanel")
			end
		elseif getResourceName(startedRes) == "sarp_groupscripting" then
			allowedVehicles = exports.sarp_groupscripting:getAllowedVehicles()
		end
	end)

addEventHandler("onClientElementDataChange", getRootElement(),
	function (dataName)
		if occupiedVehicle and source == occupiedVehicle and (getPedOccupiedVehicleSeat(localPlayer) == 0 or getPedOccupiedVehicleSeat(localPlayer) == 1) then
			if dataName == "vehicle.siren" then
				activeControls = getElementData(source, "vehicle.siren") or {sound = false, light = false, strobe = false}
			elseif dataName == "vehicle.sirenPanel" then
				canUseSirenPanel = getElementData(occupiedVehicle, "vehicle.sirenPanel")
			end
		end
	end
)

addEventHandler("onClientPlayerVehicleEnter", getRootElement(),
	function (vehicle, seat)
		if source == localPlayer and (seat == 0 or seat == 1) then
			activeControls = getElementData(vehicle, "vehicle.siren") or {sound = false, light = false, strobe = false}
			canUseSirenPanel = getElementData(vehicle, "vehicle.sirenPanel")
		end
	end
)

function drawControlButton(type, id)
	if activeControls[type] == id then
		dxDrawImage(panelPosX + respc(60) * (id - 1)+65, panelPosY+15, panelSizeX, panelSizeY, "widgets/siren/files/" .. controlPictures[type] .. "_on.png")
	elseif activeControls[type] ~= id then
		dxDrawImage(panelPosX + respc(60) * (id - 1)+65, panelPosY+15, panelSizeX, panelSizeY, "widgets/siren/files/" .. controlPictures[type] .. "_off.png")
	end
end

addEventHandler("onClientRender", getRootElement(),
	function ()
		if occupiedVehicle and isElement(occupiedVehicle) and (getPedOccupiedVehicleSeat(localPlayer) == 0 or getPedOccupiedVehicleSeat(localPlayer) == 1) then
			local vehicleModel = getElementModel(occupiedVehicle)

			if allowedVehicles[vehicleModel] or canUseSirenPanel then
				local absX, absY = getCursorPosition()

				buttons = {}

				if isCursorShowing() then
					absX = absX * screenX
					absY = absY * screenY

					if getKeyState("mouse1") then
						if absX >= panelPosX+70 and absX <= panelPosX+70 + panelSizeX-140 and absY >= panelPosY+25 and absY <= panelPosY+25 + panelSizeY-50 and not activeButton and not draggingPanel then
							draggingPanel = {absX, absY, panelPosX, panelPosY}
						end

						if draggingPanel then
							panelPosX = absX - draggingPanel[1] + draggingPanel[3]
							panelPosY = absY - draggingPanel[2] + draggingPanel[4]
						end
					elseif draggingPanel then
						draggingPanel = false
					end
				else
					absX, absY = -1, -1

					if draggingPanel then
						draggingPanel = false
					end
				end

				dxDrawImage(panelPosX, panelPosY, panelSizeX, panelSizeY, "widgets/siren/files/panel.png")

				drawControlButton("light", 1)
				drawControlButton("light", 2)
				drawControlButton("strobe", 3)

				drawControlButton("sound", 1)
				drawControlButton("sound", 2)
				drawControlButton("sound", 3)

				buttons["sound:1"] = {panelPosX + respc(95), panelPosY + respc(45), respc(32.63), respc(32.50)}
				buttons["sound:2"] = {panelPosX + respc(155), panelPosY + respc(45), respc(32.63), respc(32.50)}
				buttons["sound:3"] = {panelPosX + respc(215), panelPosY + respc(45), respc(32.63), respc(32.50)}

				buttons["lights:1"] = {panelPosX + respc(95), panelPosY + respc(90), respc(32.63), respc(32.50)}
				buttons["lights:2"] = {panelPosX + respc(155), panelPosY + respc(90), respc(32.63), respc(32.50)}
				buttons["lights:3"] = {panelPosX + respc(215), panelPosY + respc(90), respc(32.63), respc(32.50)}

				activeButton = false

				if isCursorShowing() and not renderData.editorActive then
					for k, v in pairs(buttons) do
						if absX >= v[1] and absX <= v[1] + v[3] and absY >= v[2] and absY <= v[2] + v[4] then
							activeButton = k
							break
						end
					end
				end
			end
		end
	end
)

addEventHandler("onClientClick", getRootElement(),
	function (button, state)
		if state == "down" then
			if activeButton and occupiedVehicle then
				local selected = split(activeButton, ":")

				if activeButton == "settings" then
					if not exports.sarp_groups:isPlayerHavePermission(localPlayer, "jail") then return end
					triggerEvent("sarp_sirenC:showSettings", localPlayer)
				elseif selected[1] == "sound" then
					local soundID = tonumber(selected[2])

					if activeControls.sound == soundID then
						activeControls.sound = false
						triggerServerEvent("sarp_sirenS:toggleSirenSound", localPlayer, false)
					else
						activeControls.sound = soundID
						triggerServerEvent("sarp_sirenS:toggleSirenSound", localPlayer, soundID)
					end
				elseif selected[1] == "lights" then
					local lightID = tonumber(selected[2])

					if activeControls.light == lightID or activeControls.strobe == lightID then
						if lightID == 3 then
							activeControls.strobe = false
							setElementData(occupiedVehicle, "vehicle.siren", activeControls)
							return
						end

						activeControls.light = false
						triggerServerEvent("sarp_sirenS:toggleSirenLights", localPlayer, false)
					else
						if lightID == 3 then
							activeControls.strobe = lightID
							setElementData(occupiedVehicle, "vehicle.siren", activeControls)
							return
						end

						activeControls.light = lightID
						triggerServerEvent("sarp_sirenS:toggleSirenLights", localPlayer, lightID)
					end
				end

				setElementData(occupiedVehicle, "vehicle.siren", activeControls)
			end
		end
	end
)