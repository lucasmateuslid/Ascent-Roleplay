
local screenW, screenH = guiGetScreenSize()
local resW, resH = 1366,768
local x, y = (screenW/resW), (screenH/resH)


tempo = 10000

SERVER = "Default MTA Server"


----------------------------Loja de Sementes-----------------------------------------
function lojadrogas()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 800), 'Linear')
    dxDrawImage(x*552, y*228, x*306, y*353,"lojasemente.png", 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    dxDrawText("pressione “backspace” para fecahar", x*579, y*581, x*257, y*31, tocolor(255, 255, 255, 255), 1.20, "default", "left", "top", false, false, false, false, false)
end

function abrirlojasemente()
    tick = getTickCount()
        drogasloja = true
        showCursor(true)
        addEventHandler( "onClientRender", root, lojadrogas)
end
addEvent("vinicin:abrirsemente", true )
addEventHandler("vinicin:abrirsemente", getRootElement(), abrirlojasemente)

function fecharlojasemente()
    if drogasloja == true then
        drogasloja = false
        showCursor(false)
        removeEventHandler( "onClientRender", root, lojadrogas)
    end
end
bindKey("backspace", "down", fecharlojasemente)

function comprarsementes(_,state)
    if drogasloja == true then
        if state == "down" then
            if isCursorOnElement(x*597, y*475, x*181, y*44) then
                if getPlayerMoney(localPlayer) >= 99 then
                    --exports.bahamas_core:takeMoney(localPlayer, 50)
                            takePlayerMoney( 100)
                    if getElementData(localPlayer, "pastabase") then
                        setElementData(localPlayer, "pastabase", tonumber(getElementData(localPlayer, "pastabase")) + 1)
                    else
                        setElementData(localPlayer, "pastabase", 1)
                    end
                else
                    outputMessage("Sem Dinheiro", "error")
                end
            end
        end
    end
end
addEventHandler ("onClientClick", root, comprarsementes)



-------------------------------------------------------

-------------------Fabrica Droga-----------------------

function progesso1()
    local barrad = interpolateBetween(0, 0, 0, 393, 0, 0, (getTickCount()-tick)/1/tempo, "Linear")
    dxDrawRectangle(x*486, y*662, x*393, y*56, tocolor(63, 63, 63, 255), false)
    dxDrawRectangle(x*486, y*662, x*barrad, y*56, tocolor(158, 0, 255, 255), false)
    dxDrawText("Fabricando Droga...", x*630, y*680 , x*211, y*28, tocolor(255, 255, 255, 255), 1.30, "default", "left", "top", false, false, false, false, false)
end

function lojadrogas()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 800), 'Linear')
    dxDrawImage(x*552, y*228, x*306, y*353,"lojasemente.png", 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    dxDrawText("pressione “backspace” para fecahar", x*579, y*581, x*257, y*31, tocolor(255, 255, 255, 255), 1.20, "default", "left", "top", false, false, false, false, false)
end

function fabricadrogas()
    local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - tick) / 800), 'Linear')
    dxDrawImage(x*552, y*228, x*306, y*353,"fabricadroga.png", 0, 0, 0, tocolor(255, 255, 255, alpha), false)
    dxDrawText("pressione “backspace” para fecahar", x*579, y*581, x*257, y*31, tocolor(255, 255, 255, 255), 1.20, "default", "left", "top", false, false, false, false, false)
end

function abrirfabrica()
        verificardroga = true
        tick = getTickCount()
        showCursor(true)
        addEventHandler( "onClientRender", root, fabricadrogas)
end
addEvent("vinicin:parte1", true )
addEventHandler("vinicin:parte1", getRootElement(), abrirfabrica)



function espereumpouco(localPlayer)
	--exports.bahamas_hud:showAlert( "error", "Esse noia estar Drogado espere um pouco")
    --outputMessage(localPlayer, "Esse Ped estar Drogado espere um pouco", "info")
end
addEvent("vinicin:noti", true )
addEventHandler("vinicin:noti", getRootElement(), espereumpouco)




function fechardefabrica()
    verificardroga = false
    tick = getTickCount()
    showCursor(false)
    removeEventHandler( "onClientRender", root, fabricadrogas)
end
bindKey("backspace", "down", fechardefabrica)

function fabricardroga()
    if verificardroga == true then
        if isCursorOnElement(x*595, y*493, x*199, y*37) then
        --    if getElementData(localPlayer) >= 50 then
                if getElementData(localPlayer, "pastabase") >=1 then
          --          takePlayerMoney(50)
                    setElementData(localPlayer, "pastabase", tonumber(getElementData(localPlayer, "pastabase")) - 1)
                    addEventHandler ("onClientRender", root, progesso1)
                    removeEventHandler( "onClientRender", root, fabricadrogas)
                    verificardroga = false
                    setPedAnimation(localPlayer,"BOMBER", "BOM_Plant")
                    showCursor(false)
                    setTimer ( function()
                        setPedAnimation(localPlayer, nil)
                        removeEventHandler ("onClientRender", root, progesso1)
                        if getElementData(localPlayer, "cocaina") then
                            setElementData(localPlayer, "cocaina", tonumber(getElementData(localPlayer, "cocaina")) + 1)
                        else
                            setElementData(localPlayer, "cocaina", 1)
                        end
                    end, tempo, 1 )
                else
                    outputMessage("Sem  sementes para fabricar", "error")
                end
            else
                outputMessage("Sem dinheiro", "error")
            end
        end
   -- end
end
addEventHandler ("onClientClick", root, fabricardroga)


function veridicarsementes()
    sementes = getElementData(localPlayer, "pastabase") or 0
    outputMessage("Você tem "..sementes.." sementes em mãos", "info")
end
addCommandHandler("versemente", veridicarsementes)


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


function outputMessage (text, type)
    return exports["notices"]:addNotification(text, type);
end

