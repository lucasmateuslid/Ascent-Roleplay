local Peds = {
    {-2406.2084960938,-597.06231689453,132.6484375, 136},
    {-351.47988891602, -1039.1472167969, 59.350448608398, 136},
    {-349.78659057617, -1046.3121337891, 59.328247070312, 136},
    {-343.37878417969, -1051.7211914062, 59.260131835938, 136},
    {-348.18692016602, -1061.8579101562, 59.24828338623, 136},
    {-355.82562255859, -1063.2005615234, 59.231872558594, 136},
    {-360.03735351562, -1057.0073242188, 59.278694152832, 136},
    {-367.71331787109, -1057.1007080078, 59.272315979004, 136},
}

local SERVER = "Default MTA Server"

local minutosdrogado = 1
-----------------Loja de sementes------------------

local markersemente = createMarker (-2409.2055664062,-595.75482177734,132.6484375 -1, "cylinder", 1.5, 128, 0, 255, 170 )
setElementInterior(markersemente, 0)
setElementDimension(markersemente, 0)
function abrirlojadesementesdrogas(thePlayer)
    triggerClientEvent(thePlayer,"vinicin:abrirsemente", thePlayer)
end
addEventHandler("onMarkerHit", markersemente, abrirlojadesementesdrogas)

----------------------------------------------------------------
local fabricadroga = createMarker (-2411.4226074219,-595.74035644531,132.6484375 -1, "cylinder", 1.5, 128, 0, 255, 170 )
setElementInterior(fabricadroga, 0)
setElementDimension(fabricadroga, 0)
function comecafabricadroga(thePlayer)
    triggerClientEvent(thePlayer,"vinicin:parte1", thePlayer)
end
addEventHandler("onMarkerHit", fabricadroga, comecafabricadroga)


for i, v in ipairs (Peds) do
    local carck = createPed(v[4], v[1], v[2], v[3], v[5], v[6], v[7], v[8])
	setPedAnimation(carck, "crack", "crckdeth3", -1, true, false, false)
end


function getNearestPed(thePlayer)
    v = false
    for _,ped in pairs(getElementsByType("ped")) do
        if ped ~= thePlayer then
            local x,y,z = getElementPosition(thePlayer)
            local x2,y2,z2 = getElementPosition(ped)
            local distancia = getDistanceBetweenPoints3D(x,y,z,x2,y2,z2)
            if distancia < 3 then
                v = ped
                break
            end
        end
    end
    return v
end

function venderdroga(thePlayer)
    local crack = getNearestPed(thePlayer)
    local drogado = getElementData(crack, "drogado")
    if crack then
        if drogado == false then
            if getElementData(thePlayer, "cocaina") >= 1 then
                setElementData(thePlayer, "cocaina",(getElementData(thePlayer, "cocaina")) - 1)
                local  valor = math.random(1000, 4000)
                givePlayerMoney(thePlayer, valor)
                setElementData(crack, "drogado", true)
                setPedAnimation(thePlayer, "DEALER","DEALER_DEAL")
                setPedAnimation(crack, "DEALER","DEALER_DEAL")
                setTimer ( function()
                    setPedAnimation(thePlayer, nil)
                    setPedAnimation(crack, nil)
                end, 2500, 1 )
                setTimer ( function()
                    setElementData(crack, "drogado", false)
                end, 60000* minutosdrogado, 1 )
            else
                outputChatBox("["..SERVER.."] #FFFFFFVocê não tem droga", thePlayer,229, 36, 255,true)
            end
        else
            triggerClientEvent("vinicin:noti", thePlayer)
        end
    else
        outputChatBox("["..SERVER.."] #FFFFFFNão Tenho nenhum Drogado perto de você", thePlayer,229, 36, 255,true)
    end
end
addEvent("vinicin:venderdroga", true )
addEventHandler("vinicin:venderdroga", getRootElement(), venderdroga)
