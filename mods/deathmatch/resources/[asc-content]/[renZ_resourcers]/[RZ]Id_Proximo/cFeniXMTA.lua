

 
 
local screenW, screenH = guiGetScreenSize()
local resW, resH = 1366,768
local x, y = (screenW/resW), (screenH/resH)

local dxfont0_fonte = dxCreateFont("Files/fonte.ttf", 9)

addEventHandler("onClientRender", root,
    function()
	    local Jogador = getElementData(localPlayer, "FM_ID_Proximo")
        dxDrawImage(screenW * 0.0132, screenH * 0.4544, screenW * 0.1120, screenH * 0.0391, "Files/Fundo_ID.png", 0, 0, 0, tocolor(0, 0, 0, 140), false)
        dxDrawRectangle(screenW * 0.1208, screenH * 0.4544, screenW * 0.0037, screenH * 0.0391, tocolor(111, 154, 48, 140), false)
        if Jogador then 
		local ID = getElementData(Jogador, "ID") or "N/A"
		dxDrawText("ID PROXIMO: "..ID.."", screenW * 0.0205, screenH * 0.4544, screenW * 0.1208, screenH * 0.4935, tocolor(255, 255, 255, 255), 1.00, dxfont0_fonte, "center", "center", false, false, false, false, false)
		else 
		dxDrawText("ID PROXIMO: N/A", screenW * 0.0205, screenH * 0.4544, screenW * 0.1208, screenH * 0.4935, tocolor(255, 255, 255, 255), 1.00, dxfont0_fonte, "center", "center", false, false, false, false, false)
    end
	end 
)

function pegarID ()
	for k,v in ipairs(getElementsByType("player", _, true)) do
	if isElement(v) and isElementOnScreen(v) then
	if v ~= localPlayer then
	local cx, cy, cz = getElementPosition ( localPlayer )
	local px, py, pz = getElementPosition ( v )
	local distance	= getDistanceBetweenPoints3D ( cx, cy, cz, px, py, pz )
	if ( distance <= 1.5 ) then
	setElementData(localPlayer, "FM_ID_Proximo", v)
	else 
	setElementData(localPlayer, "FM_ID_Proximo", nil)
	end 
	end 
	end 
	end 
	end 
setTimer(pegarID, 10, 0)