pcall(loadstring(base64Decode(exports.sarp_core:getInterfaceElements())));addEventHandler("onCoreStarted",root,function(functions) for k,v in ipairs(functions) do _G[v]=nil;end;collectgarbage();pcall(loadstring(base64Decode(exports.sarp_core:getInterfaceElements())));end)

local sx, sy = guiGetScreenSize()

local panelWidth = 400
local panelHeight = 225

local panelPosX = sx / 2 - panelWidth / 2
local panelPosY = sy / 2 - panelHeight / 2

local isVisible = false

local Roboto = false
local Robotol1 = false
local RobotoL16 = false

local clickTime = getTickCount()

addEventHandler("onClientResourceStart", root, function()
	isVisible = false
end)

function createFont()
	Roboto = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 16, false, "cleartype")
	Robotol1 = dxCreateFont(":sarp_assets/fonts/Roboto-Regular.ttf", 12, false, "cleartype")
	RobotoL16 = dxCreateFont(":sarp_assets/fonts/Roboto-Light.ttf", 16, false, "cleartype")
end

function atmRender()
	if isVisible then
		buttons = {}
		
		-- ** Háttér
		dxDrawRectangle(panelPosX, panelPosY, panelWidth, panelHeight, tocolor(31, 31, 31, 240))
		
		-- ** Cím
		dxDrawRectangle(panelPosX, panelPosY, panelWidth, 30, tocolor(31, 31, 31, 240))
		dxDrawText("ATM", panelPosX + 175, panelPosY + 15, panelPosX + 175, panelPosY + 15, tocolor(255, 255, 255, 255), 1, Robotol1, "left", "center")
		dxDrawText("Egyenleged: #32b3ef"..formatNumber(getElementData(localPlayer, "char.bankMoney")) .." $", panelPosX + 10, panelPosY + 50, panelPosX + 10, panelPosY + 50, tocolor(255, 255, 255, 255), 1, Robotol1, "left", "center", false, false, false, true)

		drawInput("atmPrice|14", "$", panelPosX + 10 , panelPosY + 90, 380, 30, Robotol1, 1)

		drawButton2("enterPrice", "Befizetés", panelPosX + 10, panelPosY + 135, 180, 30, 7,112,196, 1, Roboto, 1)
		drawButton2("exitPrice", "Kivétel", panelPosX + 210, panelPosY + 135, 180, 30, 7,112,196, 1, Roboto, 1)
		drawButton2("closePanel", "Kilépés", panelPosX + 10, panelPosY + 175, 380, 30, 230, 28, 14, 1, Roboto, 1)
	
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
end

addEventHandler("onClientClick", root, function(button, state, absoluteX, absoluteY, worldX, worldY, worldZ, clickedElement)
	if not isVisible then
		if button == "right" and state == "down" and clickedElement then
			if getElementType(clickedElement) == "object" and getElementData(clickedElement, "atm.id") then
				if getElementData(clickedElement, "atm.robbery") then return end
				if exports.sarp_core:inDistance3D(localPlayer, clickedElement, 2) then
					isVisible = true
					createFont()
					fakeInputs = {}
					selectedInput = false
					addEventHandler("onClientRender", root, atmRender)
					addEventHandler("onClientKey", getRootElement(), inputKey)
					addEventHandler("onClientClick", getRootElement(), onInputClick)
					addEventHandler("onClientCharacter", getRootElement(), inputCharacterHandler)
				end
			end
		end
	end
end)

function onInputClick(button, state)
	selectedInput = false
	
	if isVisible and activeButton then
		if button == "left" and state == "up" then
			local selected = split(activeButton, ":")
			if selected[1] == "input" then
				selectedInput = false
				selectedInput = selected[2]
			elseif selected[1] == "closePanel" then
				isVisible = false
				createFont()
				fakeInputs = {}
				selectedInput = false
				removeEventHandler("onClientRender", root, atmRender)
				removeEventHandler("onClientKey", getRootElement(), inputKey)
				removeEventHandler("onClientClick", getRootElement(), onInputClick)
				removeEventHandler("onClientCharacter", getRootElement(), inputCharacterHandler)
			elseif selected[1] == "enterPrice" then
                if getTickCount() - clickTime > 3000 then
                    if fakeInputs["atmPrice|14"] == "" then return end
                    
                    local num = tonumber(fakeInputs["atmPrice|14"])

                    if num > 0 then
                        clickTime = getTickCount()
                        triggerServerEvent("sarp_bankS:givePlayerBankMoney", localPlayer, localPlayer, num)
                    else
                        exports.sarp_hud:showAlert("error", "Az összegnek nagyobbnak kell", "lennie, mint 0")				
                    end
                end
			elseif selected[1] == "exitPrice" then
                if getTickCount() - clickTime > 3000 then
                    if fakeInputs["atmPrice|14"] == "" then return end
                    
                    local num = tonumber(fakeInputs["atmPrice|14"])

                    if num > 0 then
						clickTime = getTickCount()
                        triggerServerEvent("sarp_bankS:takePlayerBankMoney", localPlayer, localPlayer, num)
                    else
                        exports.sarp_hud:showAlert("error", "Az összegnek nagyobbnak kell", "lennie, mint 0")				
                    end
                end
			end
		end
	end
end

function inputKey(key, state)
	if isVisible then
		if selectedInput and state and key == "backspace" then
			if utf8.len(fakeInputs[selectedInput]) >= 1 then
				fakeInputs[selectedInput] = utf8.sub(fakeInputs[selectedInput], 1, -2)
			elseif utf8.len(fakeInputs[selectedInput]) < 1 then
				fakeInputs[selectedInput] = ""
			end
		end
		cancelEvent()
	end
end

function inputCharacterHandler(character)
	if selectedInput then
		local selected = split(selectedInput, "|")

		if utf8.len(fakeInputs[selectedInput]) < tonumber(selected[2]) then
			if tonumber(character) then
				fakeInputs[selectedInput] = fakeInputs[selectedInput] .. character
			end
		end
	end
end

function formatNumber(amount, stepper)
	local left, center, right = string.match(math.floor(amount), "^([^%d]*%d)(%d*)(.-)$")
	return left .. string.reverse(string.gsub(string.reverse(center), "(%d%d%d)", "%1" .. (stepper or " "))) .. right
end