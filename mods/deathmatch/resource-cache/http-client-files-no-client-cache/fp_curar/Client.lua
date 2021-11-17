local screenW,screenH = guiGetScreenSize()
local resW,resH = 1366,768
local x,y =  (screenW/resW), (screenH/resH)

local dxfont0_FONTE = dxCreateFont("font/FONTE.ttf", 13)
Tempo_Pro = {}


	                               --=============================--
                                   -------- INTERFACE PAINEL -------
                                   --=============================--
function Alerta_Cura_1 ()

      

        dxDrawRectangle(screenW * 0.0000, screenH * 0.0000, screenW * 1.0000, screenH * 1.0000, tocolor(25, 25, 25, 230), false)
        dxDrawLine(screenW * 0.3867, screenH * 0.8701, screenW * 0.6141, screenH * 0.8701, tocolor(255, 255, 255, 255), 1, false)
        dxDrawText("Você está desmaido chame por /193", screenW * 0.3875, screenH * 0.8076, screenW * 0.6141, screenH * 0.8506, tocolor(255, 255, 255, 255), 1.00, "default-bold", "center", "center", false, false, false, false, false)
        dxDrawText(""..getTimeLeft(Timer_DX[localPlayer]).."", screenW * 0.4445, screenH * 0.9082, screenW * 0.5563, screenH * 0.9619, tocolor(255, 255, 255, 255), 1.30, "default-bold", "center", "center", false, false, false, false, false)
    
    end
								   
	                               --=============================--
                                   ---------- ABRIR/FECHAR ---------
                                   --=============================--
Timer_DX = {}

function HP_30 ()
	if isEventHandlerAdded("onClientRender", getRootElement(), Alerta_Cura_1) then return end
		addEventHandler("onClientRender", root, Alerta_Cura_1)
	Timer_DX[localPlayer] = setTimer(function()
		Fechar_HP_30 ()
	end, 260000, 1)
end
addEvent("DNL:HP_30", true)
addEventHandler("DNL:HP_30", root, HP_30)

function Fechar_HP_30 ()
	if isEventHandlerAdded("onClientRender", getRootElement(), Alerta_Cura_1) then 
		if isTimer(Timer_DX[localPlayer]) then killTimer(Timer_DX[localPlayer]) end
		removeEventHandler("onClientRender", root, Alerta_Cura_1)
	end
end
addEvent("DNL:Fechar_HP_30", true)
addEventHandler("DNL:Fechar_HP_30", root, Fechar_HP_30)

	                               --=============================--
                                   ---------- ALERTA CURA ----------
                                   --=============================--
function Alerta_Cura ()
    for _, player in ipairs(getElementsByType('player')) do
        if isElementOnScreen(player) and getElementData(player, "DNL:Derrubado") == true then
            local x, y, z = getElementPosition(player)
            local cx, cy, cz = getCameraMatrix()
            local vx, vy, vz = getPedBonePosition(player, 8)
            local dist = getDistanceBetweenPoints3D(cx, cy, cz, vx, vy, vz)
            if (dist < 30 or player == target) then
                if(isLineOfSightClear(cx, cy, cz, vx, vy, vz, true, false, false)) then
                    local x, y = getScreenFromWorldPosition (vx, vy, vz + 0.6)
                    if(x and y) then
                    end
                end
            end
        end
    end
end
addEventHandler("onClientRender", root, Alerta_Cura)

	                               --=============================--
                                   ------------- IGNORA ------------
                                   --=============================--
--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-
								   
function getTimeLeft(timer)
  if isTimer(timer) then
    local ms = getTimerDetails(timer)
    local m = math.floor(ms/60000)
    local s = math.floor((ms-m*60000)/1000)
    if m < 10 then m = "0"..m end
    if s < 10 then s = "0"..s end
    return m..":"..s
 end
end

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

Block_Tec = { "arrow_l", "arrow_u",
 "arrow_r", "arrow_d", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k",
 "l", "m", "n", "o", "q", "r", "s", "u", "v", "w", "x", "y", "num_0", "num_1", "num_2", "num_3", "num_4", "num_5",
 "num_6", "num_7", "num_8", "num_9", "num_mul", "num_add", "num_sep", "num_sub", "num_div", "num_dec", "num_enter", "F2", "F3", "F4", "F5","F1",
 "F7", "F8", "F9", "F6", "F12", "escape", "backspace", "lalt", "ralt", "enter", "space", "pgup", "pgdn", "end", "home",
 "insert", "delete", "lshift", "rshift", "lctrl", "rctrl", "[", "]", "pause", "capslock", "scroll", ";", ",", "-", ".", "/", "#", "\\", "=", "tab" }

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

addEventHandler("onClientKey", root, 
    function(button, press)
        for index, keys in pairs(Block_Tec) do
			if isEventHandlerAdded("onClientRender", getRootElement(), Alerta_Cura_1) then
                if button == keys then
                    cancelEvent()
                end
            end
        end
    end
)	

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-
						  
function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
	if type( sEventName ) == 'string' and isElement( pElementAttachedTo ) and type( func ) == 'function' then
		local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
		if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
			for i, v in ipairs( aAttachedFunctions ) do
				if v == func then
					return true
				end
			end
		end
	end
	return false
end

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

local x,y = guiGetScreenSize()
function isCursorOnElement(x, y, w, h)
	if (not isCursorShowing()) then
		return false
	end
	local mx, my = getCursorPosition()
	local fullx, fully = guiGetScreenSize()
	cursorx, cursory = mx*fullx, my*fully
	if cursorx > x and cursorx < x + w and cursory > y and cursory < y + h then
		return true
	else
		return false
	end
end

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-