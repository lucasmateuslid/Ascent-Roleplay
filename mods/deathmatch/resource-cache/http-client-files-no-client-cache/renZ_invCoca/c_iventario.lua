local screenW, screenH = guiGetScreenSize()
local resW, resH = 1366,768
local x, y = (screenW/resW), (screenH/resH)

inventario = false 
function dxiventario() 
    quantidade = getElementData(localPlayer, "cocaina") or 0
    quatidadedroga = getElementData(localPlayer, "cocaina") or 0
    dxDrawImage(x*549, y*231, x*289, y*347,"droga.png", 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    dxDrawText(""..quatidadedroga.."", x*702, y*440 , x*87, y*20, tocolor(255, 255, 255, 255), 1.10, "default", "left", "top", false, false, false, false, false)
end



function abririventario()
    tick = getTickCount()
    if iventario == false then
        iventario = true 
        droga = true 
        addEventHandler( "onClientRender", root, dxiventario)
        showCursor(true)
    else
        showCursor(false)
        iventario = false
        droga = false
        removeEventHandler( "onClientRender", root, dxiventario)
    end
end
bindKey("b", "down", abririventario)



function isCursorOnElement(x,y,w,h)
    local mx,my = getCursorPosition ()
    local fullx,fully = guiGetScreenSize()
    cursorx,cursory = mx*fullx,my*fully
    if cursorx > x and cursorx < x + w and cursory > y and cursory < y + h then
        return true
    else
        return false
    end
end

function passaritem(_,state)
    if state == "down" then
        if colete == true then 
            if isCursorOnElement(x*628, y*531, x*110, y*27) then
                triggerServerEvent("vinicin:passar", localPlayer, localPlayer)
            end
        end
    end
end
addEventHandler ("onClientClick", root, passaritem)




function usardroga(_,state)
    if state == "down" then
        if droga == true then
            if isCursorOnElement(x*624, y*485, x*122, y*32) then
                if getElementData(localPlayer,"cocaina") >= 1 then 
                    setPedAnimation(localPlayer, "crack","crckidle1")
                    setTimer ( function()
                        setPedAnimation(localPlayer, nil)
                    end, 15000, 1 )
                    setElementData(getLocalPlayer(), "cocaina", getElementData(getLocalPlayer(), "cocaina") - 1)
                end
            end
        end
    end
end
addEventHandler ("onClientClick", root, usardroga)

function venderitem(_,state)
    if state == "down" then
        if droga == true then 
            if isCursorOnElement(x*628, y*531, x*110, y*27) then
                triggerServerEvent("vinicin:venderdroga", localPlayer, localPlayer)
            end
        end
    end
end
addEventHandler ("onClientClick", root, venderitem)