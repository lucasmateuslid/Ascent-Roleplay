local sx, sy = guiGetScreenSize()

isPickerRender, pickerData = false, {}

local selected

local responsiveMultipler = exports.sarp_hud:getResponsiveMultipler()

local function respc(x)
	return math.ceil(x * responsiveMultipler)
end

local roboto = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(11), false, "antialiased")

function createPicker(data)
    if data then
        pickerData = data

        roboto = exports.sarp_assets:loadFont("Roboto-Regular.ttf", respc(11), false, "antialiased")

		isMoving, pickingColor, pickingLuminance = false, false, false
        updatePaletteColor(data["vehicle"], data["colortype"])

        if not isPickerRender then 
            isPickerRender = true 
            addEventHandler("onClientRender", root, drawnPicker)
            addEventHandler("onClientClick", root, pickerClickEvent)
		end 
    end
end

function destroyPicker()
    if isPickerRender then 
        removeEventHandler("onClientRender", root, drawnPicker)
        removeEventHandler("onClientClick", root, pickerClickEvent)
		isPickerRender = false
        isMoving, pickingColor, pickingLuminance = false, false, false
        resetVehicleColors(getPedOccupiedVehicle(localPlayer))
        Clear()
    end
end

function resetVehicleColors(veh)
	local data = pickerData["old"]
	if data then 
        setVehicleColor(getPedOccupiedVehicle(localPlayer), unpack(data["color"]))
        setVehicleHeadLightColor(getPedOccupiedVehicle(localPlayer), unpack(data["headlight"]))
	end 
end 

function drawnPicker()
    if not isPickerRender then 
        destroyPicker()
	end 

	local font = roboto
	
	if isPickerRender then 
		local selectedR, selectedG, selectedB = pickerData["color"][1], pickerData["color"][2], pickerData["color"][3]
		if pickerData["vehicle"] and isElement(pickerData["vehicle"]) then
			local r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4 = getVehicleColor(pickerData["vehicle"], true)
			local r5, g5, b5 = getVehicleHeadLightColor(pickerData["vehicle"])
			
			if pickerData["colortype"] == "color1" then
				r1, g1, b1 = selectedR, selectedG, selectedB
			elseif pickerData["colortype"] == "color2" then
				r2, g2, b2 = selectedR, selectedG, selectedB
			elseif pickerData["colortype"] == "color3" then
				r3, g3, b3 = selectedR, selectedG, selectedB
			elseif pickerData["colortype"] == "color4" then
				r4, g4, b4 = selectedR, selectedG, selectedB
			elseif pickerData["colortype"] == "headlight" then
				r5, g5, b5 = selectedR, selectedG, selectedB
			elseif pickerData["colortype"] == "km" then 
				r6, g6, b6 = selectedR, selectedG, selectedB
			end
			
			setVehicleColor(pickerData["vehicle"], r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4)
			setVehicleHeadLightColor(pickerData["vehicle"], r5, g5, b5)
		end
	end

	selected = nil 

    local w, h = 252, 174
    local x, y = sx - w - 10, sy/2 - h/2
	dxDrawRectangle(x, y, w, h, tocolor(44, 44, 44, 255))
	if isInSlot(x, y, w, h) then
        isCursorInPanel = true
	end 
	
	dxDrawRectangle(x, y, w, 23, tocolor(0, 0, 0, 255 * 0.3))
	dxDrawText("Színválasztó", x, y, x + w, y + 23, tocolor(130, 130, 130, 255), 1, font, "center", "center")

    local y = y + 23 + 2
    local w2, h2 = w - 4, h - (23 + 4)
    dxDrawRectangle(x + 2, y, w2, h2, tocolor(0,0,0,255 * 0.3))

    local w3, h3 = 72, 22
	dxDrawRectangle(x + 2 + 4, y + h2 - 4 - h3, w3, h3, tocolor(0, 0, 0, 255 * 0.15)) -- hex
	UpdatePos("hex", {x + 2 + 4, y + h2 - 4 - h3, w3, h3})
	UpdateAlpha("hex", tocolor(130, 130, 130, 255))

    local w4, h4 = 53, 22
    local _y = y
	dxDrawRectangle(x + 2 + 4 + w3 - w4, y + 4, w4, h4, tocolor(0, 0, 0, 255 * 0.15)) -- r
	UpdatePos("R", {x + 2 + 4 + w3 - w4, y + 4, w4, h4})
	UpdateAlpha("R", tocolor(130, 130, 130, 255))
    y = y + 4 + h4
	dxDrawRectangle(x + 2 + 4 + w3 - w4, y + 4, w4, h4, tocolor(0, 0, 0, 255 * 0.15)) -- g
	UpdatePos("G", {x + 2 + 4 + w3 - w4, y + 4, w4, h4})
	UpdateAlpha("G", tocolor(130, 130, 130, 255))
    y = y + 4 + h4
	dxDrawRectangle(x + 2 + 4 + w3 - w4, y + 4, w4, h4, tocolor(0, 0, 0, 255 * 0.15)) -- b
	UpdatePos("B", {x + 2 + 4 + w3 - w4, y + 4, w4, h4})
	UpdateAlpha("B", tocolor(130, 130, 130, 255))

    local w4, h4 = 136, 136
    local y = _y + h2/2 - h4/2
    x = x + 2 + 4 + w3 + 4
    dxDrawRectangle(x, y, w4, h4, tocolor(0,0,0,255 * 0.15))

	local px, py, pw, ph = x + 2, y + 2, w4 - 4, h4 - 4
	if isInSlot(px, py, pw, ph) then 
		selected = 1
	end 
    dxDrawImage(x + 2, y + 2, w4 - 4, h4 - 4, "files/colorpicker/paletteHandle.png", 0, 0, 0, tocolor(255, 255, 255, 255))
    drawBorderedRectangle(((x + 2) + (pickerData["hue"] * (w4 - 4) - 1)) - (8 / 2), ((y + 2) + ((1 - pickerData["saturation"]) * (h4 - 4) - 1)) - (8 / 2), 8, 8, 1, tocolor(0, 0, 0, 255), tocolor(pickerData["selectedColor"][1], pickerData["selectedColor"][2], pickerData["selectedColor"][3], 255))

    x = x + w4 + 4 

	local px2, py2, pw2, ph2 = x, y, 21, h4
	if isInSlot(px2, py2, pw2, ph2) then 
		selected = 2
	end 
    dxDrawRectangle(x, y, 21, h4, tocolor(0,0,0,255 * 0.15))

    for i = 0, (h4 - 4) do
        local luminanceR, luminanceG, luminanceB = HSLToRGB(pickerData["hue"], pickerData["saturation"], ((h4 - 4) - i) / (h4 - 4))
        
        dxDrawRectangle(x + 2, y + 2 + i, 21 - 4, 1, tocolor(luminanceR * 255, luminanceG * 255, luminanceB * 255, 255))
    end
    
    local arrowY = y + 2 + ((1 - pickerData["lightness"]) * (h4 - 4))
    arrowY = math.max(y + 2, math.min(y + (h4 - 4), arrowY))
    dxDrawRectangle(x + 2, arrowY - 1, 21 - 4, 2, tocolor(44, 44, 44, 255))

	if isCursorShowing() then
			if isMoving then 
			local cursorX, cursorY = getCursorPosition()
            cursorX = cursorX * sx
            cursorY = cursorY * sy
			
			if getKeyState("mouse1") and pickingColor then
				cursorX = math.max(px, math.min(px + pw, cursorX))
				cursorY = math.max(py, math.min(py + ph, cursorY))
				setCursorPosition(cursorX, cursorY)
				
				pickerData["hue"], pickerData["saturation"] = (cursorX - px) / (pw - 1), ((ph - 1) - cursorY + py) / (ph - 1)
				
				local convertedR, convertedG, convertedB = HSLToRGB(pickerData["hue"], pickerData["saturation"], pickerData["lightness"])
				local oldR, oldG, oldB = HSLToRGB(pickerData["hue"], pickerData["saturation"], 0.5)
				
				pickerData["selectedColor"] = convertColor({oldR * 255, oldG * 255, oldB * 255})
				pickerData["color"] = convertColor({convertedR * 255, convertedG * 255, convertedB * 255})

				SetText("R", pickerData["color"][1])
				SetText("G", pickerData["color"][2])
				SetText("B", pickerData["color"][3])
				SetText("hex", RGBToHex(unpack(pickerData["color"])))

			elseif getKeyState("mouse1") and pickingLuminance then
				cursorX = math.max(px2, math.min(px2 + pw2, cursorX))
				cursorY = math.max(py2, math.min(py2 + ph2, cursorY))
				setCursorPosition(cursorX, cursorY)
				
				pickerData["lightness"] = ((ph2) - cursorY + py2) / (ph2)
				
				local convertedR, convertedG, convertedB = HSLToRGB(pickerData["hue"], pickerData["saturation"], pickerData["lightness"])
				
				pickerData["color"] = convertColor({convertedR * 255, convertedG * 255, convertedB * 255})

				SetText("R", pickerData["color"][1])
				SetText("G", pickerData["color"][2])
				SetText("B", pickerData["color"][3])
				SetText("hex", RGBToHex(unpack(pickerData["color"])))
			end
		end 
	else 
		if isMoving or pickingColor or pickingLuminance then 
			isMoving, pickingColor, pickingLuminance = false, false, false
		end 
    end
end 

function pickerClickEvent(b, s)
    if isPickerRender then 
        if b == "left" and s == "down" then 
            if selected == 1 then 
				isMoving, pickingColor, pickingLuminance = true, true, false
				
                selected = nil 
                return 
            elseif selected == 2 then 
				isMoving, pickingColor, pickingLuminance = true, false, true
				
                selected = nil 
                return 
			end 
		else 
			isMoving, pickingColor, pickingLuminance = false, false, false
        end 
    end 
end 


function updatePaletteColor(vehicle, colortype)
	if vehicle and colortype then
		local vehicleColor = {255, 255, 255}
		local r1, g1, b1, r2, g2, b2, r3, g3, b3, r4, g4, b4 = getVehicleColor(vehicle, true)
		local r5, g5, b5 = getVehicleHeadLightColor(vehicle)
		
		if pickerData["colortype"] == "color1" then
			vehicleColor = {r1, g1, b1}
		elseif pickerData["colortype"] == "color2" then
			vehicleColor = {r2, g2, b2}
		elseif pickerData["colortype"] == "color3" then
			vehicleColor = {r3, g3, b3}
		elseif pickerData["colortype"] == "color4" then
			vehicleColor = {r4, g4, b4}
		elseif pickerData["colortype"] == "headlight" then
			vehicleColor = {r5, g5, b5}
		end

		CreateNewBar("R", {0,0,0,0}, {3, vehicleColor[1], true, tocolor(255,255,255,0), {"Roboto", 10}, 1, "center", "center", false}, 1)
		CreateNewBar("G", {0,0,0,0}, {3, vehicleColor[2], true, tocolor(255,255,255,0), {"Roboto", 10}, 1, "center", "center", false}, 2)
		CreateNewBar("B", {0,0,0,0}, {3, vehicleColor[3], true, tocolor(255,255,255,0), {"Roboto", 10}, 1, "center", "center", false}, 3)
		CreateNewBar("hex", {0,0,0,0}, {6, RGBToHex(unpack(vehicleColor)), false, tocolor(255,255,255,0), {"Roboto", 10}, 1, "center", "center", false}, 4)

		pickerData["color"] = convertColor({vehicleColor[1], vehicleColor[2], vehicleColor[3]})
		pickerData["hue"], pickerData["saturation"], pickerData["lightness"] = RGBToHSL(pickerData["color"][1] / 255, pickerData["color"][2] / 255, pickerData["color"][3] / 255)
		
		local currentR, currentG, currentB = HSLToRGB(pickerData["hue"], pickerData["saturation"], 0.5)
		pickerData["selectedColor"] = convertColor({currentR * 255, currentG * 255, currentB * 255})
	end
end

function RGBToHex(red, green, blue)
	if( ( red < 0 or red > 255 or green < 0 or green > 255 or blue < 0 or blue > 255 ) or ( alpha and ( alpha < 0 or alpha > 255 ) ) ) then
		return nil
	end
	return string.format("%.2X%.2X%.2X", red, green, blue)
end

function convertColor(color)
	color[1] = fixColorValue(color[1])
	color[2] = fixColorValue(color[2])
	color[3] = fixColorValue(color[3])
	color[4] = fixColorValue(color[4])

	return color
end

function fixColorValue(value)
	if not value then
		return 255
	end
	
	value = math.floor(tonumber(value))
	
	if value < 0 then
		return 0
	elseif value > 255 then
		return 255
	else
		return value
	end
end

function HSLToRGB(hue, saturation, lightness)
	local lightnessValue2
	
	if lightness < 0.5 then
		lightnessValue2 = lightness * (saturation + 1)
	else
		lightnessValue2 = (lightness + saturation) - (lightness * saturation)
	end
	
	local lightnessValue1 = lightness * 2 - lightnessValue2
	local r = HUEToRGB(lightnessValue1, lightnessValue2, hue + 1 / 3)
	local g = HUEToRGB(lightnessValue1, lightnessValue2, hue)
	local b = HUEToRGB(lightnessValue1, lightnessValue2, hue - 1 / 3)
	
	return r, g, b
end

function HUEToRGB(lightness1, lightness2, hue)
	if hue < 0 then
		hue = hue + 1
	elseif hue > 1 then
		hue = hue - 1
	end

	if hue * 6 < 1 then
		return lightness1 + (lightness2 - lightness1) * hue * 6
	elseif hue * 2 < 1 then
		return lightness2
	elseif hue * 3 < 2 then
		return lightness1 + (lightness2 - lightness1) * (2 / 3 - hue) * 6
	else
		return lightness1
	end
end

function RGBToHSL(red, green, blue)
	local max = math.max(red, green, blue)
	local min = math.min(red, green, blue)
	local hue, saturation, lightness = 0, 0, (min + max) / 2

	if max == min then
		hue, saturation = 0, 0
	else
		local different = max - min

		if lightness < 0.5 then
			saturation = different / (max + min)
		else
			saturation = different / (2 - max - min)
		end

		if max == red then
			hue = (green - blue) / different
			
			if green < blue then
				hue = hue + 6
			end
		elseif max == green then
			hue = (blue - red) / different + 2
		else
			hue = (red - green) / different + 4
		end

		hue = hue / 6
	end

	return hue, saturation, lightness
end

function drawBorder(x, y, w, h, size, color, postGUI)
	size = size or 2
	
	dxDrawRectangle(x - size, y, size, h, color or tocolor(0, 0, 0, 200), postGUI)
	dxDrawRectangle(x + w, y, size, h, color or tocolor(0, 0, 0, 200), postGUI)
	dxDrawRectangle(x - size, y - size, w + (size * 2), size, color or tocolor(0, 0, 0, 200), postGUI)
	dxDrawRectangle(x - size, y + h, w + (size * 2), size, color or tocolor(0, 0, 0, 200), postGUI)
end

function drawBorderedRectangle(x, y, w, h, borderSize, borderColor, bgColor, postGUI)
	borderSize = borderSize or 2
	borderColor = borderColor or tocolor(0, 0, 0, 200)
	bgColor = bgColor or borderColor
	
	dxDrawRectangle(x, y, w, h, bgColor, postGUI)
	drawBorder(x, y, w, h, borderSize, borderColor, postGUI)
end


function isInBox(dX, dY, dSZ, dM, eX, eY)
    if eX >= dX and eX <= dX+dSZ and eY >= dY and eY <= dY+dM then
        return true
    else
        return false
    end
end

function isInSlot(xS,yS,wS,hS)
    if isCursorShowing() then
        local cursorX, cursorY = getCursorPosition()
        cursorX = cursorX * sx
        cursorY = cursorY * sy
        if isInBox(xS,yS,wS,hS, cursorX, cursorY) then
            return true
        else
            return false
        end
    end 
end

textbars = {}
local state = false
local oText = "*****************************************************************************************************************************************"
local disabledKey = {
    ["capslock"] = true,
    ["lctrl"] = true,
    ["rctrl"] = true,
    ["lalt"] = true,
    ["ralt"] = true,
    ["home"] = true,
    [";"] = true,
    ["'"] = true,
    ["]"] = true,
    ["["] = true,
    ["="] = true,
    ["_"] = true,
    ["á"] = true,
    ["é"] = true,
    ["ű"] = true,
    ["#"] = true,
    ["\\"] = true,
    ["/"] = true,
    [","] = true,
    ['"'] = true,
    ["_"] = true,
    ["-"] = true,
    ["*"] = true,
    ["-"] = true,
    ["+"] = true,
    ["//"] = true,
    [""] = true,
}

local subWord = {
    [";"] = "é",
    ["#"] = "á",
    ["["] = "ő",
    ["]"] = "ú",
    ["="] = "ó",
    ["/"] = "ü",
}

local changeKey = {
    ["num_0"] = "0",
    ["num_1"] = "1",
    ["num_2"] = "2",
    ["num_3"] = "3",
    ["num_4"] = "4",
    ["num_5"] = "5",
    ["num_6"] = "6",
    ["num_7"] = "7",
    ["num_8"] = "8",
    ["num_9"] = "9",
}
local guiState = false
local now = 0
local tick = 0
 
local instantBars = {
}
--[[
Bar felépítése tábla alapján:
textbars["Bar név"] = {{details(x,y,w,h)}, {options(hosszúság, defaultText, onlyNumber, color, font, fontsize, alignX, alingY, secured)}, id}
A defaultText állandóan változik azaz nem kell külön text változó táblába
]]

local gui 

function onGuiBlur2()
    setTimer(onGuiBlur, 100, 1)
end

function CreateNewBar(name, details, options, id, needRefresh)
    textbars[name] = {details, options, id}
    if instantBars[name] then
        now = name
        SetText(now, "")
        tick = 250

        if isElement(gui) then
            removeEventHandler("onClientGUIBlur", gui, onGuiBlur)
            if isTimer(checkTimers) then killTimer(checkTimers) end
            removeEventHandler("onClientGUIChanged", gui, onGuiChange)
            destroyElement(gui)
        end
        gui = GuiEdit(-1, -1, 1, 1, "", true)
        gui.maxLength = textbars[now][2][1]
        if isTimer(guiBringToFrontTimer) then killTimer(guiBringToFrontTimer) end
        guiBringToFrontTimer = setTimer(guiBringToFront, 50, 1, gui)

        addEventHandler("onClientGUIBlur", gui, onGuiBlur, true)
        
        checkTimers = setTimer(onGuiBlur, 150, 0)
        addEventHandler("onClientGUIChanged", gui, onGuiChange, true)
        
        allSelected = false
    end
    
    if not state then
        addEventHandler("onClientRender", root, DrawnBars, true, "low-5")
        state = true
    end
end

function RemoveBar(name)
    if textbars[name] then
        textbars[name] = nil
        
        for k,v in pairs(textbars) do
            return
        end
        
        if state then
            removeEventHandler("onClientRender", root, DrawnBars)
            state = false
        end
    end
end

function Clear()
    textbars = {}
    if isElement(gui) then
        removeEventHandler("onClientGUIBlur", gui, onGuiBlur)
        if isTimer(checkTimers) then killTimer(checkTimers) end
        removeEventHandler("onClientGUIChanged", gui, onGuiChange)
        destroyElement(gui)
    end

    now = nil

    if instantBars[now] then
        guiState = false
        tick = 0
        now = 0
    end

    if state then
        removeEventHandler("onClientRender", root, DrawnBars)
        state = false
    end
end

function UpdatePos(name, details)
    if textbars[name] then
        textbars[name][1] = details
        if not state then
            addEventHandler("onClientRender", root, DrawnBars, true, "low-5")
            state = true
        end
    end
end

function UpdateAlpha(name, newColor)
    if textbars[name] then
        textbars[name][2][4] = newColor
        if not state then
            addEventHandler("onClientRender", root, DrawnBars, true, "low-5")
            state = true
        end
    end
end

function GetText(name)
    return textbars[name][2][2]
end

function SetText(name, val)
    if textbars[name] then
        textbars[name][2][2] = val
        return true
    end
    
    return false
end

function DrawnBars()
    for k,v in pairs(textbars) do
        local details = v[1]
        local x,y,w,h = unpack(details)
        local w,h = x + w, y + h
        local options = v[2]
        local text = options[2]
        local color = options[4]
        local fontName = options[5]
        local font = roboto
        local fontsize = options[6]
        local alignX = options[7]
        local alignY = options[8]
        local secured = options[9]
        
        if secured then
            text = utfSub(oText, 1, #options[2])
        end
        
        if not instantBars[now] then -- then
            if now == k then
                tick = tick + 5
                if tick >= 425 then
                    tick = 0
                elseif tick >= 250 then
                    text = text .. "|"
                end 
            end

            if k == "R" then
                text = "R: " .. text
            end
            
            if k == "G" then
                text = "G: " .. text
            end
            
            if k == "B" then
                text = "B: " .. text 
            end

            if k == "hex" then
                text = "#" .. text 
            end
            
            dxDrawText(text, x,y, w,h, color, fontsize, font, alignX, alignY)
        end
    end
end

local allSelected = false

addEventHandler("onClientClick", root,
    function(b, s)

        if s == "down" then
            if instantBars[now] then
                return
            end

            for k,v in pairs(textbars) do
                local x,y,w,h = unpack(v[1])
                if isInSlot(x,y,w,h) then
                    if bitExtract(v[2][4], 24, 8) >= 255 then
                        now = k
                        SetText(now, "")
                        tick = 250

                        if isElement(gui) then
                            removeEventHandler("onClientGUIBlur", gui, onGuiBlur)
                            if isTimer(checkTimers) then killTimer(checkTimers) end
                            removeEventHandler("onClientGUIChanged", gui, onGuiChange)
                            destroyElement(gui)
                        end
                        gui = GuiEdit(-1, -1, 1, 1, GetText(now), true)
                        gui.maxLength = textbars[now][2][1]
                        if isTimer(guiBringToFrontTimer) then killTimer(guiBringToFrontTimer) end
                        guiBringToFrontTimer = setTimer(guiBringToFront, 50, 1, gui)

                        addEventHandler("onClientGUIBlur", gui, onGuiBlur, true)
                        checkTimers = setTimer(onGuiBlur, 150, 0)
                        addEventHandler("onClientGUIChanged", gui, onGuiChange, true)
                        return
                    end
                end
            end

            guiState = false
            tick = 0
            now = 0
            
            if isElement(gui) then
                removeEventHandler("onClientGUIBlur", gui, onGuiBlur)
                if isTimer(checkTimers) then killTimer(checkTimers) end
                removeEventHandler("onClientGUIChanged", gui, onGuiChange)
                destroyElement(gui)
            end
        end
    end
)

function onGuiBlur()
    if isElement(gui) then
        guiBringToFront(gui)
    end
end

local specIgnore = {
    --["plateText"] = true,
}

function onGuiChange()
    playSound(":cr_account/files/key.mp3")
    
    if textbars[now][2][3] then
        if tonumber(guiGetText(gui)) then
            if now == "R" then 
                pickerData["selectedColor"][1] = tonumber(guiGetText(gui))
				pickerData["color"][1] = tonumber(guiGetText(gui))
            elseif now == "G" then 
                pickerData["selectedColor"][2] = tonumber(guiGetText(gui))
				pickerData["color"][2] = tonumber(guiGetText(gui))
            elseif now == "B" then 
                pickerData["selectedColor"][3] = tonumber(guiGetText(gui))
				pickerData["color"][3] = tonumber(guiGetText(gui))
            end 
            SetText(now, guiGetText(gui))
        else
            guiSetText(gui, "")
            SetText(now, guiGetText(gui))
            guiEditSetCaretIndex(gui, #GetText(now))
        end
        
        return
    end
    
    if now == "hex" then 
        if #guiGetText(gui) == 6 then 
            local color = {getColorFromString("#" .. guiGetText(gui))}

            pickerData["selectedColor"] = {color[1], color[2], color[3]}
            pickerData["color"] = {color[1], color[2], color[3]}
            
            SetText("R", pickerData["color"][1])
            SetText("G", pickerData["color"][2])
            SetText("B", pickerData["color"][3])
        end
    end
    
    if not specIgnore[now] then
        local st = ""
        for k in string.gmatch(guiGetText(gui), "%w+") do
            st = st .. k
        end
        guiSetText(gui, st)
        guiEditSetCaretIndex(gui, #guiGetText(gui))
        SetText(now, guiGetText(gui))
    end    
    
    if now == "Char-Reg.Name" then
        local st = ""
        for k in string.gmatch(guiGetText(gui), "[%a+%s]") do
            st = st .. k
        end
        guiSetText(gui, st)
        guiEditSetCaretIndex(gui, #guiGetText(gui))
        SetText(now, guiGetText(gui))
        
        if utfSub(guiGetText(gui), #guiGetText(gui), #guiGetText(gui)) == "_" then
            guiSetText(gui, utfSub(guiGetText(gui), 1, #guiGetText(gui) - 1))
            guiEditSetCaretIndex(gui, #guiGetText(gui))
            exports['cr_infobox']:addBox("warning", "Használj space-t a(z) '_' - helyett")
        end
        
        if utfSub(guiGetText(gui), #guiGetText(gui), #guiGetText(gui)) == " " and utfSub(guiGetText(gui), #guiGetText(gui) - 1, #guiGetText(gui) - 1) == " " then
            guiSetText(gui, utfSub(guiGetText(gui), 1, #guiGetText(gui) - 1))
            guiEditSetCaretIndex(gui, #guiGetText(gui))
        end
        
        SetText(now, guiGetText(gui))
    else
        SetText(now, guiGetText(gui):gsub(" ", ""))
    end
    
    guiSetText(gui, GetText(now))
    guiEditSetCaretIndex(gui, #GetText(now))
    
    local b = utfSub(GetText(now), #GetText(now), #GetText(now))
    local a2 = utfSub(GetText(now), 1, #GetText(now) - 1)
    if changeKey[b] then 
        b = changeKey[b] 
    end

    if disabledKey[b] then
        local b2 = " " .. b .. " "
        if subWord[b] or b2 == " \ " then
            SetText(now, a2)
            return
        elseif tonumber(b) then
            SetText(now, a2)
            return
        end
    end

    if now == "plateText" then 
        SetText(now, guiGetText(gui):upper())
    end 
end

addEventHandler("onClientKey", root,
    function(b, s)
        if isElement(gui) and s and now and tostring(now) ~= "" and tostring(now) ~= " " then
            if b == "backspace" then 
                if isBuyRender then 
                    destroyBuy()
                end 
            elseif b == "enter" then
                if not isBuyRender then 
                    if now == "plateText" then 
                        selectorCache["now"] = GetText("plateText")
                        if selectorCache["onEnter"] then 
                            selectorCache["onEnter"]()
                        end 
                    elseif now == "R" or now == "G" or now == "B" or now == "hex" then 
                        if pickerData["onEnter"] then 
                            pickerData["onEnter"]()
                        end 
                    end 
                else 
                    buyEnter()
                end
            elseif b == "tab" then
                if now == "ForgetPass" then
                    return
                end
                
                local idTable = {}
                for k,v in pairs(textbars) do
                    local i = textbars[k][3]
                    idTable[k] = i
                    idTable[i] = k
                end
                local newNum = idTable[now] + 1
                if idTable[newNum] then
                    now = idTable[newNum]
                    
                    if isElement(gui) then
                        removeEventHandler("onClientGUIBlur", gui, onGuiBlur)
                        if isTimer(checkTimers) then killTimer(checkTimers) end
                        removeEventHandler("onClientGUIChanged", gui, onGuiChange)
                        destroyElement(gui)
                    end
                    gui = GuiEdit(-1, -1, 1, 1, GetText(now), true)
                    gui.maxLength = textbars[now][2][1]
                    guiEditSetCaretIndex(gui, #GetText(now))
                    if isTimer(guiBringToFrontTimer) then killTimer(guiBringToFrontTimer) end
                    guiBringToFrontTimer = setTimer(guiBringToFront, 50, 1, gui)
                    
                    addEventHandler("onClientGUIBlur", gui, onGuiBlur, true)
                    checkTimers = setTimer(onGuiBlur, 150, 0)
                    addEventHandler("onClientGUIChanged", gui, onGuiChange, true)
                else    
                    now = idTable[1]
                    
                    if isElement(gui) then
                        removeEventHandler("onClientGUIBlur", gui, onGuiBlur)
                        if isTimer(checkTimers) then killTimer(checkTimers) end
                        removeEventHandler("onClientGUIChanged", gui, onGuiChange)
                        destroyElement(gui)
                    end
                    gui = GuiEdit(-1, -1, 1, 1, GetText(now), true)
                    gui.maxLength = textbars[now][2][1]
                    guiEditSetCaretIndex(gui, #GetText(now))
                    if isTimer(guiBringToFrontTimer) then killTimer(guiBringToFrontTimer) end
                    guiBringToFrontTimer = setTimer(guiBringToFront, 50, 1, gui)
                    
                    addEventHandler("onClientGUIBlur", gui, onGuiBlur, true)
                    checkTimers = setTimer(onGuiBlur, 150, 0)
                    addEventHandler("onClientGUIChanged", gui, onGuiChange, true)
                end
                return
            end
        end
    end
)