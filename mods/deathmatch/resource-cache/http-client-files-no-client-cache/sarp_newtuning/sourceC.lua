local sx, sy = guiGetScreenSize()

local responsiveMultipler = exports.sarp_hud:getResponsiveMultipler()

local isRender, selected, selected2

local buttons = {}
local activeButton = false
local activeButton2 = false

local aTuningMenu = false

local statistic = {}
local statisticDetails = {}
local statisticText = {
    ["maxVelocity"] = "Végsebesség",
    ["engineAcceleration"] = "Gyorsulás",
    ["brakeDeceleration"] = "Fékek",
    ["tractionLoss"] = "Tapadás",
}

local function respc(x)
	return math.ceil(x * responsiveMultipler)
end

addEventHandler("onClientResourceStart", resourceRoot, function()
	loadFonts()
end)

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

exports.sarp_admin:addAdminCommand("atuning", 9, "Admin tuning menü")
addCommandHandler("atuning", 
    function(cmd)
        if getElementData(localPlayer, "acc.adminLevel") >= 9 then
            if not aTuningMenu then
                isRender = true
                selected = 0
                selected2 = 0

                getVehicleStatistic(getPedOccupiedVehicle(localPlayer))
                executeCommandHandler("toghud")
                addEventHandler("onClientRender", root, renderMainMenu)
                addEventHandler("onClientClick", root, menuClick)
                toggleAllControls(false)
            else
                destroyVehicleStatisticData()
                showCursor(false)

                isRender = false
                selected = 0
                selected2 = 0
                destroySelector()
            
                executeCommandHandler("toghud")
            
                toggleAllControls(true)
                setCameraTarget(localPlayer)
                
                removeEventHandler("onClientRender", root, renderMainMenu)
                removeEventHandler("onClientClick", root, menuClick)
            end
        end
    end
)

addEventHandler("onClientMarkerHit", root,
    function(hitPlayer, matchingDimension)
        if getElementData(source, "tuning.marker") then
            if getPedOccupiedVehicleSeat(localPlayer) ~= 0 then return end
            if hitPlayer == localPlayer and matchingDimension then
                local veh = getPedOccupiedVehicle(localPlayer)

                if veh then
                    if string.lower(getVehicleType(veh)) ~= string.lower("Automobile") then
                        exports.sarp_hud:showInfobox("error", "Csak kocsit tuningolhatsz.")
                        return
                    end

                    if not getElementData(source, "tuning.marker.inPlayer") then
                        isRender = true
                        selected = 0
                        selected2 = 0

                        triggerServerEvent("enterTuningMarker", localPlayer, localPlayer, source)

                        executeCommandHandler("toghud")
                        addEventHandler("onClientRender", root, renderMainMenu)
                        addEventHandler("onClientClick", root, menuClick)
                        toggleAllControls(false)  

                        setTimer(
                            function()
                                local _, _, vehicleRotation = getElementRotation(veh)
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
                                
                                addEventHandler("onClientPreRender", root, cameraRender)
                                addEventHandler("onClientCursorMove", root, cameraCursorMove)  
                                getVehicleStatistic(getPedOccupiedVehicle(localPlayer))
                            end, 500, 1
                        )
                    end
                end
            end
        end
    end
)

addEventHandler("onClientResourceStop", getRootElement(),
    function ()
        if isRender then
            exitTuningMarker()
        end
    end
)

function exitTuningMarker()
    showCursor(false)
    triggerServerEvent("exitTuningMarker", localPlayer, localPlayer)
    isRender = false
    selected = 0
    selected2 = 0
    destroySelector()

    executeCommandHandler("toghud")
    destroyVehicleStatisticData()

    toggleAllControls(true)
    setCameraTarget(localPlayer)
    removeEventHandler("onClientPreRender", root, cameraRender)
    removeEventHandler("onClientCursorMove", root, cameraCursorMove)
    removeEventHandler("onClientRender", root, renderMainMenu)
    removeEventHandler("onClientClick", root, menuClick)

end

function renderMainMenu()
    if not getPedOccupiedVehicle(localPlayer) then
        exitTuningMarker()
    end

    local nowTick = getTickCount()

    if isSelectorRender then
        local w, h = 221, 30
        local x, y = 10, sy/2 - (h + 14 + 380)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
        
        if selectorCache["type"] == 1 then
            local price = tuningPrices[selectorCache["data"]][selectorCache["now"]][1]
            local isPP = tuningPrices[selectorCache["data"]][selectorCache["now"]][2]

            if not isPP then
                if selectorCache["now"] == 1 then
                    dxDrawText("Tuning ára: 0 #7cc576$", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
                else
                    dxDrawText("Tuning ára: "..price.." #7cc576$", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
                end
            else
                dxDrawText("Tuning ára: "..price.." #32b3efPP", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
            end     
        else
            if not selectorCache["price"][2] then
                if selectorCache["now"] == 0 then
                    dxDrawText("Tuning ára: 0 #7cc576$", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
                else
                    dxDrawText("Tuning ára: "..selectorCache["price"][1].." #7cc576$", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
                end
            else
                dxDrawText("Tuning ára: "..selectorCache["price"][1].." #32b3efPP", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
            end
        end
    elseif isPickerRender then
        local w, h = 221, 30
        local x, y = 10, sy/2 - (h + 14 + 380)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        if not pickerData["price"][2] then
            dxDrawText("Tuning ára: "..pickerData["price"][1].." #7cc576$", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
        else
            dxDrawText("Tuning ára: "..pickerData["price"][1].." #32b3efPP", x + 5, y, x + 5, y + h, tocolor(130, 130, 130, 255), 1, Roboto11, "left", "center", false, false, false, true)
        end
    end

    buttons = {}

    local w, h = 221, 130
    local x, y = 10, sy/2 - (h + 14 + 192)/2
    dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)


    local startX, startY = x + 3, y + 3

    for k,v in pairs(tuningButtons) do
        local name = v["name"]
        local w2, h2 = 215, 25

        dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
        buttons["button:mainMenu:"..k] = {startX, startY, w2, h2}

        if activeButton == "button:mainMenu:"..k then
            dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
            dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
        elseif selected == k then
            dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
            dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
        else
            dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
        end
        startY = startY + h2 + 8
    end

    local mainButtons = {
        {"Vásárlás", "buy"},
        {"Vissza", "back"},
        {"Kilépés", "exit"},
    }

    local w, h = 220, 33*(#mainButtons) - 1
    local x, y = 10, sy/2 - (h - 50)/2
    dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

    local startX, startY = x + 3, y + 3

    for i, v in pairs(mainButtons) do
        local name = v[1]
        local w2, h2 = 215, 25

        --dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
        buttons["button:mainButton:"..v[2]] = {startX, startY, w2, h2}

        if v[2] == "buy" then
            if activeButton == "button:mainButton:buy" then
                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(51, 214, 15, 255 * 0.8), "outer", tocolor(51, 214, 15, 255 * 0.8), false, false)
                dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(51, 214, 15, 255 * 0.3), "outer", tocolor(51, 214, 15, 255 * 0.3), false, false)
                dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end
        elseif v[2] == "back" then
            if activeButton == "button:mainButton:back" then
                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")         
            else
                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
                dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end
        elseif v[2] == "exit" then
            if activeButton == "button:mainButton:exit" then
                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(222, 4, 4, 255 * 0.8), "outer", tocolor(222, 4, 4, 255 * 0.8), false, false)
                dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(222, 4, 4, 255 * 0.4), "outer", tocolor(222, 4, 4, 255 * 0.4), false, false)
                dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end
        end

        startY = startY + h2 + 8
    end

    if tuningButtons[selected] then
        if tuningButtons[selected]["buttons"] then
            local w, h = 221, 33 * (#tuningButtons[selected]["buttons"]) - 1
            local x, y = 12 + 226, sy/2 - (h + 14 + 192)/2
            dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

            local startX, startY = x + 3, y + 3

            for k, v in pairs(tuningButtons[selected]["buttons"]) do
                local name = v["name"]
                local w2, h2 = 215, 25

                dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
                buttons["button:secondMenu:"..k] = {startX, startY, w2, h2}
          
                if activeButton == "button:secondMenu:"..k then
                    dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                    dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                elseif selected2 == k then
                    dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                    dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(name, startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                end

                startY = startY + h2 + 8
            end
        end
    end

    local w2, h2 = 223, 192
    startY = startY + 5

    dxDrawRectangle(x, startY, w2, h2, tocolor(44, 44, 44, 255))
    dxDrawRectangle(x, startY, w2, 36, tocolor(0, 0, 0, 255*0.3))
    dxDrawText("Jármű adatok", x, startY, x + w2, startY + 36, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
    
    startY = startY + 36 + 2
    for k, v in pairs(statistic) do
        if statisticDetails[k.."Animation"] then
            local startTick = statisticDetails[k.."AnimationTick"]
            local endTick = startTick + 250
            
            local elapsedTime = nowTick - startTick
            local duration = 2500
            local progress = elapsedTime / duration
            local alph = interpolateBetween(
                statisticDetails["real"..k], 0, 0,
                statisticDetails[k], 0, 0,
                progress, "InOutQuad"
            )

            statisticDetails["real"..k] = alph
            
            if progress >= 1 then
                statisticDetails[k.."Animation"] = false
            end
        end

        local name = statisticText[k]
        local val = statisticDetails["real"..k]

        dxDrawText(name, x, startY, x + w, startY + 16, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
        startY = startY + 16

        local w2, h2 = 215, 20
        dxDrawRectangle(x + w/2 - w2/2, startY, w2, h2, tocolor(0,0,0,255 * 0.3))
        dxDrawRectangle(x + w/2 - w2/2 + 1, startY + 1, (w2 - 2) * val, h2 - 2, tocolor(61, 122, 188, 255))
        dxDrawText(math.floor(val * 100) .. "/100 %", x, startY, x + w, startY + h2, tocolor(255, 255, 255, 255), 1, Roboto11, "center", "center")

        startY = startY + 20
    end

    local moneyText = "#7cc576$ #828282" .. getElementData(localPlayer, "char.Money") or 0
    local ppText = "#828282" .. (getElementData(localPlayer, "acc.premium") or 0) .. " #32b3efPP"
    local moneyTextLength = dxGetTextWidth(moneyText, 1, Roboto14, true)
    local ppTextLength = dxGetTextWidth(ppText, 1, Roboto14, true)

    local w, h = (moneyTextLength + ppTextLength), 32
    local x, y = sx - w - 5, 10
    dxDrawRectangle(x, y, w, h, tocolor(44, 44, 44, 255))
    dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

    dxDrawText(moneyText, x + 10, y, x, y + h, tocolor(255, 255, 255, 255), 1, Roboto11, "left", "center", false, false, false, true)
    x = x + moneyTextLength + 5 
    dxDrawText(ppText, x, y, x, y + h, tocolor(255, 255, 255, 255), 1, Roboto11, "left", "center", false, false, false, true)

    -- ** Gomb vezérlés
    local cursorX, cursorY = getCursorPosition()

    activeButton = false

    if cursorX and cursorY then
        cursorX = cursorX * sx
        cursorY = cursorY * sy

        for k, v in pairs(buttons) do
            if cursorX >= v[1] and cursorX <= v[1] + v[3] and cursorY >= v[2] and cursorY <= v[2] + v[4] then
                activeButton = k
            end
        end
    end
end

function selectorRender()
    if not selected or selectorCache["gSelected"] ~= selected then
        destroySelector()
    end
    if not selected2 or selectorCache["gSelected2"] ~= selected2 then
        destroySelector()
    end

    buttons = {}

    if selectorCache["type"] == 1 then
        local w, h = 221, 33 * (#tuningNames) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i , v in pairs(tuningNames) do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:performanceType:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:performanceType:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i and selectorCache["now"] ~= 1 then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v, startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(v, startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 2 then
        local w, h = 221, 33 * (selectorCache["max"] + 1) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i = 0, selectorCache["max"] do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:optical:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:optical:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Gyári", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i.. " Típus", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Gyári", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i.. " Típus", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            else
                if i == 0 then
                    dxDrawText("Gyári", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i.. " Típus", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                end
            end           

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 4 then
        local w, h = 221, 33 * (2) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
       
        local startX, startY = x + 3, y + 3
        local listTable = {
            "Kiszerelés",
            "Beszerelés",
        }

        for i = 0, 1 do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:lsdDoor:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:lsdDoor:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 5 then
        local w, h = 221, 33 * (#selectorCache["specData"]) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i, v in pairs(selectorCache["specData"]) do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:wheelSize:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:wheelSize:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v[2], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v[2], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(v[2], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")              
            end

            startY = startY + h2 + 8
        end 
    elseif selectorCache["type"] == 7 then
        local w, h = 221, 33 * (exports.sarp_paintjobs:getVehiclePaintjobs(getPedOccupiedVehicle(localPlayer)) + 1) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i = 0, exports.sarp_paintjobs:getVehiclePaintjobs(getPedOccupiedVehicle(localPlayer)) do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:paintjob:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:paintjob:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Leszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i .." Paintjob", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Leszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i .." Paintjob", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end            
            else
                if i == 0 then
                    dxDrawText("Leszerelés", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i .." Paintjob", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                end
            end
            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 8 then
        local w, h = 221, 33 * (1) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        local text = selectorCache["now"]
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
        
        UpdatePos("plateText", {x, y, w, h})
        UpdateAlpha("plateText", tocolor(130, 130, 130, 255))  
    elseif selectorCache["type"] == 9 then
        local w, h = 221, 33 * (#selectorCache["specData"]) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2

        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
          
        local startX, startY = x + 3, y + 3

        for i, v in pairs(selectorCache["specData"]) do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:variante:"..v[2]] = {startX, startY, w2, h2}

            if activeButton2 == "button:variante:"..v[2] then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v[1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == v[2] then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v[1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(v[1], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")              
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 10 then
        local w, h = 221, 33 * (selectorCache["max"] + 1) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2

        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
          
        local startX, startY = x + 3, y + 3

        for i = 0, selectorCache["max"] do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:horn:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:horn:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Kiszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i .." Duda", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Kiszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i .." Duda", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end            
            else
                if i == 0 then
                    dxDrawText("Kiszerelés", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                else
                    dxDrawText(i .." Duda", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                end
            end
            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 11 then
        local w, h = 221, 33 * (2) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
       
        local startX, startY = x + 3, y + 3
        local listTable = {
            "Kiszerelés",
            "Beszerelés",
        }

        for i = 0, 1 do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:nitro:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:nitro:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 12 then
        local w, h = 221, 33 * (2) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
       
        local startX, startY = x + 3, y + 3
        local listTable = {
            "Kiszerelés",
            "Beszerelés",
        }

        for i = 0, 1 do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:backfire:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:backfire:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(listTable[i + 1], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 13 then   
        local w, h = 221, 33 * (selectorCache["max"]) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)
       
        local startX, startY = x + 3, y + 3
        local listTable = {
            "Alap",
            "30°",
            "40°",
            "50°",
            "60°",
        }

        for i = 1, selectorCache["max"] do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:steeringLock:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:steeringLock:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(listTable[i], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(listTable[i], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 14 then
        local w, h = 221, 33 * (#selectorCache["specData"]) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i, v in pairs(selectorCache["specData"]) do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:prop:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:prop:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v[2], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                dxDrawText(v[2], startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
            else
                dxDrawText(v[2], startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")              
            end

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 15 then
        local w, h = 221, 33 * (selectorCache["max"] + 1) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i = 0, selectorCache["max"] do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:optical:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:optical:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Gyári", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText("Beszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Gyári", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText("Beszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            else
                if i == 0 then
                    dxDrawText("Gyári", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                else
                    dxDrawText("Beszerelés", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                end
            end           

            startY = startY + h2 + 8
        end
    elseif selectorCache["type"] == 16 then
        local w, h = 221, 33 * (selectorCache["max"] + 1) - 1
        local x, y = 12 + 454, sy/2 - (h + 14 + 192)/2
        dxDrawRoundedRectangle(x, y, w, h, 3, tocolor(44, 44, 44, 255), "outer", tocolor(44, 44, 44, 255), false, false)

        local startX, startY = x + 3, y + 3

        for i = 0, selectorCache["max"] do
            local w2, h2 = 215, 25

            dxDrawRoundedRectangle(startX, startY, w2, h2, 3, tocolor(0, 0, 0, 255 * 0.3), "outer", tocolor(0, 0, 0, 255 * 0.3), false, false)
            buttons["button:airride:"..i] = {startX, startY, w2, h2}

            if activeButton2 == "button:airride:"..i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Kiszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText("Beszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            elseif selectorCache["now"] == i then
                dxDrawRoundedRectangle(startX + 1, startY + 1, w2 - 2, h2 - 2, 3, tocolor(61, 122, 188, 255), "outer", tocolor(61, 122, 188, 255), false, false)
                if i == 0 then
                    dxDrawText("Kiszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                else
                    dxDrawText("Beszerelés", startX, startY, startX + w2, startY + h2, tocolor(0, 0, 0, 255*0.8), 1, Roboto11, "center", "center")
                end
            else
                if i == 0 then
                    dxDrawText("Kiszerelés", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                else
                    dxDrawText("Beszerelés", startX, startY, startX + w2, startY + h2, tocolor(130, 130, 130, 255), 1, Roboto11, "center", "center")
                end
            end           

            startY = startY + h2 + 8
        end
    end

    -- ** Gomb vezérlés
    local cursorX, cursorY = getCursorPosition()

    activeButton2 = false

    if cursorX and cursorY then
        cursorX = cursorX * sx
        cursorY = cursorY * sy

        for k, v in pairs(buttons) do
            if cursorX >= v[1] and cursorX <= v[1] + v[3] and cursorY >= v[2] and cursorY <= v[2] + v[4] then
                activeButton2 = k
            end
        end
    end
end

function menuClick(button, state)
    if button == "left" and state == "down" then
        if activeButton then
            local button = split(activeButton, ":")

            if button[2] == "mainMenu" then
                selected = tonumber(button[3])
                selected2 = 0
                if isPickerRender then
                    destroyPicker()
                end
            elseif button[2] == "secondMenu" then
                selected2 = tonumber(button[3])

                if tuningButtons[selected]["buttons"] then
                    if tuningButtons[selected]["buttons"][selected2] then
                        if tuningButtons[selected]["buttons"][selected2]["onEnter"] then
                            if isPickerRender then
                                destroyPicker()
                            end
                            destroySelector()
                            tuningButtons[selected]["buttons"][selected2]["onEnter"]()
                        end
                    end
                end
            elseif button[2] == "mainButton" then
                if button[3] == "back" then
                    if selected > 0 then
                        if selected2 > 0 then
                            selected2 = 0
                            destroySelector()

                            if isPickerRender then
                                destroyPicker()
                            end
                        else
                            selected = 0
                        end
                    end
                elseif button[3] == "exit" then
                    exitTuningMarker()
                    if isPickerRender then
                        destroyPicker()
                    end
                elseif button[3] == "buy" then
                    if not isPickerRender then
                        if selectorCache["type"] == 8 then
                            selectorCache["now"] = GetText("plateText")
                        end
                        selectorCache["onEnter"]()
                    else
                        if pickerData["onEnter"] then 
                            pickerData["onEnter"]()
                        end 
                    end            
                end
            end
        elseif activeButton2 then
            local button = split(activeButton2, ":")

            if button[2] == "performanceType" then
                selectorCache["now"] = tonumber(button[3])
            elseif button[2] == "optical" then
                if tonumber(button[3]) == 0 then
                    selectorCache["now"] = tonumber(0)
                    print(selectorCache["now"])
                    if selectorCache["now"] > 0 then
                        removeVehicleUpgrade(getPedOccupiedVehicle(localPlayer), selectorCache["specData"][selectorCache["now"]])
                        selectorCache["now"] = tonumber(0)
                    end
                else
                    selectorCache["now"] = tonumber(button[3])
                    addVehicleUpgrade(getPedOccupiedVehicle(localPlayer), selectorCache["specData"][selectorCache["now"]])
                end
            elseif button[2] == "lsdDoor" then
                selectorCache["now"] = tonumber(button[3])

                if tonumber(button[3]) == 0 then
                    for i=2,5 do
                        setVehicleDoorOpenRatio(getPedOccupiedVehicle(localPlayer), i, 0, 250)
                    end
                    removeFromCache(getPedOccupiedVehicle(localPlayer))
                else
                    for i=2,5 do
                        setVehicleDoorOpenRatio(getPedOccupiedVehicle(localPlayer), i, 1, 250)
                    end
                    addToCache(getPedOccupiedVehicle(localPlayer))
                end
            elseif button[2] == "wheelSize" then
                selectorCache["now"] = tonumber(button[3])
                local val = selectorCache["specData"][selectorCache["now"]][1]

                if selectorCache["tuningID"] == 3 then 
                    setVehicleHandlingFlags(getPedOccupiedVehicle(localPlayer), 3, val)
                elseif selectorCache["tuningID"] == 4 then
                    setVehicleHandlingFlags(getPedOccupiedVehicle(localPlayer), 4, val)
                end 
            elseif button[2] == "paintjob" then
                selectorCache["now"] = tonumber(button[3])
                exports.sarp_paintjobs:setVehiclePaintjob(getPedOccupiedVehicle(localPlayer), selectorCache["now"])
            elseif button[2] == "variante" then
                selectorCache["now"] = tonumber(button[3])
                triggerLatentServerEvent("addVariantTuning", 5000, false, localPlayer, localPlayer.vehicle, selectorCache["now"])   
            elseif button[2] == "horn" then
                selectorCache["now"] = tonumber(button[3])
                if tonumber(button[3]) > 0 then
                    if isElement(hornSound) then 
                        hornSound:destroy()
                    end 
                    hornSound = playSound(horns[selectorCache["now"]])
                end
            elseif button[2] == "nitro" then
                selectorCache["now"] = tonumber(button[3])
            elseif button[2] == "backfire" then
                selectorCache["now"] = tonumber(button[3])
            elseif button[2] == "steeringLock" then
                selectorCache["now"] = tonumber(button[3])
            elseif button[2] == "prop" then
                selectorCache["now"] = tonumber(button[3])
            elseif button[2] == "airride" then
                selectorCache["now"] = tonumber(button[3])        
            end
        end
    end
end

function createSelector(data)
    if selected and selected2 then
        if not data then
            data = {
                ["type"] = 1,
                ["now"] = 1,
                ["max"] = 5,
            }
        end

        data["gSelected"] = selected
        data["gSelected2"] = selected2

        selectorCache = data

        if data["type"] == 8 then
            selectedType = true
            CreateNewBar("plateText", {0,0,0,0}, {8, getVehiclePlateText(getPedOccupiedVehicle(localPlayer)), false, tocolor(255,255,255,0), {"Roboto", 18}, 1, "center", "center", false}, 1)
        end 

        if selectorCache["lsdDoor"] then
            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}

            if tonumber(tuningData["lsdDoor"] or 0) > 0 then
                for i = 2, 5 do
                    setVehicleDoorOpenRatio(getPedOccupiedVehicle(localPlayer), i, 1, 250)
                end
            end
        end

        if not isSelectorRender then
            isSelectorRender = true
            addEventHandler("onClientRender", root, selectorRender)
        end
    end
end

function destroySelector()
    if isSelectorRender then
        isSelectorRender = false
        removeEventHandler("onClientRender", root, selectorRender)

        if selectorCache["type"] == 8 then 
            Clear()
        end 

        if selectorCache["paintjob"] then
            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}

            if tonumber(tuningData["paintjob"] or 0) > 0 then
                exports.sarp_paintjobs:setVehiclePaintjob(getPedOccupiedVehicle(localPlayer), tonumber(tuningData["paintjob"] or 0))
            else
                exports.sarp_paintjobs:setVehiclePaintjob(getPedOccupiedVehicle(localPlayer), 0)
            end
        end

        if selectorCache["lsdDoor"] then
            for i = 2, 5 do
                setVehicleDoorOpenRatio(getPedOccupiedVehicle(localPlayer), i, 0, 250)
            end

            local tuningData = getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {}

            if tonumber(tuningData["lsdDoor"] or 0) > 0 then
                addToCache(getPedOccupiedVehicle(localPlayer))
            else
                removeFromCache(getPedOccupiedVehicle(localPlayer))
            end
        end

        if selectorCache["type"] == 5 then
            local val
            if selectorCache["tuningID"] == 3 then
                val = selectorCache["specData"][tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["frontwheel"] or 3)][1]
                setVehicleHandlingFlags(getPedOccupiedVehicle(localPlayer), 3, val)
            elseif selectorCache["tuningID"] == 4 then
                val = selectorCache["specData"][tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["rearwheel"] or 3)][1]
                setVehicleHandlingFlags(getPedOccupiedVehicle(localPlayer), 4, val)
            end
        end

        if selectorCache["type"] == 2 then
            local val = tonumber((getElementData(getPedOccupiedVehicle(localPlayer), "vehicle.tuningData") or {})["optical." .. selectorCache["tuningID"]] or 0)
            if val ~= selectorCache["now"] then
                if selectorCache["now"] > 0 then
                    removeVehicleUpgrade(getPedOccupiedVehicle(localPlayer), selectorCache["specData"][selectorCache["now"]])
                end

                if val > 0 then
                    if selectorCache["specData"][val] then 
                        addVehicleUpgrade(getPedOccupiedVehicle(localPlayer), selectorCache["specData"][val])
                    end                    
                end
            end
        end

        if selectorCache["type"] == 9 then
            triggerLatentServerEvent("addVariantTuning", 5000, false, localPlayer, getPedOccupiedVehicle(localPlayer), selectorCache["old"])
        end
    end
end

local roundTexture = dxCreateTexture(":sarp_assets/images/alert/round.png", "argb", true, "clamp")
function dxDrawRoundedRectangle(x, y, w, h, radius, color, border, borderColor, postGUI, subPixelPositioning)
	radius = radius or 5
	
	if border == "outer" then
		dxDrawImage(x - radius, y - radius, radius, radius, roundTexture, 0, 0, 0, borderColor, postGUI)
		dxDrawImage(x + w, y - radius, radius, radius, roundTexture, 90, 0, 0, borderColor, postGUI)
		dxDrawImage(x - radius, y + h, radius, radius, roundTexture, 270, 0, 0, borderColor, postGUI)
		dxDrawImage(x + w, y + h, radius, radius, roundTexture, 180, 0, 0, borderColor, postGUI)
		
		dxDrawRectangle(x, y, w, h, color, postGUI, subPixelPositioning)
		dxDrawRectangle(x, y - radius, w, radius, borderColor, postGUI, subPixelPositioning)
		dxDrawRectangle(x, y + h, w, radius, borderColor, postGUI, subPixelPositioning)
		dxDrawRectangle(x - radius, y, radius, h, borderColor, postGUI, subPixelPositioning)
		dxDrawRectangle(x + w, y, radius, h, borderColor, postGUI, subPixelPositioning)
	elseif border == "inner" then
		dxDrawImage(x, y, radius, radius, roundTexture, 0, 0, 0, borderColor, postGUI)
		dxDrawImage(x, y + h - radius, radius, radius, roundTexture, 270, 0, 0, borderColor, postGUI)
		dxDrawImage(x + w - radius, y, radius, radius, roundTexture, 90, 0, 0, borderColor, postGUI)
		dxDrawImage(x + w - radius, y + h - radius, radius, radius, roundTexture, 180, 0, 0, borderColor, postGUI)
		
		dxDrawRectangle(x, y + radius, radius, h - radius * 2, color, postGUI, subPixelPositioning)
		dxDrawRectangle(x + radius, y, w - radius * 2, h, color, postGUI, subPixelPositioning)
		dxDrawRectangle(x + w - radius, y + radius, radius, h - radius * 2, color, postGUI, subPixelPositioning)
		dxDrawRectangle(x + w - radius, y + radius, radius, h - radius * 2, borderColor, postGUI, subPixelPositioning)
		dxDrawRectangle(x, y + radius, radius, h - radius * 2, borderColor, postGUI, subPixelPositioning)
		dxDrawRectangle(x + radius, y, w - radius * 2, radius, borderColor, postGUI, subPixelPositioning)
		dxDrawRectangle(x + radius, y + h - radius, w - radius * 2, radius, borderColor, postGUI, subPixelPositioning)
	else
		dxDrawImage(x, y, radius, radius, roundTexture, 0, 0, 0, color, postGUI)
		dxDrawImage(x, y + h - radius, radius, radius, roundTexture, 270, 0, 0, color, postGUI)
		dxDrawImage(x + w - radius, y, radius, radius, roundTexture, 90, 0, 0, color, postGUI)
		dxDrawImage(x + w - radius, y + h - radius, radius, radius, roundTexture, 180, 0, 0, color, postGUI)
		
		dxDrawRectangle(x, y + radius, radius, h - radius * 2, color, postGUI, subPixelPositioning)
		dxDrawRectangle(x + radius, y, w - radius * 2, h, color, postGUI, subPixelPositioning)
		dxDrawRectangle(x + w - radius, y + radius, radius, h - radius * 2, color, postGUI, subPixelPositioning)
	end
end

function setVehicleHandlingFlags(vehicle, byte, value)
    triggerLatentServerEvent("setVehicleHandlingFlags", 50000, false, localPlayer, vehicle, byte, value)
end

function getVehicleStatistic(vehicle)
    statistic = {
        ["maxVelocity"] = {exports.sarp_newhandling:getVehicleMinimumHandlingData(vehicle, "maxVelocity"), exports.sarp_newhandling:getVehicleMaximumHandlingData(vehicle, "maxVelocity")},
        ["engineAcceleration"] = {exports.sarp_newhandling:getVehicleMinimumHandlingData(vehicle, "engineAcceleration"), exports.sarp_newhandling:getVehicleMaximumHandlingData(vehicle, "engineAcceleration")},
        ["brakeDeceleration"] = {exports.sarp_newhandling:getVehicleMinimumHandlingData(vehicle, "brakeDeceleration"), exports.sarp_newhandling:getVehicleMaximumHandlingData(vehicle, "brakeDeceleration")},
        ["tractionLoss"] = {exports.sarp_newhandling:getVehicleMinimumHandlingData(vehicle, "tractionLoss"), exports.sarp_newhandling:getVehicleMaximumHandlingData(vehicle, "tractionLoss")},
    }

    statisticDetails = {}
    for k,v in pairs(statistic) do 
        statisticDetails[k] = 0
        statisticDetails["real"..k] = 0
    end 

    if isTimer(statisticTimer) then 
        killTimer(statisticTimer) 
    end 

    statisticTimer = setTimer(updateStatisticDetails, 250, 0)
end

function destroyVehicleStatisticData()
    statistic = {}
    statisticDetails = {}

    if isTimer(statisticTimer) then 
        killTimer(statisticTimer) 
    end 
end 

function updateStatisticDetails()
    for k,v in pairs(statistic) do 
        local val = math.max(0 , math.min(1, (getVehicleHandling(getPedOccupiedVehicle(localPlayer))[k] - v[1]) / (v[2] - v[1])))
        if statisticDetails[k] ~= val then 
            statisticDetails[k] = val
            statisticDetails[k.."Animation"] = true
            statisticDetails[k.."AnimationTick"] = getTickCount()
        end 
    end 
end