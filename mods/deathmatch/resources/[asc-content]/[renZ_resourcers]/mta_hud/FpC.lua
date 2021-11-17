
local screenW, screenH = guiGetScreenSize()
local resW, resH = 1365,767
local x, y = (screenW/resW), (screenH/resH)

local RobotoL3 = dxCreateFont("files/fonts/light.ttf", 10, false, "antialiased")

local var = {
    Imagens = {
        ["Vida"] = dxCreateTexture("ui/vida.png"),
        ["Colete"] = dxCreateTexture("ui/colete.png"),
        ["Fome"] = dxCreateTexture("ui/fome.png"),
        ["Moeda"] = dxCreateTexture("ui/moeda.png"),
        ["Sede"] = dxCreateTexture("ui/sede.png"),
        ["Sinal"] = dxCreateTexture("ui/sinal.png"),
        ["Banco"] = dxCreateTexture("ui/bank.png"),
    },
    Dx = {
        ["Image"] = dxDrawImage,
        ["Text"] = dxDrawText,
    },
}


components = {
    "weapon",
    "ammo",
    "health",
    "clock",
    "money",
    "breath",
    "armour",
    "wanted",
}



function onClientRenderMST()
local vida = getElementHealth(localPlayer)
local colete = getPlayerArmor(localPlayer)
local fome = getElementData(localPlayer, "hunger") or 0

local din = getPlayerMoney(localPlayer)
local dados = getElementData(localPlayer, "Yammy.bankDados") or 0

level = getElementData(getLocalPlayer(), "level") or 0
exp = getElementData(getLocalPlayer(), "exp")
faltam = getElementData(getLocalPlayer(), "faltam")


dxDrawRoundedRectangle(screenW * 0.7648, screenH * 0.0186, screenW * 0.2273, screenH * 0.0967, tocolor(24, 24, 24, 255), 4)
dxDrawRoundedRectangle(screenW * 0.9375, screenH * 0.1270, screenW * 0.0547, screenH * 0.0264, tocolor(24, 24, 24, 255), 4)
dxDrawRoundedRectangle(screenW * 0.7648, screenH * 0.1270, screenW * 0.1688, screenH * 0.0264,  tocolor(24, 24, 24, 255), 4)


dxDrawRoundedRectangle(screenW * 0.7703, screenH * 0.0244, screenW * 0.0398, screenH * 0.0850, tocolor(115, 0, 0, 255), 4)
dxDrawRoundedRectangle(screenW * 0.7703, screenH * 0.0244, screenW * 0.0398/100*vida, screenH * 0.0850, tocolor(219, 17, 17, 255), 4)
dxDrawRoundedRectangle(screenW * 0.8133, screenH * 0.0244, screenW * 0.0398, screenH * 0.0850, tocolor(44, 69, 117, 255), 4)
dxDrawRoundedRectangle(screenW * 0.8133, screenH * 0.0244, screenW * 0.0398/100*colete, screenH * 0.0850, tocolor(117, 146, 203, 255), 4)
dxDrawRoundedRectangle(screenW * 0.8562, screenH * 0.0244, screenW * 0.0398, screenH * 0.0850, tocolor(161, 129, 0, 255), 4)
dxDrawRoundedRectangle(screenW * 0.8562, screenH * 0.0244, screenW * 0.0398/100*fome, screenH * 0.0850, tocolor(255, 212, 39, 255), 4)

    var.Dx["Image"](screenW * 0.7820, screenH * 0.0557, screenW * 0.0164, screenH * 0.0322, ":mta_hud/ui/vida.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
    var.Dx["Image"](screenW * 0.8250, screenH * 0.0557, screenW * 0.0172, screenH * 0.0342, ":mta_hud/ui/colete.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
    var.Dx["Image"](screenW * 0.8680, screenH * 0.0537, screenW * 0.0164, screenH * 0.0371, ":mta_hud/ui/fome.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)


	var.Dx["Image"](screenW * 0.9688, screenH * 0.0410, screenW * 0.0086, screenH * 0.0127, ":mta_hud/ui/moeda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	var.Dx["Image"](screenW * 0.9695, screenH * 0.0732, screenW * 0.0078, screenH * 0.0117, ":mta_hud/ui/bank.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)

    dxDrawLine(screenW * 0.9812, screenH * 0.0508, screenW * 0.9812, screenH * 0.0723, tocolor(74, 72, 72, 255), 1, false)


	var.Dx["Text"]("R$ "..convertNumber(din), screenW * 0.9141, screenH * 0.0410, screenW * 0.9773, screenH * 0.0547, tocolor(237, 236, 236, 255), 0.80, RobotoL3, "left", "center", false, false, false, false, false)

	--var.Dx["Text"]("$ "..(convertNumber(dados["AMOUNT"]) or 0).. ), screenW * 0.9141, screenH * 0.0723, screenW * 0.9773, screenH * 0.0859, tocolor(237, 236, 236, 255), 0.80, RobotoL3, "left", "center", false, false, false, false, false)

    dxDrawText("R$ " ..(convertNumber(dados["AMOUNT"]) or 0).."", screenW * 0.9141, screenH * 0.0723, screenW * 0.9773, screenH * 0.0859, tocolor(237, 236, 236, 255), 0.80, RobotoL3, "left", "center", false, false, false, false, false )

	var.Dx["Text"](exp.."/"..faltam, screenW * 0.7719, screenH * 0.1260, screenW * 0.9336, screenH * 0.1533, tocolor(255, 255, 255, 255), 0.83, RobotoL3, "center", "center", false, false, false, false, false)
    dxDrawText(""..level, screenW * 0.9367, screenH * 0.1270, screenW * 0.9922, screenH * 0.1533, tocolor(255, 255, 255, 255), 0.83, RobotoL3, "center", "center", false, false, false, false, false)
end
addEventHandler("onClientRender", getRootElement(), onClientRenderMST)


function dxDrawRoundedRectangle(x, y, rx, ry, color, radius)
    rx = rx - radius * 2
    ry = ry - radius * 2
    x = x + radius
    y = y + radius
    if (rx >= 0) and (ry >= 0) then
        dxDrawRectangle(x, y, rx, ry, color)
        dxDrawRectangle(x, y - radius, rx, radius, color)
        dxDrawRectangle(x, y + ry, rx, radius, color)
        dxDrawRectangle(x - radius, y, radius, ry, color)
        dxDrawRectangle(x + rx, y, radius, ry, color)
        dxDrawCircle(x, y, radius, 180, 270, color, color, 7)
        dxDrawCircle(x + rx, y, radius, 270, 360, color, color, 7)
        dxDrawCircle(x + rx, y + ry, radius, 0, 90, color, color, 7)
        dxDrawCircle(x, y + ry, radius, 90, 180, color, color, 7)
    end
end

function convertNumber ( number )
    local formatted = number
    while true do
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
        if ( k==0 ) then
            break
        end
    end
    return formatted
end


addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()),
function ()
	for _, component in ipairs( components ) do
		setPlayerHudComponentVisible( component, false )
	end
end)