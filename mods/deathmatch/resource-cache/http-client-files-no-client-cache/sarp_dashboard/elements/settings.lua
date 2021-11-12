local Elements = Dashboard.Elements
local Handlers = Dashboard.Handlers

local walks = {118, 119, 120, 121, 122, 123, 124, 125, 126, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137}
local fights = {4, 5, 6, 7, 15, 16}
local says = {false, "prtial_gngtlka", "prtial_gngtlkb", "prtial_gngtlkc", "prtial_gngtlkd", "prtial_gngtlke", "prtial_gngtlkf", "prtial_gngtlkg", "prtial_gngtlkh", "prtial_hndshk_01", "prtial_hndshk_biz_01"}

local selectedWalk = 1
local selectedSayStyle = 1
local selectedFightStyle = 1
setElementData(localPlayer, "sayAnim", says[selectedSayStyle])

local selectedCrosshair = 0

addEventHandler("onClientResourceStart", resourceRoot, function()
	loadSettings()
end)

addEventHandler("onClientElementDataChange", root, function(dataName)
	if source == localPlayer and dataName == "loggedIn" then
		loadSettings()
	end
end)

function loadSettings()
	checkSettings()
	
	setPedWalkingStyle(localPlayer, walks[selectedWalk or 1])
	triggerServerEvent("setPedNextWalkingStyle", localPlayer, walks[selectedWalk])
	setElementData(localPlayer, "sayStyle", selectedSayStyle or 1)
	setElementData(localPlayer, "sayAnim", says[selectedSayStyle])
	triggerServerEvent("setPedNextFightStyle", localPlayer, fights[selectedFightStyle or 1])

	if selectedCrosshair > 0 then
		exports.sarp_crosshair:changeCrosshair(selectedCrosshair)
	end
end

local GameSettings = {
    {"Séta stílus: ", function()
		if selectedWalk == #walks then
			selectedWalk = 1
		else
			selectedWalk = selectedWalk + 1
		end
		
		setPedWalkingStyle(localPlayer, walks[selectedWalk])
		triggerServerEvent("setPedNextWalkingStyle", localPlayer, walks[selectedWalk])
		
		updateSettings()
    end},
	
    {"Beszéd animáció: ", function()
		if selectedSayStyle == #says then
			selectedSayStyle = 1
		else
			selectedSayStyle = selectedSayStyle + 1
		end
		setElementData(localPlayer, "sayStyle", selectedSayStyle)
		setElementData(localPlayer, "sayAnim", says[selectedSayStyle])
		
		updateSettings()
    end},
	
	{"Harc stílus: ", function()
		if selectedFightStyle == #fights then
			selectedFightStyle = 1
		else
			selectedFightStyle = selectedFightStyle + 1
		end
		triggerServerEvent("setPedNextFightStyle", localPlayer, fights[selectedFightStyle])
		updateSettings()
	end},
	{"Célkereszt: ", function()
		if selectedCrosshair == 4 then
			selectedCrosshair = 0
			exports.sarp_crosshair:resetCrosshair()
		else
			selectedCrosshair = selectedCrosshair + 1
			exports.sarp_crosshair:changeCrosshair(selectedCrosshair)
		end
		updateSettings()
	end},
}

Elements.Settings = function(x, y, w, h)
    --buttons = {}
    local alphaMul = tabPanelAlphas["Settings"]

    local gameX, gameY = x + respc(100), y + respc(70)
    local gameW, gameH = respc(210), respc(50)
    local sliderX = gameX + respc(10)

    dxDrawText("Beállítások", gameX, gameY, gameX, gameY, tocolor(255, 255, 255, 255 * alphaMul), 1, fonts.RobotoL24)
    for k, v in pairs(GameSettings) do
        local gameY = gameY + dxGetFontHeight(1, fonts.RobotoL24) + respc(20) + ((respc(52) + respc(10)) * (k - 1))

		if k == 1 then
			dxDrawMetroButtonWithBorder("gamesettings:" .. k, v[1] .. selectedWalk, gameX, gameY, gameW, gameH, {43, 87, 151, 125 * alphaMul}, {43, 87, 151, 175 * alphaMul}, {255, 255, 255}, fonts.Roboto14, "center", "center", nil, nil, nil, nil)
		elseif k == 2 then
			dxDrawMetroButtonWithBorder("gamesettings:" .. k, v[1] .. selectedSayStyle, gameX, gameY, gameW, gameH, {43, 87, 151, 125 * alphaMul}, {43, 87, 151, 175 * alphaMul}, {255, 255, 255}, fonts.Roboto14, "center", "center", nil, nil, nil, nil)
		elseif k == 3 then
			dxDrawMetroButtonWithBorder("gamesettings:" .. k, v[1] .. selectedFightStyle, gameX, gameY, gameW, gameH, {43, 87, 151, 125 * alphaMul}, {43, 87, 151, 175 * alphaMul}, {255, 255, 255}, fonts.Roboto14, "center", "center", nil, nil, nil, nil)
        elseif k == 4 then
			dxDrawMetroButtonWithBorder("gamesettings:" .. k, v[1] .. selectedCrosshair, gameX, gameY, gameW, gameH, {43, 87, 151, 125 * alphaMul}, {43, 87, 151, 175 * alphaMul}, {255, 255, 255}, fonts.Roboto14, "center", "center", nil, nil, nil, nil)			
			if selectedCrosshair ~= 0 then
				dxDrawImage(gameX, gameY+100, 64, 64, ":sarp_crosshair/crosshairs/"..selectedCrosshair..".png")
				dxDrawImage(gameX+60, gameY+100, 64, 64, ":sarp_crosshair/crosshairs/"..selectedCrosshair..".png", 90)
				dxDrawImage(gameX+60, gameY+100+60, 64, 64, ":sarp_crosshair/crosshairs/"..selectedCrosshair..".png", 180)
				dxDrawImage(gameX, gameY+100+60, 64, 64, ":sarp_crosshair/crosshairs/"..selectedCrosshair..".png", 270)
			end
		end
    end
    activeButtonChecker()
end


Handlers.Settings = {}
Handlers.Settings.Click = {function(button, state)
    if button == "left" and state == "down" then
        for k, v in pairs(GameSettings) do
            if activeButton == "gamesettings:" .. k then
                v[2]()
                break
            elseif activeButton == "gamesettings:" .. k .. ":slider" then
				if k == 2 then
					SettingsSlider[k][1]()
					SettingsSlider[k][2] = true
				end
                break
            end
        end
    end
end, "onClientClick"}

function updateSettings()
	local rootNode = xmlCreateFile("xml/settings.xml", "unite")
	local newNode = xmlCreateChild(rootNode, "settings")
	
	xmlNodeSetAttribute(newNode, "walk", selectedWalk)
	xmlNodeSetAttribute(newNode, "say", selectedSayStyle)
	xmlNodeSetAttribute(newNode, "fight", selectedFightStyle)
	xmlNodeSetAttribute(newNode, "crosshair", selectedCrosshair)
	
	xmlSaveFile(rootNode)
	xmlUnloadFile(rootNode)
end

function checkSettings()
	local file = xmlLoadFile("xml/settings.xml")
	local walk = 1
	local sayx = 1
	local fightx = 1
	local crosshairx = 0
	
	if file then
		local data = xmlFindChild(file, "settings", 0)
		
		if data then
			local attrs = xmlNodeGetAttributes(data)
			
			if attrs then
				walk = attrs.walk or 1
				sayx = attrs.say or 1
				fightx = attrs.fight or 1
				crosshairx = attrs.crosshair or 0
			end
			
			selectedWalk = tonumber(walk)
			selectedSayStyle = tonumber(sayx)
			selectedFightStyle = tonumber(fightx)
			selectedCrosshair = tonumber(crosshairx)
			
			setElementData(localPlayer, "sayStyle", selectedSayStyle)
			setElementData(localPlayer, "sayAnim", says[selectedSayStyle])
			setPedWalkingStyle(localPlayer, walks[selectedWalk])
			triggerServerEvent("setPedNextWalkingStyle", localPlayer, walks[selectedWalk])
			triggerServerEvent("setPedNextFightStyle", localPlayer, fights[selectedFightStyle])
		end
	else
		local rootNode = xmlCreateFile("xml/settings.xml", "unite")
		local newCode = xmlCreateChild(rootNode, "settings")
		
		xmlNodeSetAttribute(newCode, "walk", "1")
		xmlNodeSetAttribute(newCode, "say", "1")
		xmlNodeSetAttribute(newCode, "fight", "1")
		xmlNodeSetAttribute(newCode, "crosshair", "0")
		
		selectedWalk = 1
		
		
		xmlSaveFile(rootNode)
	end
end