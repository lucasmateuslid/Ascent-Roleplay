local screenW, screenH = guiGetScreenSize()
local resW, resH = 1920, 1080
local x, y = (screenW/resW), (screenH/resH)

local font = dxCreateFont("files/font/light.ttf", 16, false, "antialiased")

local playerInteractions = {}
local maxLinhas = 6
local proximaPagina = 0

local pos = {

    button = {
        {x*813, y*444, x*293, y*43, 25, 25, 25},
        {x*813, y*487, x*293, y*43, 15, 15, 15},
        {x*813, y*530, x*293, y*43, 25, 25, 25},
        {x*813, y*573, x*293, y*43, 15, 15, 15},
        {x*813, y*616, x*293, y*43, 25, 25, 25},
        {x*813, y*659, x*293, y*43, 15, 15, 15},
    },
    
    text = {
        {x*861, y*444, x*245, y*43},
        {x*861, y*487, x*245, y*43},
        {x*861, y*530, x*245, y*43},
        {x*861, y*573, x*245, y*43},
        {x*861, y*616, x*245, y*43},
        {x*861, y*659, x*245, y*43},
    },

    icon = {
        {x*821, y*451, x*30, y*30},
        {x*821, y*494, x*30, y*30},
        {x*821, y*537, x*30, y*30},
        {x*821, y*580, x*30, y*30},
        {x*821, y*623, x*30, y*30},
        {x*821, y*666, x*30, y*30},
    },

}

function interactionRender()

    local alpha = interpolateBetween(0, 0, 0, 225, 0, 0, ((getTickCount() - tick) / 500), 'Linear')

    dxDrawRectangle(x*813, y*378, x*293, y*66, tocolor(15, 15, 15, alpha), false)

	dxDrawText(removeHex(getPlayerName(playerSelected)).. ' ['..(getElementData(playerSelected, config['serverInfo']['id']) or 0)..']', x*889, y*388, x*(889 + 141), y*(388 + 21), tocolor(255, 255, 255, alpha), x*1.0, font, "center", "center", false, false, false, true, false)
	dxDrawText('(jogador)', x*889, y*413, x*(889 + 141), y*(413 + 21), tocolor(255, 255, 255, alpha), x*1.0, font, "center", "center", false, false, false, true, false)
    
    linha = 0
	for i, v in ipairs(playerInteractions) do
        if (i > proximaPagina and linha < maxLinhas) then
            linha = linha + 1

            if mousePosition(pos.button[linha][1], pos.button[linha][2], pos.button[linha][3], pos.button[linha][4]) then
                colorButton = tocolor(config['serverInfo']['cor'][1], config['serverInfo']['cor'][2], config['serverInfo']['cor'][3], alpha)
            else
                colorButton = tocolor(pos.button[linha][5], pos.button[linha][6], pos.button[linha][7], alpha)
            end

            dxDrawRectangle(pos.button[linha][1], pos.button[linha][2], pos.button[linha][3], pos.button[linha][4], colorButton, false)
            dxDrawImage(pos.icon[linha][1], pos.icon[linha][2], pos.icon[linha][3], pos.icon[linha][4], v[2], 0, 0, 0, tocolor(255, 255, 255, alpha), false)
            dxDrawText(v[1], pos.text[linha][1], pos.text[linha][2], (pos.text[linha][1] + pos.text[linha][3]), (pos.text[linha][2] + pos.text[linha][4]), tocolor(255, 255, 255, alpha), x*1.0, font, "left", "center", false, false, false, true, false)
        end
	end

end

addEventHandler("onClientClick", getRootElement(), function(button,state)
    if button == "left" and state == "down" then
        if isEventHandlerAdded("onClientRender", getRootElement(), interactionRender) then

            linha = 0
            for i, v in ipairs(playerInteractions) do
                if (i > proximaPagina and linha < maxLinhas) then
                    linha = linha + 1
                    if isMouseInPosition(pos.button[linha][1], pos.button[linha][2], pos.button[linha][3], pos.button[linha][4]) then
                        if v[3] then
                            if v[4] then
                                triggerServerEvent(v[3], localPlayer, localPlayer, playerSelected, v[4])
                            elseif v.client == true then
                                setElementData(localPlayer, 'receiverInteraction', tonumber((getElementData(playerSelected, config['serverInfo']['id']) or 0)))
                                triggerEvent(v[3], localPlayer)
                            else
                                triggerServerEvent(v[3], localPlayer, localPlayer, playerSelected)
                            end
                        end
                        openClose()
                        playSound('files/sound/click.mp3')
                    end
                end
            end

        end
    end
end)

addEventHandler("onClientClick", root, 
    function(button, state, absoluteX, absoluteY, worldX, worldY, worldZ, clickedElement)
        if button == "right" and state == "down" then
            if isElement(clickedElement) then
                if clickedElement ~= localPlayer then
                    if getElementType(clickedElement) == "player" then
                        local localX, localY, localZ = getElementPosition(localPlayer)
                        local playerX, playerY, playerZ = getElementPosition(clickedElement)
                        local playerDistance = getDistanceBetweenPoints3D(localX, localY, localZ, playerX, playerY, playerZ)
                        if playerDistance >= 3 then return end 
                        openClose(clickedElement)
                    end
                end
            end
        end
    end
)

function openClose(element)
    if not isEventHandlerAdded("onClientRender", getRootElement(), interactionRender) then
        tick = getTickCount()
        triggerServerEvent('Suspiro.getInteractions', localPlayer, localPlayer, element)
        playerSelected = element
		showCursor(true)
		addEventHandler("onClientRender", getRootElement(), interactionRender)
	else
        playerSelected = nil
		showCursor(false)
		removeEventHandler("onClientRender", getRootElement(), interactionRender)
	end
    playSound('files/sound/open.mp3')
end

bindKey('backspace', 'down', 
    function()
        if isEventHandlerAdded("onClientRender", getRootElement(), interactionRender) then
            playerSelected = nil
            showCursor(false)
            removeEventHandler("onClientRender", getRootElement(), interactionRender)
        end
    end
)
addEvent('interactionInsert', true)
addEventHandler('interactionInsert', root, 
    function(tabela)
        playerInteractions = tabela
    end
)

function scroll(button)
	if (isEventHandlerAdded('onClientRender', root, interactionRender)) then
        if mousePosition(x*806, y*378, x*293, y*324) then
            if (button == 'mouse_wheel_down') then
                proximaPagina = proximaPagina + 1
                if (proximaPagina > #playerInteractions - maxLinhas) then
                    proximaPagina = #playerInteractions - maxLinhas
                end
            elseif (button == 'mouse_wheel_up') then
                if (proximaPagina > 0) then
                    proximaPagina = proximaPagina - 1
                end
            end
        end
	end
end
bindKey('mouse_wheel_up', 'down', scroll)
bindKey('mouse_wheel_down', 'down', scroll)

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

function isMouseInPosition ( x, y, width, height )
    if ( not isCursorShowing( ) ) then
      return false
    end
    local sx, sy = guiGetScreenSize ( )
    local cx, cy = getCursorPosition ( )
    local cx, cy = ( cx * sx ), ( cy * sy )
    
    return ( ( cx >= x and cx <= x + width ) and ( cy >= y and cy <= y + height ) )
end
  
function mousePosition (x,y,w,h)
    if isCursorShowing() then
        local mx, my = getCursorPosition()
        local resx, resy = guiGetScreenSize()
        mousex, mousey = mx*resx, my*resy
        if mousex > x and mousex < x + w and mousey > y and mousey < y + h then
            return true
        else
            return false
        end
    end
end
  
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

function removeHex(s)   
    if type(s) == "string" then
        while(string.find(s, "#%x%x%x%x%x%x")) do
            s = string.gsub(s, "#%x%x%x%x%x%x","")
        end
    end
    return s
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
