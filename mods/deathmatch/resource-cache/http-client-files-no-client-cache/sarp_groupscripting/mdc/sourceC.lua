pcall(loadstring(base64Decode(exports.sarp_core:getInterfaceElements())));addEventHandler("onCoreStarted",root,function(functions) for k,v in ipairs(functions) do _G[v]=nil;end;collectgarbage();pcall(loadstring(base64Decode(exports.sarp_core:getInterfaceElements())));end)

local sx, sy = guiGetScreenSize()

local UI = exports.sarp_ui
local responsiveMultipler = UI:getResponsiveMultiplier()

function resp(value)
	return value * responsiveMultipler
end

function respc(value)
	return math.ceil(value * responsiveMultipler)
end

local mdcPanel = false
local mdcLoginState = false

local panelMove = false
local moveOffsetX, moveOffsetY = 0, 0

local panelState = nil

local wantedCars = {}

local maxVisibiledItem = 11
local currentOffset = 0

local loginWidth = 350
local loginHeight = 200
local loginPanelX = sx / 2 - loginWidth / 2
local loginPanelY = sy / 2 - loginHeight / 2


local panelWidth = 1000
local panelHeight = 630
local panelPosX = sx / 2 - panelWidth / 2
local panelPosY = sy / 2 - panelHeight / 2

local fakeInputs = {}
local activeFakeInput = false

local gpsBlips = {}

local statusColors = {
	[1] = tocolor(255, 182, 0),
	[2] = tocolor(50, 179, 239),
	[3] = tocolor(255, 66, 66),
}

local statusCodes = {
	[1] = "Inaktív",
	[2] = "Járőr",
	[3] = "Üldözés"
}

local allowedVehicles = {}

local Roboto14 = nil

addEventHandler("onClientResourceStart", getRootElement(), function(startedRes)
	if startedRes == getThisResource() then
		local groupscripting = getResourceFromName("sarp_groupscripting")

		if groupscripting and getResourceState(groupscripting) == "running" then
			allowedVehicles = exports.sarp_groupscripting:getAllowedVehicles()
		end
	
		mdcPanel = false
		panelMove = false
		panelState = nil
		mdcLoginState = false
		
		fakeInputs = {}
		activeFakeInput = false
		
		wantedCars = {}
		
		moveOffsetX, moveOffsetY = 0, 0
		
		Roboto12 = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 12, false, "antialiased")
		Roboto14 = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 14, false, "antialiased")
		RobotoFont = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 14, false, "antialiased")
		RobotoLighter = dxCreateFont(":sarp_assets/fonts/Roboto-Light.ttf", 12, false, "cleartype")
		
		for k, vehicle in pairs(getElementsByType("vehicle")) do
			createBackupBlip(vehicle)
		end
	elseif getResourceName(startedRes) == "sarp_groupscripting" then
		allowedVehicles = exports.sarp_groupscripting:getAllowedVehicles()
	end
end)

function renderPanel()	
	if panelState == "mdc:login" then
		buttons = {}
	
		-- ** Háttér
		dxDrawRectangle(loginPanelX, loginPanelY, loginWidth, loginHeight, tocolor(31, 31, 31, 240))
		
		-- ** Cím
		dxDrawRectangle(loginPanelX, loginPanelY, loginWidth, 30, tocolor(50, 179, 239, 175))
		dxDrawText("MDC - Bejelentkezés", loginPanelX+6, loginPanelY + 15, loginPanelX+5, loginPanelY + 15, tocolor(255, 255, 255, 255), 1, RobotoFont, "left", "center")
		
		-- ** Kilépés
		local closeTextWidth = dxGetTextWidth("X", 1, RobotoFont)
		local closeTextPosX = loginPanelX + loginWidth - closeTextWidth - 5
		local closeColor = tocolor(255, 255, 255)
		
		if activeButton == "close" then
			closeColor = tocolor(215, 89, 89)
			if getKeyState("mouse1") then
				panelButtonClose()
				return
			end
		end
		
		dxDrawText("X", closeTextPosX, loginPanelY, 0, loginPanelY + 30, closeColor, 1, RobotoFont, "left", "center")
		buttons.close = {closeTextPosX, loginPanelY, closeTextWidth, 30}
		
		drawMdcInput("username", "Felhasználónév", loginPanelX + 75, loginPanelY+60, 200, 30)
		drawMdcInput("password", "Jelszó", loginPanelX + 75, loginPanelY+100, 200, 30)
		
		local buttonColor = tocolor(50, 179, 239, 150)
		
		if activeButton == "login" then
			buttonColor = tocolor(50, 179, 239, 200)
		end
		
		dxDrawRectangle(loginPanelX + 50, loginPanelY + 150, 250, 35, buttonColor)
		dxDrawText("Belépés", loginPanelX + 138, loginPanelY + 167, loginPanelX + 138, loginPanelY + 167, tocolor(255, 255, 255, 255), 1, RobotoFont, "left", "center")
		buttons.login = {loginPanelX + 50, loginPanelY + 150, 250, 35}
		
	elseif panelState == "mdc:panel" then
		local absX, absY = getCursorPosition()
		
		if isCursorShowing() then
			absX = absX * sx
			absY = absY * sy
			
			if getKeyState("mouse1") then
				if absX > panelPosX and absX <= panelPosX + panelWidth and absY >= panelPosY and absY <= panelPosY + 30 and not activeButton and not panelMove then
					panelMove = {absX, absY, panelPosX, panelPosY}
				end
				
				if panelMove then
					panelPosX = absX - panelMove[1] + panelMove[3]
					panelPosY = absY - panelMove[2] + panelMove[4]
				end
			elseif panelMove then
				panelMove = false
			end
		else
			absX, absY = -1, -1
			
			if panelMove then
				panelMove = false
			end
		end	
		
		-- ** Háttér
		dxDrawRectangle(panelPosX, panelPosY, panelWidth, panelHeight, tocolor(31, 31, 31, 240))
		
		-- ** Cím
		dxDrawRectangle(panelPosX, panelPosY, panelWidth, 30, tocolor(50, 179, 239, 175))
		dxDrawText("MDC - Kezelőfelület", panelPosX+6, panelPosY + 15, panelPosX+5, panelPosY + 15, tocolor(255, 255, 255, 255), 1, RobotoFont, "left", "center")
		
		-- ** Kilépés
		local closeTextWidth = dxGetTextWidth("X", 1, RobotoFont)
		local closeTextPosX = panelPosX + panelWidth - closeTextWidth - 5
		local closeColor = tocolor(255, 255, 255)
		
		if activeButton == "close" then
			closeColor = tocolor(215, 89, 89)
			if getKeyState("mouse1") then
				panelButtonClose()
				return
			end
		end
		
		dxDrawText("X", closeTextPosX, panelPosY, 0, panelPosY + 30, closeColor, 1, RobotoFont, "left", "center")
		buttons.close = {closeTextPosX, panelPosY, closeTextWidth, 30}
		
		-- ** Körözött járművek listázása
		local y1 = panelPosY + 70
		local sy1 = (panelHeight - 30 - 50) / 15
		
		dxDrawRectangle(panelPosX + 15, panelPosY + 40, panelWidth - 30, 30, tocolor(50, 179, 239, 75))
		dxDrawText("Jármű típusa", panelPosX + 25, panelPosY + 53, panelPosX + 25, panelPosY + 53, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")
		dxDrawText("Rendszám", panelPosX + 265, panelPosY + 53, panelPosX + 265, panelPosY + 53, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")
		dxDrawText("Indok", panelPosX + 465, panelPosY + 53, panelPosX + 465, panelPosY + 53, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")
		
		dxDrawImage(panelPosX + 950, panelPosY + 40, 26, 26, "mdc/files/reset.png", 0, 0, 0, tocolor(255, 255, 255, 255))
		buttons.reload = {panelPosX + 950, panelPosY + 40, 26, 26}
		
		for i = 1, maxVisibiledItem do
			local colorOfRow = tocolor(10, 10, 10, 125)
			
			if i%2 == 0 then
				colorOfRow = tocolor(10, 10, 10, 75)
			end
			
			dxDrawRectangle(panelPosX + 15, y1, panelWidth - 30, sy1, colorOfRow)
			
			local data = wantedCars[i + currentOffset]
			
			if data then
				dxDrawText(data[1], panelPosX + 25, y1, panelPosX + 25, y1 + sy1, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")
				dxDrawText(data[2], panelPosX + 265, y1, panelPosX + 265, y1 + sy1, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")
				dxDrawText(data[3], panelPosX + 465, y1, panelPosX + 465, y1 + sy1, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")
				
				local deletecolor = tocolor(255, 255, 255, 255)
				
				if activeButton == "delete:"..data[4] then
					deletecolor = tocolor(252, 3, 3, 175)
				end
				
				dxDrawImage(
					panelPosX + 950,
					y1 + 5,
					26,
					26,
					"mdc/files/trash.png",
					0,
					0,
					0,
					deletecolor)
				buttons["delete:"..data[4]] = {panelPosX + 950, y1 + 5, 26, 26}
			end
			
			y1 = y1 + sy1
		end
		
		-- ** Körözés kiadás
		dxDrawRectangle(
			panelPosX + 635,
			panelPosY + 480,
			350,
			140,
			tocolor(10, 10, 10, 125)
		)
		dxDrawRectangle(panelPosX + 870, panelPosY + 580, 100, 30, tocolor(50, 179, 239, 125))
		dxDrawText("Kiadás", panelPosX + 890, panelPosY + 595, panelPosX + 890, panelPosY + 595, tocolor(255, 255, 255, 255), 1, Roboto12, "left", "center")	
		buttons.kiadas = {panelPosX + 870, panelPosY + 580, 100, 30}

		drawMdcInput("tipus", "Jármű típusa", panelPosX + 650, panelPosY+490, 200, 30)
		drawMdcInput("reason", "Körözés indok", panelPosX + 650, panelPosY+530, 300, 30)
		drawMdcInput("plate", "Rendszám", panelPosX + 650, panelPosY+570, 120, 30)
	
		-- ** Keresés
		dxDrawRectangle(
			panelPosX + 400,
			panelPosY + 480,
			225,
			140,
			tocolor(10, 10, 10, 125)
		)
		dxDrawRectangle(panelPosX + 420, panelPosY + 560, 185, 30, tocolor(50, 179, 239, 125))
		buttons.searchbtn = {panelPosX + 420, panelPosY + 560, 185, 30}
		dxDrawText("Keresés", panelPosX + 475, panelPosY + 575, panelPosX + 475, panelPosY + 575, tocolor(255, 255, 255, 255), 1, Roboto12, "left", "center")

		--dxDrawText("Keresés", panelPosX + 410, panelPosY + 500, panelPosX + 410, panelPosY + 500, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center")	
		drawMdcInput("search", "Keresés", panelPosX + 425, panelPosY+500, 175, 30)

		dxDrawRectangle(panelPosX + 20, panelPosY + 480, 125, 30, tocolor(237, 56, 43, 125))
		dxDrawText("OFF", panelPosX + 65, panelPosY + 495, panelPosX + 65, panelPosY + 495, tocolor(0, 0, 0, 255), 1, Roboto12, "left", "center")	
		buttons.off = {panelPosX + 20, panelPosY + 480, 125, 30}
		
		dxDrawRectangle(panelPosX + 20, panelPosY + 515, 125, 30, tocolor(50, 179, 239, 125))
		dxDrawText("Járőr", panelPosX + 60, panelPosY + 530, panelPosX + 60, panelPosY + 530, tocolor(0, 0, 0, 255), 1, Roboto12, "left", "center")	
		buttons.jaror = {panelPosX + 20, panelPosY + 515, 125, 30}
		
		dxDrawRectangle(panelPosX + 20, panelPosY + 550, 125, 30, tocolor(50, 179, 239, 125))
		dxDrawText("Üldözés", panelPosX + 50, panelPosY + 565, panelPosX + 50, panelPosY + 565, tocolor(0, 0, 0, 255), 1, Roboto12, "left", "center")	
		buttons.uldozes = {panelPosX + 20, panelPosY + 550, 125, 30}
		
		dxDrawRectangle(panelPosX + 175, panelPosY + 480, 125, 30, tocolor(50, 179, 239, 125))
		dxDrawText("Beállítás", panelPosX + 200, panelPosY + 495, panelPosX + 200, panelPosY + 495, tocolor(0, 0, 0, 255), 1, Roboto12, "left", "center")	
		buttons.beallit = {panelPosX + 175, panelPosY + 480, 125, 30}
		drawMdcInput("egysegszam", "Egységszám", panelPosX + 175, panelPosY + 580, 150, 30)
		
		dxDrawText("Szolgálat: #32b3ef"..statusCodes[getElementData(getPedOccupiedVehicle(localPlayer), "mdc.status") or 1], panelPosX + 175, panelPosY + 530, panelPosX + 175, panelPosY + 530, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center", false, false, false, true)	
		dxDrawText("Egységszám: #32b3ef"..(getElementData(getPedOccupiedVehicle(localPlayer), "siren.unit") or "Ismeretlen"), panelPosX + 175, panelPosY + 550, panelPosX + 175, panelPosY + 550, tocolor(255, 255, 255, 255), 1, RobotoLighter, "left", "center", false, false, false, true)	

		if #wantedCars > maxVisibiledItem then
			local listSize = sy1 * maxVisibiledItem
			
			dxDrawRectangle(panelPosX + panelWidth - 10, panelPosY + 70, 5, listSize, tocolor(0, 0, 0, 100))
			dxDrawRectangle(panelPosX + panelWidth - 10, panelPosY + 70 + (listSize / #wantedCars) * math.min(currentOffset, #wantedCars - 10), 5, (listSize / #wantedCars) * maxVisibiledItem, tocolor(50, 179, 239))
		end
	end
	
	local relX, relY = getCursorPosition()
	
	activeButton = false
	
	if relX and relY then
		relX = relX * sx
		relY = relY * sy
		
		for k, v in pairs(buttons) do
			if relX >= v[1] and relX <= v[1] + v[3] and relY >= v[2] and relY <= v[2] + v[4] then
				activeButton = k
				break
			end
		end
	end
end

addCommandHandler("mdc", function()
	if not getPedOccupiedVehicle(localPlayer) then return end
	if not allowedVehicles[getElementModel(getPedOccupiedVehicle(localPlayer))] then return end
	
	if mdcPanel then
		panelState = nil
		mdcPanel = false
		
		fakeInputs = {}
		activeFakeInput = false
		
		wantedCars = {}
		
		removeEventHandler("onClientClick", root, onClientClick)
		removeEventHandler("onClientRender", root, renderPanel)
		removeEventHandler("onClientCharacter", root, onClientCharacter)
		removeEventHandler("onClientKey", root, onClientKey)
	else
		Roboto14 = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 14, false, "antialiased")
		if not mdcLoginState  then
			panelState = "mdc:login"
			mdcPanel = true
		else
			panelState = "mdc:panel"
			mdcPanel = true
			triggerServerEvent("getWantedCars", localPlayer, localPlayer)			
		end
		
		fakeInputs = {}
		activeFakeInput = false
		
		addEventHandler("onClientClick", root, onClientClick)
		addEventHandler("onClientRender", root, renderPanel)
		addEventHandler("onClientCharacter", root, onClientCharacter)
		addEventHandler("onClientKey", root, onClientKey)
	end
end)

function successLogin()
	panelState = "mdc:panel"
	mdcLoginState = true
	triggerServerEvent("getWantedCars", localPlayer, localPlayer)
	fakeInputs["username"] = ""
	fakeInputs["password"] = ""
end
addEvent("successLogin", true)
addEventHandler("successLogin", root, successLogin)

function syncWantedCars(table)
	wantedCars = {}
	buttons = {}
	wantedCars = table
end
addEvent("syncWantedCars", true)
addEventHandler("syncWantedCars", root, syncWantedCars)

function panelButtonClose()
	panelState = nil
	mdcPanel = false

	fakeInputs = {}
	activeFakeInput = false

	removeEventHandler("onClientClick", root, onClientClick)
	removeEventHandler("onClientRender", root, renderPanel)
	removeEventHandler("onClientCharacter", root, onClientCharacter)
	removeEventHandler("onClientKey", root, onClientKey)
end

function onClientClick(button, state)
	if button == "left" and state == "down" then
		activeFakeInput = false
		
		if activeButton then
			local selected = split(activeButton, ":")

			if panelState == "mdc:login" then
				if selected[1] == "username" then
					activeFakeInput = selected[1]
				elseif selected[1] == "password" then
					activeFakeInput = selected[1]
				elseif selected[1] == "login" then
					if fakeInputs["username"] == "" or fakeInputs["password"] == "" then
						exports.sarp_hud:showInfobox("error", "Minden mező kitöltése kötelező!")
						return
					end
				
					triggerServerEvent("mdcLogin", localPlayer, localPlayer, fakeInputs["username"], fakeInputs["password"])
				end
			elseif panelState == "mdc:panel" then
				if selected[1] == "tipus" then
					activeFakeInput = selected[1]
				elseif selected[1] == "plate" then
					activeFakeInput = selected[1]
				elseif selected[1] == "reason" then
					activeFakeInput = selected[1]
				elseif selected[1] == "search" then
					activeFakeInput = selected[1]
				elseif selected[1] == "egysegszam" then
					activeFakeInput = selected[1]
				elseif selected[1] == "delete" then
					triggerServerEvent("removeWanted", localPlayer, localPlayer, tonumber(selected[2]))
				elseif selected[1] == "reload" then
					triggerServerEvent("getWantedCars", localPlayer, localPlayer)
				elseif selected[1] == "kiadas" then
					if fakeInputs["tipus"] == "" or fakeInputs["reason"] == "" or fakeInputs["plate"] == "" then
						exports.sarp_hud:showInfobox("error", "Minden mező kitöltése kötelező!")
						return
					end
					local tipus = tostring(fakeInputs["tipus"])
					local reason = tostring(fakeInputs["reason"])
					local plate = tostring(fakeInputs["plate"])
					
					triggerServerEvent("addNewWanted", localPlayer, localPlayer, tipus, reason, plate)
				elseif selected[1] == "searchbtn" then
					if fakeInputs["search"] == "" then
						exports.sarp_hud:showInfobox("error", "Töltsd ki a keresés mezőt!")
						return
					end
					local plate = tostring(fakeInputs["search"])

					triggerServerEvent("searchWanted", localPlayer, localPlayer, plate)
				elseif selected[1] == "off" then
					local v = getPedOccupiedVehicle(localPlayer)
					setElementData(v, "mdc.status", 1)				
				elseif selected[1] == "jaror" then
					local v = getPedOccupiedVehicle(localPlayer)
					setElementData(v, "mdc.status", 2)
				elseif selected[1] == "uldozes" then
					local v = getPedOccupiedVehicle(localPlayer)
					setElementData(v, "mdc.status", 3)
				elseif selected[1] == "beallit" then
					local v = getPedOccupiedVehicle(localPlayer)
					if fakeInputs["egysegszam"] == "" then
						setElementData(v, "siren.unit", "Ismeretlen")
					else
						setElementData(v, "siren.unit", tostring(fakeInputs["egysegszam"]))
					end
				end
			end

		end
	end
end

function onClientCharacter(character)
	if activeFakeInput then
		local maxCharacter = 20
		local onlyNumbers = false
		
		if utf8.len(fakeInputs[activeFakeInput]) <= maxCharacter and ((onlyNumbers and tonumber(character)) or not onlyNumbers) then
			fakeInputs[activeFakeInput] = fakeInputs[activeFakeInput] .. character
		end
	end
end

function onClientKey(key, press)
	if press then
		if panelState == "mdc:panel" then
			if key == "mouse_wheel_down" and currentOffset < #wantedCars - maxVisibiledItem then
				currentOffset = currentOffset + 1
			elseif key == "mouse_wheel_up" and currentOffset > 0 then
				currentOffset = currentOffset - 1
			end
		end

		if activeFakeInput then
			cancelEvent()	
			if key == "backspace" and activeFakeInput then
				removeCharacterFromFakeInput(activeFakeInput)

				if getKeyState(key) then
					repeatStartTimer = setTimer(removeCharacterFromFakeInput, 500, 1, activeFakeInput, true)
				end		
			end
		end
	else
		if isTimer(repeatStartTimer) then
			killTimer(repeatStartTimer)
		end

		if isTimer(repeatTimer) then
			killTimer(repeatTimer)
		end
	end
end

function removeCharacterFromFakeInput(input, repeatTheTimer)
	if utf8.len(fakeInputs[input]) >= 1 then
		fakeInputs[input] = utf8.sub(fakeInputs[input], 1, -2)
	end

	if repeatTheTimer then
		repeatTimer = setTimer(removeCharacterFromFakeInput, 50, 1, activeFakeInput, repeatTheTimer)
	end
end

function drawMdcInput(key, label, x, y, w, h)
	if not fakeInputs[key] then
		fakeInputs[key] = ""
	end
	
	dxDrawRectangle(x, y, w, h, tocolor(50, 50, 50, 200))
	buttons[key .. ":input"] = {x, y, w, h}

	if utf8.len(fakeInputs[key]) > 0 then
		if key == "password" then
			local pass = ""
			
			for i = 1, utfLen(fakeInputs[key]) do
				pass = pass .. "*"
			end
			
			dxDrawText(pass, x + 10, y, x + 10 + w - 20, y + h, tocolor(255, 255, 255, 230), 1, Roboto14, "left", "center", true)
		else
			dxDrawText(fakeInputs[key], x + 10, y, x + 10 + w - 20, y + h, tocolor(255, 255, 255, 230), 1, Roboto14, "left", "center", true)
		end
	else
		dxDrawText(label, x + 10, y, x + 10 + w - 20, y + h, tocolor(100, 100, 100, 200), 1, Roboto14, "left", "center", true)
	end

	if activeFakeInput == key then
		local w = dxGetTextWidth(fakeInputs[key], 1, Roboto14)
		dxDrawLine(x + 10 + w, y + respc(5), x + 10 + w, y + h - respc(5), tocolor(230, 230, 230, 255))
	end
end

function checkCursor()
	if not guiGetInputEnabled() and not isMTAWindowActive() and isCursorShowing() then
		return true
	else
		return false
	end
end

addEventHandler("onClientElementDataChange", root, function(dataName, oldValue, newValue)
	-- Ha változik a státusz
	if getElementType(source) == "vehicle" then
		if dataName == "mdc.status" then
			createBackupBlip(source)
		elseif dataName == "siren.unit" then
			createBackupBlip(source)
		end
	end
	
	-- Ha felveszik FK-ba
	if getElementType(source) == "player" and dataName == "player.groups" then
		local playerGroups = exports.sarp_groups:getPlayerGroups(localPlayer)

		if oldValue then
			if table.length(playerGroups) < table.length(oldValue) then
				for k, v in pairs(gpsBlips) do
					if not playerGroups[getElementData(k, "vehicle.group")] then
						destroyElement(gpsBlips[k])    
					end
				end
			elseif table.length(playerGroups) > table.length(oldValue) then
				for k, v in ipairs(getElementsByType("vehicle")) do
					createBackupBlip(v)
				end
			end
		end
	end

	-- Belépéskor létre jöjjenek a blipek
	if getElementType(source) == "player" and dataName == "loggedIn" then
		if newValue == true then
			setTimer(function()
				for k, v in ipairs(getElementsByType("vehicle")) do
					createBackupBlip(v)
				end
			end, 5000, 1)
		end
	end
end)

addEventHandler("onClientVehicleStartExit", root, function(player)
	if (player == localPlayer)then
		if mdcPanel then
			executeCommandHandler("mdc")
		end
	end
end)

function createBackupBlip(vehicle, player, status)
	if isElement(vehicle) then
		if getElementData(vehicle, "vehicle.group") then
			if getElementData(vehicle, "vehicle.group") > 0 then
				if getElementData(vehicle, "vehicle.group") == 5 or getElementData(vehicle, "vehicle.group") == 12 then
					local currentStatus = getElementData(vehicle, "mdc.status") or 1
					local playerGroups = exports.sarp_groups:getPlayerGroups(localPlayer)
					
					local v = vehicle
					
					if exports.sarp_groups:isPlayerHavePermission(localPlayer, "jail") then
						if gpsBlips[v] and isElement(gpsBlips[v]) then
							destroyElement(gpsBlips[v])
						end
						
						local unitNum = getElementData(v, "siren.unit") or "Ismeretlen"
						
						gpsBlips[v] = createBlip(0, 0, 0)
						setElementData(gpsBlips[v], "blipIcon", "cp")
						setElementData(gpsBlips[v], "blipTooltipText", "[" .. exports.sarp_groups:getGroupPrefix(getElementData(v, "vehicle.group")) .. "] " .. unitNum .. " (" .. statusCodes[currentStatus] .. ")")
						attachElements(gpsBlips[v], v)
						setElementData(gpsBlips[v], "blipColor", statusColors[currentStatus])
						setElementData(gpsBlips[v], "blipFarShow", true)
						
						if currentStatus == 3 then
							outputChatBox("#32b3ef[" .. exports.sarp_groups:getGroupPrefix(getElementData(v, "vehicle.group")) .. "]#ffffff " .. unitNum .. " #ff4646erősítést #ffffffkért.", 0, 0, 0, true)					
						end
					end
				end
			end
		end
	end
end