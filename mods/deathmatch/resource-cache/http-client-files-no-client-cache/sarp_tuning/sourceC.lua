local screenX, screenY = guiGetScreenSize()


local scaleFactor = screenX / screenX
local panelWidth, rowHeight = 395 * scaleFactor, 40 * scaleFactor
local panelX, panelY = 32, 98
local logoHeight = 20

local s = {guiGetScreenSize()}
local navX, navY = s[1]/2+380, s[2]-70

local responsiveMultipler = exports.sarp_hud:getResponsiveMultipler()

local function respc(x)
	return math.ceil(x * responsiveMultipler)
end

local selectR, selectG,selectB = 96,163,91
function loadFonts()
	local fonts = {
		Roboto11 = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(11), false, "antialiased"),
		Roboto14 = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(14), false, "antialiased"),
		Roboto16 = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(16), false, "cleartype"),
		Roboto18 = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(18), false, "cleartype"),	
		Roboto36 = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(36), false, "cleartype"),	
	}
	
	for k, v in pairs(fonts) do
		_G[k] = v
		_G[k .. "H"] = dxGetFontHeight(1, _G[k])
	end
end

local panelState = false
local enteredVehicle = nil
local title = ""

local szorzas = 1
local lastTick2 = 0
local csuszas = false

local tuningMarkers = {}
local cameraSettings = {}
local compatibleOpticalUpgrades = {}

local promptDialog = {
	["state"] = false,
	["itemName"] = "",
	["itemPrice"] = 0
}

local availableWheelSizes = {
	["front"] = {
		["verynarrow"] = {0x100, 1},
		["narrow"] = {0x200, 2},
		["wide"] = {0x400, 4},
		["verywide"] = {0x800, 5}
	},
	["rear"] = {
		["verynarrow"] = {0x1000, 1},
		["narrow"] = {0x2000, 2},
		["wide"] = {0x4000, 4},
		["verywide"] = {0x8000, 5}
	}
}

local savedVehicleColors = {["all"] = false, ["headlight"] = false}

local tuningMarkersCount = 0
local bgCount = 4
local equippedTuning = 1
local hoveredCategory, selectedCategory, selectedSubCategory = 1, 0, 0
local currentPage = 1
local maxRowPerPage = 7

addEventHandler("onClientResourceStart", resourceRoot, function()
	loadFonts()

	for _, v in ipairs(getElementsByType("marker", root, true)) do
		if getElementData(v, "tuningMarketSettings") then
			tuningMarkers[v] = true
			tuningMarkersCount = tuningMarkersCount + 1
		end		
	end
end)

function onQuitGame()
	triggerServerEvent("tuning:resetMarker", localPlayer, localPlayer)
end
addEventHandler( "onClientPlayerQuit", getRootElement(), onQuitGame )

function tuning_showMenu(vehicle)
	if source and vehicle then
		if not panelState then
			enteredVehicle = vehicle
			
			--** Default settings
			panelState = true
			toggleAllControls(false)
			showCursor(false)
			executeCommandHandler("toghud")

			--** Camera settings
			local _, _, vehicleRotation = getElementRotation(enteredVehicle)
			local cameraRotation = vehicleRotation + 60
			
			cameraSettings = {
				["distance"] = 9,
				["movingSpeed"] = 2,
				["currentX"] = math.rad(cameraRotation),
				["defaultX"] = math.rad(cameraRotation),
				["currentY"] = math.rad(cameraRotation),
				["currentZ"] = math.rad(15),
				["maximumZ"] = math.rad(35),
				["minimumZ"] = math.rad(0),
				["freeModeActive"] = false,
				["zoomTick"] = 0,
				["zoom"] = 60
			}
			
			cameraSettings["moveState"] = "freeMode"

			addEventHandler("onClientRender", root, renderTuningPanel)
			addEventHandler("onClientPreRender", root, cameraRender)
			addEventHandler("onClientCursorMove", root, cameraCursorMove)
			addEventHandler("onClientKey", root, navKey)
		end
	end
end
addEvent("tuning:showMenu", true)
addEventHandler("tuning:showMenu", root, tuning_showMenu)

function tuning_hideMenu()
	if enteredVehicle and panelState then
		triggerServerEvent("tuning:saveTuning", localPlayer, enteredVehicle)
		panelState = false
		toggleAllControls(true)
		enteredVehicle = nil
		setCameraTarget(localPlayer)
		showCursor(false)
		executeCommandHandler("toghud")
		triggerServerEvent("tuning:resetMarker", root, localPlayer)
		
		
		removeEventHandler("onClientRender", root, renderTuningPanel)
		removeEventHandler("onClientPreRender", root, cameraRender)
		removeEventHandler("onClientCursorMove", root, cameraCursorMove)
		removeEventHandler("onClientKey", root, navKey)
	end
end
addEvent("tuning:hideMenu", true)
addEventHandler("tuning:hideMenu", root, tuning_hideMenu)

function renderTuningPanel()
	if panelState and enteredVehicle then
		--** Corner
		dxDrawRectangle(0, 0, screenX, 105, tocolor(31, 31, 31, 200))
		dxDrawRectangle(0, screenY-70, screenX, 70, tocolor(31, 31, 31, 200))
		dxDrawImage(20, 10, 80, 80, "files/logo.png", 0, 0, 0, tocolor(50,179,239))
		
		--** Corner szöveg
		dxDrawText("#32b3efUniteMTA #ffffff- Tuning", screenX/screenX + 120, screenY/screenY+100, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto36, "left", "center", false, false, false, true)
		dxDrawText("#7cc576Készpénz: \n#ffffff"..formatNumber(getElementData(localPlayer, "char.Money")).. " #7cc576$", panelX+screenX-400, panelY+132-168, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11, "left", "center", false, false, false, true)
		dxDrawText("#3f8bb0Prémium Pont: \n#ffffff"..formatNumber(getElementData(localPlayer, "acc.premium")).. " #3f8bb0PP", panelX+screenX-400, panelY+132-75, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11, "left", "center", false, false, false, true)

		--** Navbár
		dxDrawImage(navX, navY, 128, 32, "files/nav/enter.png")
		dxDrawText("Vásárlás", navX+65, navY+5, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11)
		
		dxDrawImage(navX+130, navY, 128, 32, "files/nav/backspace.png")
		dxDrawText("Kilépés", navX+65+128+24, navY+5, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11)
		
		dxDrawImage(navX+130+130+8, navY, 32, 32, "files/nav/up.png")
		dxDrawImage(navX+130+130+40, navY, 32, 32, "files/nav/down.png")
		dxDrawText("Navigáció", navX+130+130+75, navY+5, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11)
		
		dxDrawImage(navX+130+130+40+108, navY, 32, 32, "files/nav/mouse.png")
		dxDrawText("Kamera mozgatás", navX+130+130+40+108+34, navY+5, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11)

		loopTable, categoryCount, categoryName = {}, 0, "N/A"
		
		if selectedCategory == 0 then
			loopTable = tuningMenu
			title = ""
			categoryName = ""
		elseif selectedCategory ~= 0 and selectedSubCategory == 0 then
			loopTable = tuningMenu[selectedCategory]["subMenu"]
			title = "- "..tuningMenu[selectedCategory]["categoryName"]
			categoryName = tuningMenu[selectedCategory]["categoryName"]
		elseif selectedCategory ~= 0 and selectedSubCategory ~= 0 then
			if selectedCategory == 2 then
				if isGTAUpgradeSlot(tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeSlot"]) then
					loopTable = tuningMenu[selectedCategory]["availableUpgrades"]
					categoryName = tuningMenu[selectedCategory]["categoryName"]
				else
					loopTable = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["subMenu"]
					categoryName = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["categoryName"]
				end
			else
				loopTable = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["subMenu"]
				categoryName = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["categoryName"]
			end
		end
		
		local panelY = panelY + (logoHeight * scaleFactor)
		dxDrawRectangle(panelX, panelY, panelWidth, rowHeight, tocolor(11, 11, 11, 250))
		dxDrawText("Tuning #32b3ef"..title, screenX/screenX + 40, screenY/screenY+275, 0, 0, tocolor(255, 255, 255, 255), 1, Roboto11, "left", "center", false, false, false, true)	

		local panelY = panelY + rowHeight
	
		local keretV = rowHeight*#loopTable
		if #loopTable > 8 then
			keretV = rowHeight*8
		end
	
		--** Háttér
		dxDrawRectangle(panelX, panelY, panelWidth, keretV, tocolor(31, 31, 31, 200))	
		
		for id, row in ipairs(loopTable) do
			if id >= currentPage and id <= currentPage + maxRowPerPage then
				local rowX, rowY, rowWidth, rowHeight = panelX, panelY + (categoryCount * rowHeight), panelWidth, rowHeight

				if selectedCategory == 0 or selectedSubCategory == 0 then
					equippedUpgrade = -1
				elseif selectedCategory == 2 then
					if isGTAUpgradeSlot(tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeSlot"]) then
						if row["upgradeID"] == equippedTuning then
							equippedUpgrade = id
						end
					else
						if id == equippedTuning then
							equippedUpgrade = id
						end
					end
				else
					if id == equippedTuning then
						equippedUpgrade = id
					end
				end
				
				if categoryCount %2 == 0 then
					dxDrawRectangle(rowX, rowY, rowWidth, rowHeight, tocolor(10, 10, 10, 75))
				else
					dxDrawRectangle(rowX, rowY, rowWidth, rowHeight, tocolor(10, 10, 10, 125))
				end
				
				local cTick = getTickCount()
				local progress = (cTick - lastTick2)/300
				szorzas = hoveredCategory
				
				if hoveredCategory >= 8 then
					szorzas = 8
				end
				
				if not arrowFel and szorzas <= 8 then
			  	_,plusY,_ = interpolateBetween (
						0,panelY-80+(40*szorzas),0,
						0,panelY-80+(40*szorzas)+40,0,
						progress,"Linear"
						)
				end
				if arrowFel and szorzas < 8 then
					_,plusY,_ = interpolateBetween (
						0,panelY-80+(40*(szorzas+1))+40,0,
						0,panelY-80+(40*szorzas)+40,0,
						progress,"Linear"
						)
				end
				if arrowFel and szorzas >= 8 then
					_,plusY,_ = interpolateBetween (
						0,panelY-80+(40*(szorzas))+40,0,
						0,panelY-80+(40*szorzas)+40,0,
						progress,"Linear"
						)
				end
				
				
				if hoveredCategory == id then
					dxDrawRectangle(panelX, plusY, panelWidth, 40, tocolor(50, 179, 239, 125))
				end

				for id, row in ipairs(loopTable) do
					if row["categoryName"] == "Kerekek 1" then
						row["categoryName"] = "Oxygen Eins"
					end
					if row["categoryName"] == "Kerekek 2" then
						row["categoryName"] = "WedsSport TC105N"
					end
					if row["categoryName"] == "Kerekek 3" then
						row["categoryName"] = "Dare V2 Alloy"
					end
					if row["categoryName"] == "Kerekek 4" then
						row["categoryName"] = "Ronal Turbo"
					end
					if row["categoryName"] == "Kerekek 5" then
						row["categoryName"] = "Dayton 100 Spoke"
					end
					if row["categoryName"] == "Kerekek 6" then
						row["categoryName"] = "Hamann Edition Race"
					end
					if row["categoryName"] == "Kerekek 7" then
						row["categoryName"] = "Dunlop Drag"
					end
					if row["categoryName"] == "Kerekek 8" then
						row["categoryName"] = "Luxury Diamond"
					end
					if row["categoryName"] == "Kerekek 9" then
						row["categoryName"] = "Advan Racing RGII"
					end
					if row["categoryName"] == "Kerekek 10" then
						row["categoryName"] = "Classic"
					end
					if row["categoryName"] == "Kerekek 11" then
						row["categoryName"] = "Volk Racing TE37"
					end
					if row["categoryName"] == "Kerekek 12" then
						row["categoryName"] = "Luxury Racing"
					end
					if row["categoryName"] == "Kerekek 13" then
						row["categoryName"] = "Avenger G/T"
					end
					if row["categoryName"] == "Kerekek 14" then
						row["categoryName"] = "BBS RS Gold"
					end
				end
				
				if hoveredCategory ~= id then
					if equippedUpgrade ~= id then
						dxDrawText(row["categoryName"], rowX, rowY, rowX+rowWidth-15, rowY + rowHeight, tocolor(255, 255, 255, 255), 1, Roboto11, "right", "center")
					else
						dxDrawText(row["categoryName"].." (#32b3efFelszerelve#ffffff)", rowX, rowY, rowX+rowWidth-15, rowY + rowHeight, tocolor(255, 255, 255, 255), 1, Roboto11, "right", "center", false, false, false, true)
					end
				else
					if equippedUpgrade ~= id then
						dxDrawText(row["categoryName"], rowX, rowY, rowX+rowWidth-15, rowY + rowHeight, tocolor(255, 255, 255, 255), 1, Roboto11, "right", "center")
					else
						dxDrawText(row["categoryName"].." (#32b3efFelszerelve#ffffff)", rowX, rowY, rowX+rowWidth-15, rowY + rowHeight, tocolor(255, 255, 255, 255), 1, Roboto11, "right", "center", false, false, false, true)
					end
				end
				
				categoryCount = categoryCount + 1
			end
		end
		
		if promptDialog["state"] then
			local promptWidth = dxGetTextWidth("Tényleg meg szeretnéd vásárolni a kiválasztott tuningot?", 1, Roboto11) + 20
			local promptWidth, promptHeight = promptWidth, 120 * scaleFactor
			local promptX, promptY = (screenX / 2) - (promptWidth / 2), (screenY / 2) - (promptHeight / 2)

			dxDrawRectangle(screenX/2-300, screenY/2-100, 600, 200, tocolor(31, 31, 31, 200))
			dxDrawRectangle(screenX/2-300, screenY/2-100-30, 600, 30, tocolor(11, 11, 11, 240))
			dxDrawText("Tényleg meg szeretnéd vásárolni a kiválasztott tuningot?", screenX/2-300, screenY/2-80+10, screenX/2+300, screenY/2+100, tocolor(255, 255, 255, 255), 1, Roboto11, "center", "top")
			
			dxDrawText("#ccccccKiválasztott tuning: #ffffff" .. promptDialog["itemName"], promptX + 15, promptY + 50, promptX + 15 + promptWidth - 30, promptY + 30 + promptHeight - 60, tocolor(255, 255, 255, 255), 1, Roboto11, "left", "top", false, false, false, true)
			if (selectR == 50 and selectG == 148 and selectB == 195) or promptDialog["itemPrice"] < 5000 then
				dxDrawText("#3f8bb0A tuning ára: " .. formatNumber(promptDialog["itemPrice"], " ").. " PP",screenX/2-300, screenY/2-80+35, screenX/2+300, screenY/2+100, tocolor(255, 255, 255, 255), 1, Roboto11, "center", "top", false, false, false, true)
			else
				dxDrawText("#7cc576A tuning ára: " .. formatNumber(promptDialog["itemPrice"], " ").. " $",screenX/2-300, screenY/2-80+35, screenX/2+300, screenY/2+100, tocolor(255, 255, 255, 255), 1, Roboto11, "center", "top", false, false, false, true)
			end
			dxDrawText("#32b3efUniteMTA - #ffffffTuning", screenX/2-290, screenY/2-100-25,0,0,tocolor(255, 255, 255, 255), 1, Roboto11,"left","top",false,false,false,true)

			dxDrawRectangle(screenX/2-270, screenY/2+100-70,240,40, tocolor(217, 83, 79,200)) -- mégsem
			dxDrawRectangle(screenX/2+30, screenY/2+100-70,240,40, tocolor(50, 179, 239,200)) -- vásárlás
			dxDrawText("Vásárlás (Enter)", screenX/2+30, screenY/2+100-70,screenX/2+30+240, screenY/2+100-70+40, tocolor(0, 0, 0, 255), 1, Roboto11, "center", "center")
			dxDrawText("Mégsem (Backspace)", screenX/2-270, screenY/2+100-70, screenX/2-270+240, screenY/2+100-70+40, tocolor(0, 0, 0, 255), 1, Roboto11, "center", "center")
		end
	end
end

function navKey(key, pressed)
	if panelState and enteredVehicle then
		if pressed then
			if key == "arrow_d" and not promptDialog["state"] then
				arrowFel = false
				
				if #loopTable <= 4 then
					if szorzas ~= 4 then
						lastTick2 = getTickCount()
					end
				end
				
				if #loopTable > 4 then
					if szorzas ~= 8 then
						lastTick2 = getTickCount()
					end
				end
			
				if hoveredCategory > #loopTable or hoveredCategory == #loopTable then
					hoveredCategory = #loopTable
				else
					if hoveredCategory > maxRowPerPage then
						currentPage = currentPage + 1
					end
					
					hoveredCategory = hoveredCategory + 1
					
					if selectedCategory == 2 then
						if selectedSubCategory ~= 0 then
							if isGTAUpgradeSlot(tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeSlot"]) then
								showNextOpticalUpgrade()
							end
						end
					end
					
					if selectedCategory == 3 then
						if hoveredCategory == 1 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color1")
						
						elseif hoveredCategory == 2 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color2")
						elseif hoveredCategory == 3 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color3")
						elseif hoveredCategory == 4 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "headlight")

						end
					elseif selectedCategory == 4 then
						if selectedSubCategory == 1 then
							triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "front", loopTable[hoveredCategory]["tuningData"])
						elseif selectedSubCategory == 2 then
							triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "rear", loopTable[hoveredCategory]["tuningData"])
						elseif selectedSubCategory == 4 then
							triggerServerEvent("tuning:buyVariant", localPlayer, enteredVehicle, loopTable[hoveredCategory]["tuningData"])
						elseif selectedSubCategory == 6 then
							exports.sarp_paintjobs:setVehiclePaintjob(enteredVehicle, loopTable[hoveredCategory]["tuningData"])
						end
					end
					
					playSoundEffect("menunavigate.mp3")
				end
			elseif key == "arrow_u" and not promptDialog["state"] then
				arrowFel = true
				
				if szorzas ~= 1 then
					lastTick2 = getTickCount()
				end
			
				if hoveredCategory < 1 or hoveredCategory == 1 then
					hoveredCategory = 1

				else
					if currentPage - 1 >= 1 then
						currentPage = currentPage - 1
					end
					
					hoveredCategory = hoveredCategory - 1
					if selectedCategory == 2 then
						if selectedSubCategory ~= 0 then
							if isGTAUpgradeSlot(tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeSlot"]) then
								showNextOpticalUpgrade()
							end
						end
					end
					
					if selectedCategory == 3 then
						if hoveredCategory == 1 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color1")
						
						elseif hoveredCategory == 2 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color2")
						elseif hoveredCategory == 3 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color3")
						elseif hoveredCategory == 4 then
							destroyColorPicker()
							setVehicleColorsToDefault()
							savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
							savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

							createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "headlight")
						end
					elseif selectedCategory == 4 then
						if selectedSubCategory == 1 then
							triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "front", loopTable[hoveredCategory]["tuningData"])
						elseif selectedSubCategory == 2 then
							triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "rear", loopTable[hoveredCategory]["tuningData"])
						elseif selectedSubCategory == 4 then
							triggerServerEvent("tuning:buyVariant", localPlayer, enteredVehicle, loopTable[hoveredCategory]["tuningData"])
						elseif selectedSubCategory == 6 then
							exports.sarp_paintjobs:setVehiclePaintjob(enteredVehicle, loopTable[hoveredCategory]["tuningData"])
						end
					end
					
					playSoundEffect("menunavigate.mp3")
				end
			elseif key == "enter" then
				if not promptDialog["state"] then
					if selectedCategory == 0 then
						selectedCategory, currentPage, hoveredCategory = hoveredCategory, 1, 1
						
						if selectedCategory == 3 then
							if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck", "Quad", "Bike"}) then
								savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
								savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}

								createColorPicker(enteredVehicle, panelX, (panelY + (logoHeight * scaleFactor) + rowHeight + (categoryCount * rowHeight) + rowHeight)-35, panelWidth - 4+4, (panelWidth / 2) * scaleFactor, "color1")
								showCursor(true)
								print(hoveredCategory)
							end

						end
						playSoundEffect("menuenter.mp3")
					elseif selectedCategory ~= 0 and selectedSubCategory == 0 then
						if selectedCategory == 1 then
							local componentCompatible = false
							
							if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck", "Quad", "Bike"}) then
								local tuningDataName = loopTable[hoveredCategory]["upgradeData"]
								local equippedTuningID = getElementData(enteredVehicle, "vehicle.tuning."..tuningDataName) or 1
								
								if tuningDataName ~= "nitro" then
									equippedTuning = equippedTuningID
									componentCompatible = true
								end
							end
						
							if componentCompatible then
								setCameraAndComponentVisible()
								selectedSubCategory, currentPage, hoveredCategory = hoveredCategory, 1, 1
							end
						elseif selectedCategory == 2 then
							if isGTAUpgradeSlot(loopTable[hoveredCategory]["upgradeSlot"]) then
								local upgradeSlot = loopTable[hoveredCategory]["upgradeSlot"]
								local compatibleUpgrades = getVehicleCompatibleUpgrades(enteredVehicle, upgradeSlot)
								
								if compatibleUpgrades[1] == nil then
									print("erre nincs ilyen tuning")
								else
									setCameraAndComponentVisible()
									compatibleOpticalUpgrades = compatibleUpgrades
									equippedTuning = getVehicleUpgradeOnSlot(enteredVehicle, upgradeSlot)
									
									table.insert(tuningMenu[selectedCategory]["availableUpgrades"], {
										["categoryName"] = "Gyári",
										["tuningPrice"] = 0,
										["upgradeID"] = 0
									})
									
									for id, upgrade in pairs(compatibleOpticalUpgrades) do
										table.insert(tuningMenu[selectedCategory]["availableUpgrades"], {
											["categoryName"] = tuningMenu[selectedCategory]["subMenu"][hoveredCategory]["categoryName"] .. " " .. id,
											["tuningPrice"] = tuningMenu[selectedCategory]["subMenu"][hoveredCategory]["tuningPrice"],
											["upgradeID"] = upgrade
										})
									end
									
									selectedSubCategory, currentPage, hoveredCategory = hoveredCategory, 1, 1
									showDefaultOpticalUpgrade()
								end
							end
						elseif selectedCategory == 3 then
							promptDialog = {
								["state"] = true,
								["itemName"] = categoryName .. " (" .. loopTable[hoveredCategory]["categoryName"] .. ")",
								["itemPrice"] = loopTable[hoveredCategory]["tuningPrice"]
							}
						elseif selectedCategory == 4 then
							local componentCompatible = false
							
							if hoveredCategory == 1 then
								if isComponentCompatible(enteredVehicle, "Automobile") then
									equippedTuning = getVehicleWheelSize(enteredVehicle, "front")
									triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "front", loopTable[hoveredCategory]["subMenu"][1]["tuningData"])
									componentCompatible = true
								end
							elseif hoveredCategory == 2 then
								if isComponentCompatible(enteredVehicle, "Automobile") then
									equippedTuning = getVehicleWheelSize(enteredVehicle, "rear")
									triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "rear", loopTable[hoveredCategory]["subMenu"][1]["tuningData"])

									componentCompatible = true
								end
							elseif hoveredCategory == 3 then
								if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck", "Quad"}) then
									local driveType = getVehicleHandling(enteredVehicle)["driveType"]

									equippedTuning = (driveType == "fwd" and 1) or (driveType == "awd" and 2) or (driveType == "rwd" and 3)
									componentCompatible = true
								end
							elseif hoveredCategory == 4 then
								if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck", "Quad", "Bike"}) then
									outputDebugString("asd")
									equippedTuning = (getElementData(enteredVehicle, "tuning.variant"))
									triggerServerEvent("tuning:buyVariant", localPlayer, enteredVehicle, loopTable[hoveredCategory]["subMenu"][1]["tuningData"])
									componentCompatible = true
								end
							elseif hoveredCategory == 5 then
								if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck"}) then
									equippedTuning = (getElementData(enteredVehicle, "tuning.lsdDoor") and 2) or 1

									setVehicleDoorOpenRatio(enteredVehicle, 2, 1, 500)
									setVehicleDoorOpenRatio(enteredVehicle, 3, 1, 500)

									setVehicleDoorToLSD(enteredVehicle, true)

									componentCompatible = true
								end
							elseif hoveredCategory == 6 then
								if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck"}) then
									equippedTuning = getElementData(enteredVehicle, "vehicle.paintjob") + 1
									outputDebugString(equippedTuning)
									allowedPaintjobs = exports.sarp_paintjobs:getVehiclePaintjobs(enteredVehicle)
									for i=1, allowedPaintjobs do
										table.insert(tuningMenu[4]["subMenu"][6]["subMenu"], {["categoryName"] = "Paintjob "..i, ["tuningPrice"] = 1800, ["tuningData"] = i})
									end
									exports.sarp_paintjobs:setVehiclePaintjob(enteredVehicle, equippedTuning - 1)
									componentCompatible = true
								end
							elseif hoveredCategory == 7 then
								if isComponentCompatible(enteredVehicle, {"Automobile", "Monster Truck", "Quad", "Bike", "BMX"}) then
									local steeringLock = getVehicleHandling(enteredVehicle)["steeringLock"]
								
									equippedTuning = (steeringLock == 30 and 2) or (steeringLock == 40 and 3) or (steeringLock == 50 and 4) or (steeringLock == 60 and 5) or 1
									componentCompatible = true
								end
							end
							
							if componentCompatible then
								setCameraAndComponentVisible()
								selectedSubCategory, hoveredCategory, currentPage = hoveredCategory, 1, 1
							end
						end
						
						playSoundEffect("menuenter.mp3")
					elseif selectedCategory ~= 0 and selectedSubCategory ~= 0 then
						promptDialog = {
							["state"] = true,
							["itemName"] = categoryName .. " (" .. loopTable[hoveredCategory]["categoryName"] .. ")",
							["itemPrice"] = loopTable[hoveredCategory]["tuningPrice"]
						}					
					end
				else
					if selectedCategory == 1 then
						if hoveredCategory == equippedTuning then
							exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
							promptDialog["state"] = false
							return
						else
							local oldTuningDataName = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeData"]
							local oldTuningData = getElementData(enteredVehicle, "vehicle.tuning."..oldTuningDataName) or 1

							local oldTuningDataName2 = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["subMenu"][oldTuningData]["tuningData"]
							
							local tuningName = tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeData"]
							setElementData(enteredVehicle, "vehicle.tuning."..tuningName, hoveredCategory, true)

							
							if tuningName ~= "nitro" then

								triggerServerEvent("tuning:performanceUpgrade", localPlayer, enteredVehicle, loopTable[hoveredCategory]["tuningData"], oldTuningDataName2)
								equippedTuning = hoveredCategory
							end	
							promptDialog["state"] = false
							exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
						end
					elseif selectedCategory == 2 then
						if isGTAUpgradeSlot(tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeSlot"]) then
							if equippedTuning == loopTable[hoveredCategory]["upgradeID"] then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else

								if loopTable[hoveredCategory]["upgradeID"] == 0 then
									triggerServerEvent("tuning:opticalUpgrade", localPlayer, enteredVehicle, "remove", equippedTuning)
									equippedTuning = 0
								else
									triggerServerEvent("tuning:opticalUpgrade", localPlayer, enteredVehicle, "add", loopTable[hoveredCategory]["upgradeID"])
									equippedTuning = loopTable[hoveredCategory]["upgradeID"]
								end
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
							end
						end
					
					elseif selectedCategory == 3 then
						savedVehicleColors["all"] = {getVehicleColor(enteredVehicle, true)}
						savedVehicleColors["headlight"] = {getVehicleHeadLightColor(enteredVehicle)}
						triggerServerEvent("tuning:updateColor", localPlayer, enteredVehicle, savedVehicleColors["all"], savedVehicleColors["headlight"])
						promptDialog["state"] = false
						exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
					elseif selectedCategory == 4 then
						if selectedSubCategory == 1 or selectedSubCategory == 2 then
							local vehicleSide = (selectedSubCategory == 1 and "front") or (selectedSubCategory == 2 and "rear")
							
							if hoveredCategory == equippedTuning then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else
								triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, vehicleSide, loopTable[hoveredCategory]["tuningData"])

								equippedTuning = hoveredCategory
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
							end
						elseif selectedSubCategory == 3 then
							if hoveredCategory == equippedTuning then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else
								triggerServerEvent("tuning:handlingUpdate", localPlayer, enteredVehicle, tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["propertyName"], loopTable[hoveredCategory]["tuningData"])

								equippedTuning = hoveredCategory
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
							end
						elseif selectedSubCategory == 4 then
							if hoveredCategory == equippedTuning then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else
								setElementData(enteredVehicle, "tuning.variant", loopTable[hoveredCategory]["tuningData"], true)
								triggerServerEvent("tuning:buyVariant2", localPlayer, enteredVehicle, loopTable[hoveredCategory]["tuningData"])
								equippedTuning = hoveredCategory
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
							end
						elseif selectedSubCategory == 5 then
							if hoveredCategory == equippedTuning then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else
								setVehicleDoorToLSD(enteredVehicle, loopTable[hoveredCategory]["tuningData"])

								triggerServerEvent("tuning:buyLSDDoor", localPlayer, enteredVehicle, loopTable[hoveredCategory]["tuningData"])

								equippedTuning = hoveredCategory
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
							end							
						elseif selectedSubCategory == 6 then
							if hoveredCategory == equippedTuning then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else
								setElementData(enteredVehicle, "vehicle.paintjob", 0)
								setElementData(enteredVehicle, "vehicle.paintjob", loopTable[hoveredCategory]["tuningData"])
								exports.sarp_paintjobs:setVehiclePaintjob(enteredVehicle, loopTable[hoveredCategory]["tuningData"])
								equippedTuning = hoveredCategory
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")
							end
						elseif selectedSubCategory == 7 then
							if hoveredCategory == equippedTuning then
								exports.sarp_hud:showInfobox("error", "Ez a tuning már megtalálható a te járművedben!")
								promptDialog["state"] = false
							else
								triggerServerEvent("tuning:setSteeringLock", localPlayer, enteredVehicle, loopTable[hoveredCategory]["tuningData"])
								equippedTuning = hoveredCategory
								promptDialog["state"] = false
								exports.sarp_hud:showInfobox("success", "Sikeres vásárlás!")							
							end
						end
					end
				end
			end
		
			if key == "backspace" then
				if promptDialog["state"] then
					promptDialog["state"] = false
				else
					if selectedCategory == 0 then
						triggerEvent("tuning:hideMenu", localPlayer)
					elseif selectedCategory ~= 0 and selectedSubCategory == 0 then
						if selectedCategory == 3 then -- Color
							destroyColorPicker()
							setVehicleColorsToDefault()
							showCursor(false)
						end

						selectedCategory, hoveredCategory, currentPage = 0, 1, 1
					elseif selectedCategory ~= 0 and selectedSubCategory ~= 0 then
						if selectedCategory == 2 then
							if selectedSubCategory ~= 0 then
								if isGTAUpgradeSlot(tuningMenu[selectedCategory]["subMenu"][selectedSubCategory]["upgradeSlot"]) then
									resetOpticalUpgrade() -- reset to equipped upgrade
									tuningMenu[selectedCategory]["availableUpgrades"] = {}
									equippedTuning = 1
								end
							end
						elseif selectedCategory == 4 then
							if selectedSubCategory == 1 then
								local defaultWheelSize = (equippedTuning == 1 and "verynarrow") or (equippedTuning == 2 and "narrow") or (equippedTuning == 3 and "default") or (equippedTuning == 4 and "wide") or (equippedTuning == 5 and "verywide")

								triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "front", defaultWheelSize)							
							elseif selectedSubCategory == 2 then
								local defaultWheelSize = (equippedTuning == 1 and "verynarrow") or (equippedTuning == 2 and "narrow") or (equippedTuning == 3 and "default") or (equippedTuning == 4 and "wide") or (equippedTuning == 5 and "verywide")

								triggerServerEvent("tuning:vehicleWheelWidth", localPlayer, enteredVehicle, "rear", defaultWheelSize)
							elseif selectedSubCategory == 4 then
								local defaultVariant = getElementData(enteredVehicle, "tuning.variant") or 255
								triggerServerEvent("tuning:buyVariant", localPlayer, enteredVehicle, defaultVariant)
							elseif selectedSubCategory == 5 then
								setVehicleDoorOpenRatio(enteredVehicle, 2, 0, 500)
								setVehicleDoorOpenRatio(enteredVehicle, 3, 0, 500)

								setVehicleDoorToLSD(enteredVehicle, ((equippedTuning == 1 and false) or (equippedTuning == 2 and true)))
							elseif selectedSubCategory == 6 then
								exports.sarp_paintjobs:setVehiclePaintjob(enteredVehicle, getElementData(enteredVehicle, "vehicle.paintjob"))
								tuningMenu[4]["subMenu"][6]["subMenu"] = {
									[1] = {["categoryName"] = "Nincs", ["tuningPrice"] = 0, ["tuningData"] = 0},
								}
							end
						end
					
						if enteredVehicle then
							for component in pairs(getVehicleComponents(enteredVehicle)) do
								if component == selectedComponent then
									setVehicleComponentVisible(enteredVehicle, component, true)
								end
							end
						end
						moveCameraToDefaultPosition()
						selectedSubCategory, hoveredCategory, currentPage = 0, 1, 1
					end
					
					playSoundEffect("menuback.mp3")
				end
			end
		
			if key == "mouse_wheel_up" then
				if not isCursorShowing() and not isMTAWindowActive() then
					cameraSettings["zoom"] = math.max(cameraSettings["zoom"] - 5, 30)
					cameraSettings["zoomTick"] = getTickCount()
				end
			elseif key == "mouse_wheel_down" then
				if not isCursorShowing() and not isMTAWindowActive() then
					cameraSettings["zoom"] = math.min(cameraSettings["zoom"] + 5, 60)
					cameraSettings["zoomTick"] = getTickCount()
				end
			end		
		end
	end
end

function cameraRender()
	if panelState and enteredVehicle then
		local _, _, _, _, _, _, roll, fov = getCameraMatrix()
		local cameraZoomProgress = (getTickCount() - cameraSettings["zoomTick"]) / 500
		local cameraZoomAnimation = interpolateBetween(fov, 0, 0, cameraSettings["zoom"], 0, 0, cameraZoomProgress, "Linear")

		if cameraSettings["moveState"] == "moveToElement" then
			local currentCameraX, currentCameraY, currentCameraZ, currentCameraRotX, currentCameraRotY, currentCameraRotZ = getCameraMatrix()
			local cameraProgress = (getTickCount() - cameraSettings["moveTick"]) / 1000
			local cameraX, cameraY, cameraZ, componentX, componentY, componentZ = _getCameraPosition("component")
			local newCameraX, newCameraY, newCameraZ = interpolateBetween(currentCameraX, currentCameraY, currentCameraZ, cameraX, cameraY, cameraZ, cameraProgress, "Linear")
			local newCameraRotX, newCameraRotY, newCameraRotZ = interpolateBetween(currentCameraRotX, currentCameraRotY, currentCameraRotZ, componentX, componentY, componentZ, cameraProgress, "Linear")
			local newCameraZoom = interpolateBetween(fov, 0, 0, 60, 0, 0, cameraProgress, "Linear")

			setCameraMatrix(newCameraX, newCameraY, newCameraZ, newCameraRotX, newCameraRotY, newCameraRotZ, roll, newCameraZoom)

			if cameraProgress > 0.5 then
				cameraSettings["moveState"] = "freeMode"
				cameraSettings["zoom"] = 60
			end
		elseif cameraSettings["moveState"] == "backToVehicle" then
			local currentCameraX, currentCameraY, currentCameraZ, currentCameraRotX, currentCameraRotY, currentCameraRotZ = getCameraMatrix()
			local cameraProgress = (getTickCount() - cameraSettings["moveTick"]) / 1000
			local cameraX, cameraY, cameraZ, vehicleX, vehicleY, vehicleZ = _getCameraPosition("vehicle")
			local newCameraX, newCameraY, newCameraZ = interpolateBetween(currentCameraX, currentCameraY, currentCameraZ, cameraX, cameraY, cameraZ, cameraProgress, "Linear")
			local newCameraRotX, newCameraRotY, newCameraRotZ = interpolateBetween(currentCameraRotX, currentCameraRotY, currentCameraRotZ, vehicleX, vehicleY, vehicleZ, cameraProgress, "Linear")
			local newCameraZoom = interpolateBetween(fov, 0, 0, 60, 0, 0, cameraProgress, "Linear")

			setCameraMatrix(newCameraX, newCameraY, newCameraZ, newCameraRotX, newCameraRotY, newCameraRotZ, roll, newCameraZoom)

			if cameraProgress > 0.5 then
				cameraSettings["moveState"] = "freeMode"
				cameraSettings["zoom"] = 60
			end
		elseif cameraSettings["moveState"] == "freeMode" then
			local cameraX, cameraY, cameraZ, elementX, elementY, elementZ = _getCameraPosition("both")

			setCameraMatrix(cameraX, cameraY, cameraZ, elementX, elementY, elementZ, roll, cameraZoomAnimation)

			if getKeyState("mouse1") and not isCursorShowing() and not isMTAWindowActive() and not promptDialog["state"] then
				cameraSettings["freeModeActive"] = true
			else
				cameraSettings["freeModeActive"] = false
			end
		end
	end
end

function cameraCursorMove(cursorX, cursorY)
	if panelState and enteredVehicle then
		if cameraSettings["freeModeActive"] then
			local differentX, differentY = cursorX - 0.5, cursorY - 0.5
			local cameraX = cameraSettings["currentX"] - differentX * cameraSettings["movingSpeed"]
			local cameraY = cameraSettings["currentY"] - differentX * cameraSettings["movingSpeed"]
			local cameraZ = cameraSettings["currentZ"] + (differentY * cameraSettings["movingSpeed"]) / math.pi

			cameraZ = math.max(cameraSettings["minimumZ"], math.min(cameraSettings["maximumZ"], cameraZ))

			cameraSettings["currentX"] = cameraX
			cameraSettings["currentY"] = cameraY
			cameraSettings["currentZ"] = cameraZ
		end
	end
end

function moveCameraToComponent(component, offsetX, offsetZ, zoom)
	if component then
		local _, _, vehicleRotation = getElementRotation(enteredVehicle)

		offsetX = offsetX or cameraSettings["defaultX"]
		offsetZ = offsetZ or 15
		zoom = zoom or 9

		local cameraRotation = vehicleRotation + offsetX

		cameraSettings["moveState"] = "moveToElement"
		cameraSettings["moveTick"] = getTickCount()
		cameraSettings["viewingElement"] = component
		cameraSettings["currentX"] = math.rad(cameraRotation)
		cameraSettings["currentY"] = math.rad(cameraRotation)
		cameraSettings["currentZ"] = math.rad(offsetZ)
		cameraSettings["distance"] = zoom
	end
end

function moveCameraToDefaultPosition()
	cameraSettings["moveState"] = "backToVehicle"
	cameraSettings["moveTick"] = getTickCount()
	cameraSettings["viewingElement"] = enteredVehicle
	selectedComponent = nil

	cameraSettings["currentX"] = cameraSettings["defaultX"]
	cameraSettings["currentY"] = cameraSettings["defaultX"]
	cameraSettings["currentZ"] = math.rad(15)
	cameraSettings["distance"] = 9
end

function _getCameraPosition(element)
	if element == "component" then
		local componentX, componentY, componentZ = getVehicleComponentPosition(enteredVehicle, cameraSettings["viewingElement"])
		local elementX, elementY, elementZ = getPositionFromElementOffset(enteredVehicle, componentX, componentY, componentZ)
		local elementZ = elementZ + 0.2

		local cameraX = elementX + math.cos(cameraSettings["currentX"]) * cameraSettings["distance"]
		local cameraY = elementY + math.sin(cameraSettings["currentY"]) * cameraSettings["distance"]
		local cameraZ = elementZ + math.sin(cameraSettings["currentZ"]) * cameraSettings["distance"]

		return cameraX, cameraY, cameraZ, elementX, elementY, elementZ
	elseif element == "vehicle" then
		local elementX, elementY, elementZ = getElementPosition(enteredVehicle)
		local elementZ = elementZ + 0.2

		local cameraX = elementX + math.cos(cameraSettings["currentX"]) * cameraSettings["distance"]
		local cameraY = elementY + math.sin(cameraSettings["currentY"]) * cameraSettings["distance"]
		local cameraZ = elementZ + math.sin(cameraSettings["currentZ"]) * cameraSettings["distance"]

		return cameraX, cameraY, cameraZ, elementX, elementY, elementZ
	elseif element == "both" then
		if type(cameraSettings["viewingElement"]) == "string" then
			local componentX, componentY, componentZ = getVehicleComponentPosition(enteredVehicle, cameraSettings["viewingElement"])

			elementX, elementY, elementZ = getPositionFromElementOffset(enteredVehicle, componentX, componentY, componentZ)
		else
			elementX, elementY, elementZ = getElementPosition(enteredVehicle)
		end

		local elementZ = elementZ + 0.2

		local cameraX = elementX + math.cos(cameraSettings["currentX"]) * cameraSettings["distance"]
		local cameraY = elementY + math.sin(cameraSettings["currentY"]) * cameraSettings["distance"]
		local cameraZ = elementZ + math.sin(cameraSettings["currentZ"]) * cameraSettings["distance"]

		return cameraX, cameraY, cameraZ, elementX, elementY, elementZ
	end
end

function isValidComponent(vehicle, componentName)
	if vehicle and componentName then
		for component in pairs(getVehicleComponents(vehicle)) do
			if componentName == component then
				return true
			end
		end
	end

	return false
end

function getPositionFromElementOffset(element, offsetX, offsetY, offsetZ)
	local elementMatrix = getElementMatrix(element)
    local elementX = offsetX * elementMatrix[1][1] + offsetY * elementMatrix[2][1] + offsetZ * elementMatrix[3][1] + elementMatrix[4][1]
    local elementY = offsetX * elementMatrix[1][2] + offsetY * elementMatrix[2][2] + offsetZ * elementMatrix[3][2] + elementMatrix[4][2]
    local elementZ = offsetX * elementMatrix[1][3] + offsetY * elementMatrix[2][3] + offsetZ * elementMatrix[3][3] + elementMatrix[4][3]

    return elementX, elementY, elementZ
end

function setCameraAndComponentVisible()
	if getVehicleType(enteredVehicle) == "Automobile" then
		if loopTable[hoveredCategory]["cameraSettings"] then
			local cameraSetting = loopTable[hoveredCategory]["cameraSettings"]

			if isValidComponent(enteredVehicle, cameraSetting[1]) then
				moveCameraToComponent(cameraSetting[1], cameraSetting[2], cameraSetting[3], cameraSetting[4])
				playSound("files/sounds/cammove.mp3")
			end

			if cameraSetting[5] then
				selectedComponent = cameraSetting[1]
				setVehicleComponentVisible(enteredVehicle, cameraSetting[1], false)
			end
		end
	end
end

function moveCameraToComponent(component, offsetX, offsetZ, zoom)
	if component then
		local _, _, vehicleRotation = getElementRotation(enteredVehicle)

		offsetX = offsetX or cameraSettings["defaultX"]
		offsetZ = offsetZ or 15
		zoom = zoom or 9

		local cameraRotation = vehicleRotation + offsetX

		cameraSettings["moveState"] = "moveToElement"
		cameraSettings["moveTick"] = getTickCount()
		cameraSettings["viewingElement"] = component
		cameraSettings["currentX"] = math.rad(cameraRotation)
		cameraSettings["currentY"] = math.rad(cameraRotation)
		cameraSettings["currentZ"] = math.rad(offsetZ)
		cameraSettings["distance"] = zoom
	end
end

function isComponentCompatible(vehicle, vehicleType)
	if vehicle and vehicleType then
		if type(vehicleType) == "string" then
			if getVehicleType(vehicle) == vehicleType then
				return true
			else
				--exports.sas_hud:addNotification("A kiválasztott elem ("..loopTable[hoveredCategory]["categoryName"].. ") nem kompatibilis ezzel a járművel.", "error")
			end
		elseif type(vehicleType) == "table" then
			local typeFounded = false

			for _, modelType in pairs(vehicleType) do
				if modelType == getVehicleType(vehicle) then
					typeFounded = true
				end
			end

			if typeFounded then
				return true
			else
				--exports.sas_hud:addNotification("A kiválasztott elem ("..loopTable[hoveredCategory]["categoryName"].. ") nem kompatibilis ezzel a járművel.", "error")
			end
		end
	end

	return false
end

function setVehicleColorsToDefault()
	local vehicleColor = savedVehicleColors["all"]
	local vehicleLightColor = savedVehicleColors["headlight"]

	setVehicleColor(enteredVehicle, vehicleColor[1], vehicleColor[2], vehicleColor[3], vehicleColor[4], vehicleColor[5], vehicleColor[6], vehicleColor[7], vehicleColor[8], vehicleColor[9])
	setVehicleHeadLightColor(enteredVehicle, vehicleLightColor[1], vehicleLightColor[2], vehicleLightColor[3])
end

function isGTAUpgradeSlot(slot)
	if slot then
		for i = 0, 16 do
			if slot == i then
				return true
			end
		end
	end

	return false
end

function showDefaultOpticalUpgrade()
	if panelState then
		if enteredVehicle then
			if equippedTuning ~= 0 then
				removeVehicleUpgrade(enteredVehicle, equippedTuning)
			elseif equippedTuning == 0 then
				removeVehicleUpgrade(enteredVehicle, compatibleOpticalUpgrades[hoveredCategory])
			end
		end
	end
end

function showNextOpticalUpgrade()
	if panelState then
		if enteredVehicle then
			if hoveredCategory - 1 == 0 then
				resetOpticalUpgrade()
			else
				addVehicleUpgrade(enteredVehicle, compatibleOpticalUpgrades[hoveredCategory - 1])
			end
		end
	end
end

function resetOpticalUpgrade()
	if panelState then
		if enteredVehicle then
			if equippedTuning ~= 0 then
				addVehicleUpgrade(enteredVehicle, equippedTuning)
			else
				if hoveredCategory - 1 == 0 then
					removeVehicleUpgrade(enteredVehicle, compatibleOpticalUpgrades[hoveredCategory])
				else
					removeVehicleUpgrade(enteredVehicle, compatibleOpticalUpgrades[hoveredCategory - 1])
				end
			end
		end
	end
end

function playSoundEffect(soundFile)
	if soundFile then
		local soundEffect = playSound("files/sounds/" .. soundFile, false)

		setSoundVolume(soundEffect, 0.5)
	end
end

function formatNumber(amount, stepper)
	local left, center, right = string.match(math.floor(amount), "^([^%d]*%d)(%d*)(.-)$")
	return left .. string.reverse(string.gsub(string.reverse(center), "(%d%d%d)", "%1" .. (stepper or " "))) .. right
end

function getVehicleWheelSize(vehicle, side)
	if vehicle and side then
		local flags = getVehicleHandling(vehicle)["handlingFlags"]

		for name, flag in pairs(availableWheelSizes[side]) do
			if isFlagSet(flags, flag[1]) then
				return flag[2]
			end
		end

		return 3
	end
end

function isFlagSet(val, flag)
	return (bitAnd(val, flag) == flag)
end