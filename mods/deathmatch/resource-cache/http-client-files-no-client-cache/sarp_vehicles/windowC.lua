pcall(loadstring(base64Decode(exports.sarp_core:getInterfaceElements())));addEventHandler("onCoreStarted",root,function(functions) for k,v in ipairs(functions) do _G[v]=nil;end;collectgarbage();pcall(loadstring(base64Decode(exports.sarp_core:getInterfaceElements())));end)

local sX, sY = guiGetScreenSize()

local panelWidth = 350
local panelHeight = 275

local panelPosX = sX / 2 - panelWidth / 2
local panelPosY = sY / 2 - panelHeight / 2

local cPanelWidth = 250
local cPanelHeight = 230

local cPanelPosX = sX / 2 - cPanelWidth / 2
local cPanelPosY = sY / 2 - cPanelHeight / 2

local windows = {
	"Bal első",
	"Jobb első",
	"Bal hátsó",
	"Jobb hátsó",
}

local defaultOpenMe = {
	[0] = "lehúzza a vezetői ablakot.",
	[1] = "lehúzza a jobb első ablakot.",
	[2] = "lehúzza a bal hátsó ablakot.",
	[3] = "lehúzza a jobb hátsó ablakot.",
}

local defaultCloseMe = {
	[0] = "felhúzza a vezetői ablakot.",
	[1] = "felhúzza a jobb első ablakot.",
	[2] = "felhúzza a bal hátsó ablakot.",
	[3] = "felhúzza a jobb hátsó ablakot.",
}

addEventHandler("onClientResourceStart", root, function()
	panelState = false
	RobotoFont = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 16, false, "antialiased")
	RobotoLighter = dxCreateFont(":sarp_assets/fonts/Roboto-Light.ttf", 12, false, "cleartype")
end)

bindKey("F4", "down", function()
	local veh = getPedOccupiedVehicle (localPlayer)
	
	if veh then
		if getPedOccupiedVehicleSeat (localPlayer) == 0 then
			if not panelState and not countPanel then
				panelState = true
				addEventHandler("onClientRender", getRootElement(), renderPanel)
				addEventHandler("onClientClick", getRootElement(), onClickPanel)
			else
				panelState = false
				removeEventHandler("onClientRender", getRootElement(), renderPanel)
				removeEventHandler("onClientClick", getRootElement(), onClickPanel)
			end
		else
			local seat = getPedOccupiedVehicleSeat(localPlayer)
			local veh = getPedOccupiedVehicle(localPlayer)
			
			local state = getElementData(veh, "vehicle.window."..seat)
			state = not state
			
			if state then
				exports.sarp_chat:sendLocalMeAction(localPlayer, defaultOpenMe[seat])
			else
				exports.sarp_chat:sendLocalMeAction(localPlayer, defaultCloseMe[seat])
			end
			
			-- player, kocsi, ülés szám, státusz	
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, state)
		end
	end
end)

addEventHandler("onClientVehicleStartExit", getRootElement(),
function()			
	panelState = false
	removeEventHandler("onClientRender", getRootElement(), renderPanel)
	removeEventHandler("onClientClick", getRootElement(), onClickPanel)
end)

function renderPanel()
	if panelState then
		buttons = {}
		
		-- ** Háttér
		dxDrawRectangle(panelPosX, panelPosY, panelWidth, panelHeight, tocolor(31, 31, 31, 240))
		
		-- ** Cím
		dxDrawRectangle(panelPosX, panelPosY, panelWidth, 30, tocolor(31, 31, 31, 240))
		dxDrawText("Ablakok kezelése", panelPosX + 10, panelPosY+20, panelPosY+20, panelPosY + 10, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")

		local y1 = panelPosY + 150
		--local y2 = panelPosY + 30
		
		for _, v in pairs(windows) do
			dxDrawText(v, panelPosX + 50, y1-10, panelPosY+20, panelPosY, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")		
			y1 = y1 + 110
		end
		
		local vehicle = getPedOccupiedVehicle(localPlayer) 
		
		if isVehicleWindowOpen( vehicle, tonumber(4)) then
			drawButton2("windowOpen1:ablakZar", "Zárás", panelPosX + 150,  panelPosY+55, 125, 25, 227, 23, 23, 1, RobotoLighter, 1)
		else
			drawButton2("windowOpen1:ablakNyit", "Nyitás", panelPosX + 150,  panelPosY+55, 125, 25, 66, 135, 245, 1, RobotoLighter, 1)
		end
		
		if isVehicleWindowOpen( vehicle, tonumber(2)) then
			drawButton2("windowOpen2:ablakZar", "Nyitás", panelPosX + 150,  panelPosY+110, 125, 25, 227, 23, 23, 1, RobotoLighter, 1)
		else
			drawButton2("windowOpen2:ablakNyit", "Nyitás", panelPosX + 150,  panelPosY+110, 125, 25, 66, 135, 245, 1, RobotoLighter, 1)
		end
		
		if isVehicleWindowOpen( vehicle, tonumber(5)) then
			drawButton2("windowOpen3:ablakZar", "Nyitás", panelPosX + 150,  panelPosY+165, 125, 25, 227, 23, 23, 1, RobotoLighter, 1)
		else
			drawButton2("windowOpen3:ablakNyit", "Nyitás", panelPosX + 150,  panelPosY+165, 125, 25, 66, 135, 245, 1, RobotoLighter, 1)
		end
		
		if isVehicleWindowOpen( vehicle, tonumber(3)) then
			drawButton2("windowOpen4:ablakZar", "Nyitás", panelPosX + 150,  panelPosY+220, 125, 25, 227, 23, 23, 1, RobotoLighter, 1)
		else
			drawButton2("windowOpen4:ablakNyit", "Nyitás", panelPosX + 150,  panelPosY+220, 125, 25, 66, 135, 245, 1, RobotoLighter, 1)
		end
		
		local relX, relY = getCursorPosition()
		
		activeButton = false
		
		if relX and relY then
			relX = relX * sX
			relY = relY * sY
			
			for k, v in pairs(buttons) do
				if relX >= v[1] and relX <= v[1] + v[3] and relY >= v[2] and relY <= v[2] + v[4] then
					activeButton = k
					break
				end
			end
		end
	end
end

function onClickPanel(button, state)
	if button == "left" and state == "down" and activeButton then
		local selected = split(activeButton, ":")

		if selected[1] == "windowOpen1" and selected[2] == "ablakNyit" then
			local seat = getPedOccupiedVehicleSeat(localPlayer)
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultOpenMe[seat])
			-- player, kocsi, ülés szám, státusz
			
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, true)
		elseif selected[1] == "windowOpen1" and selected[2] == "ablakZar" then
			local seat = getPedOccupiedVehicleSeat(localPlayer)
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultCloseMe[seat])
			
			-- player, kocsi, ülés szám, státusz
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, false)			
		end
		
		if selected[1] == "windowOpen2" and selected[2] == "ablakNyit" then
			local seat = 1
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultOpenMe[seat])
			
			-- player, kocsi, ülés szám, státusz
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, true)
		elseif selected[1] == "windowOpen2" and selected[2] == "ablakZar" then
			local seat = 1
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultCloseMe[seat])
			
			-- player, kocsi, ülés szám, státusz
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, false)			
		end
		
		if selected[1] == "windowOpen3" and selected[2] == "ablakNyit" then
			local seat = 2
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultOpenMe[seat])
			
			-- player, kocsi, ülés szám, státusz
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, true)
		elseif selected[1] == "windowOpen3" and selected[2] == "ablakZar" then
			local seat = 2
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultCloseMe[seat])
			
			-- player, kocsi, ülés szám, státusz
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, false)			
		end
		
		if selected[1] == "windowOpen4" and selected[2] == "ablakNyit" then
			local seat = 3
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultOpenMe[seat])
			
			-- player, kocsi, ülés szám, státus
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, true)
		elseif selected[1] == "windowOpen4" and selected[2] == "ablakZar" then
			local seat = 3
			local veh = getPedOccupiedVehicle(localPlayer)
			
			exports.sarp_chat:sendLocalMeAction(localPlayer, defaultCloseMe[seat])
			
			-- player, kocsi, ülés szám, státusz
			triggerServerEvent("syncServerWindow", localPlayer, localPlayer, veh, seat, false)			
		end

	end
end

local seatWindows = {
	[0] = 4,
	[1] = 2,
	[2] = 5,
	[3] = 3
}

function syncClientWindow(vehicle, seat, state)
	setVehicleWindowOpen (vehicle, seatWindows[seat], state)
end
addEvent("syncClientWindow", true)
addEventHandler("syncClientWindow", root, syncClientWindow)

local components = {
    --[Component Name] = {{x,y,z - offset}}
    ["bonnet_dummy"] = {0,0,0, "y"},
    ["boot_dummy"] = {0,0,0, "y2"},
    ["drovnik_dummy"] = {0,1.5,0},
    ["door_lf_dummy"] = {0,-1,0},
    ["door_rf_dummy"] = {0,-1,0},
    ["door_rr_dummy2"] = {0,-1,0},
    ["door_lr_dummy2"] = {0,-1,0},
    ["door_rr_dummy"] = {-0.5,0,0},
    ["door_lr_dummy"] = {0.5,0,0},
}

local componentDetails = {
    --[Compoent Name] = {DoorID, IcOutput}
    ["bonnet_dummy"] = {0, "motorháztetőt"},
    ["drovnik_dummy"] = {0, "motorháztetőt"},
    ["boot_dummy"] = {1, "csomagtartót"},
    ["door_lf_dummy"] = {2, "bal első ajtót"},
    ["door_rf_dummy"] = {3, "jobb első ajtót"},
    ["door_lr_dummy"] = {4, "bal hátsó ajtót"},
    ["door_rr_dummy"] = {5, "jobb hátsó ajtót"},
}

local maxDist = 16

function getNearestVehicle()
    local pos = localPlayer.position
    local nearest = 9999
    local nearestE
    for k,v in pairs(getElementsByType("vehicle", _, true)) do
        local pos2 = v.position
        local dist = getDistanceBetweenPoints3D(pos, pos2)
        if dist <= maxDist then
            if not v.locked then
                if dist <= nearest then
                    nearest = dist
                    nearestE = v
                end
            end
        end
    end
    
    return nearestE
end

local maxDist2 = 0.75

function getNearestComponent()
    local veh = getNearestVehicle()
    local nearest = 9999
    local nearestE
    
    if veh then
        local pos = localPlayer.position
        local rot = veh.rotation
        for k,v in pairs(components) do
            k = k:gsub("2", "")
            local x,y,z = getVehicleComponentPosition(veh, k, "world")
            if x then
                local x0, y0, z0, x1, y1, z1 = getElementBoundingBox(veh)
                local offsets = v
                if offsets[4] then
                    x,y,z = getElementPosition(veh)
                    if offsets[4] == "y" then
                        offsets[2] = (math.abs(y0)) + offsets[1]
                    elseif offsets[4] == "y2" then
                        offsets[2] = -(math.abs(y0))
                    end
                end
                local vehMatrix = Matrix(x,y,z, rot)
                local pos2 = vehMatrix:transformPosition(unpack(offsets))
                pos2.z = pos.z
                local dist = getDistanceBetweenPoints3D(pos, pos2)
                if dist <= maxDist2 then
                    if dist <= nearest then
                        nearest = dist
                        nearestE = k
                    end
                end
            end
        end
    end
    
    return nearestE, veh
end

lastClickTick = -500
function interactVeh()
    if lastClickTick + 500 >= getTickCount() then 
        return 
    end
    lastClickTick = getTickCount()

    if getPedWeapon(localPlayer) ~= 0 then return end
    if isCursorShowing() then return end
    if not getPedOccupiedVehicle(localPlayer) then
        local nearestComponent, vehicle = getNearestComponent()
        if nearestComponent and vehicle then
            local door, text = unpack(componentDetails[nearestComponent])
            local newState = getVehicleDoorOpenRatio(vehicle, door)
            newState = newState - 1

            if newState < 0 then 
                newState = 1 
            end
            
            triggerServerEvent("changeDoorState2", localPlayer, vehicle, {door, newState})
            
            if newState == 1 then
                playSound("files/dooropen.mp3")
            else
                playSound("files/doorclose.mp3")
            end
        end
    end
end
bindKey("mouse2", "down", interactVeh)