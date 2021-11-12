--[[

     ██╗   ██╗ █████╗ ███╗   ███╗███╗   ███╗██╗   ██╗     
     ╚██╗ ██╔╝██╔══██╗████╗ ████║████╗ ████║╚██╗ ██╔╝     
      ╚████╔╝ ███████║██╔████╔██║██╔████╔██║ ╚████╔╝      
       ╚██╔╝  ██╔══██║██║╚██╔╝██║██║╚██╔╝██║  ╚██╔╝       
        ██║   ██║  ██║██║ ╚═╝ ██║██║ ╚═╝ ██║   ██║███████╗
        ╚═╝   ╚═╝  ╚═╝╚═╝     ╚═╝╚═╝     ╚═╝   ╚═╝╚══════╝
                                                     
                  » CopyRight © 2020
            » Script feito por » YammyScR#9999                                                                            
]]--

local screenW, screenH = guiGetScreenSize()
local x, y = (screenW/1366), (screenH/768)

--(isCursorOnElement(x, y, x, y) and tocolor() or tocolor())

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><     Variáveis para os Paineís      ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

local fontMedium = dxCreateFont("files/FONTs/Montserrat-Medium.ttf", 18)
local fontMedium2 = dxCreateFont("files/FONTs/Montserrat-Medium.ttf", 12)

local paginaN = 1
local painelG = false
local painelD = false

local slot = {
    {nome = "Name", veh = 0, x = 465, y = 153, w = 434, h = 111, state = "desocupado", p = 1},
    {nome = "Name", veh = 0, x = 465, y = 288, w = 434, h = 111, state = "desocupado", p = 1},
    {nome = "Name", veh = 0, x = 465, y = 423, w = 434, h = 111, state = "desocupado", p = 1},
    {nome = "Name", veh = 0, x = 465, y = 153, w = 434, h = 111, state = "desocupado", p = 2},
    {nome = "Name", veh = 0, x = 465, y = 288, w = 434, h = 111, state = "desocupado", p = 2},
    {nome = "Name", veh = 0, x = 465, y = 423, w = 434, h = 111, state = "desocupado", p = 2},
}

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Desenhos              ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

function puxarVehG(dados)
    if painelG == true then
        if dados then
            for i, v in ipairs(dados) do
                if dados[i].s == "Garagem" then
                    if slot[1].state == "desocupado" and slot[1].veh == 0 then
                        if dados[i].m ~= slot[1].veh and dados[i].m ~= slot[2].veh and dados[i].m ~= slot[3].veh and dados[i].m ~= slot[4].veh and dados[i].m ~= slot[5].veh and dados[i].m ~= slot[6].veh then
                            slot[1].p = 1
                            slot[1].veh = dados[i].m
                            slot[1].state = "ocupado"
                            slot[1].nome = dados[i].n
                        end

                    elseif slot[2].state == "desocupado" and slot[2].veh == 0 then
                        if dados[i].m ~= slot[1].veh and dados[i].m ~= slot[2].veh and dados[i].m ~= slot[3].veh and dados[i].m ~= slot[4].veh and dados[i].m ~= slot[5].veh and dados[i].m ~= slot[6].veh then
                            slot[2].p = 1
                            slot[2].veh = dados[i].m
                            slot[2].state = "ocupado"
                            slot[2].nome = dados[i].n
                        end

                    elseif slot[3].state == "desocupado" and slot[3].veh == 0 then
                        if dados[i].m ~= slot[1].veh and dados[i].m ~= slot[2].veh and dados[i].m ~= slot[3].veh and dados[i].m ~= slot[4].veh and dados[i].m ~= slot[5].veh and dados[i].m ~= slot[6].veh then
                            slot[3].p = 1
                            slot[3].veh = dados[i].m
                            slot[3].state = "ocupado"                                  
                            slot[3].nome = dados[i].n
                        end

                    elseif slot[4].state == "desocupado" and slot[4].veh == 0 then
                        if dados[i].m ~= slot[1].veh and dados[i].m ~= slot[2].veh and dados[i].m ~= slot[3].veh and dados[i].m ~= slot[4].veh and dados[i].m ~= slot[5].veh and dados[i].m ~= slot[6].veh then
                            slot[4].p = 2
                            slot[4].veh = dados[i].m
                            slot[4].state = "ocupado"                          
                            slot[4].nome = dados[i].n
                        end

                    elseif slot[5].state == "desocupado" and slot[5].veh == 0 then
                        if dados[i].m ~= slot[1].veh and dados[i].m ~= slot[2].veh and dados[i].m ~= slot[3].veh and dados[i].m ~= slot[4].veh and dados[i].m ~= slot[5].veh and dados[i].m ~= slot[6].veh then
                            slot[5].p = 2
                            slot[5].veh = dados[i].m
                            slot[5].state = "ocupado"                               
                            slot[5].nome = dados[i].n
                        end

                    elseif slot[6].state == "desocupado" and slot[6].veh == 0 then
                        if dados[i].m ~= slot[1].veh and dados[i].m ~= slot[2].veh and dados[i].m ~= slot[3].veh and dados[i].m ~= slot[4].veh and dados[i].m ~= slot[5].veh and dados[i].m ~= slot[6].veh then
                            slot[6].p = 2
                            slot[6].veh = dados[i].m
                            slot[6].state = "ocupado"   
                            slot[6].nome = dados[i].n
                        end
                    end
                end
            end
        end
    end
end

function dxGaragem()
    if painelG == true then
        dxDrawImage(x * 441, y * 76, x * 483, y * 616, "files/IMGs/conceGaragem.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
        dxDrawText("GUARDAR", x * 577, y * 593, x * 771, y * 625, (isCursorOnElement(x * 577, y * 593, x * 194, y * 32) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)

        for type, arr in pairs(Config["VEICULOS"]) do
            for _, v in ipairs(arr) do
                if slot[1].state == "ocupado" and paginaN == slot[1].p then
                    if slot[1]["veh"] == v["model"] then
                        dxDrawImage(x * slot[1].x, y * slot[1].y, x * slot[1].w, y * slot[1].h, "files/IMGs/conceSlot.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                        dxDrawText(slot[1]["nome"], x * 485, y * 150, x * 680, y * 202, tocolor(255, 255, 255, 255), x * 1.00, fontMedium, "left", "center", false, false, false, false, false)
                        dxDrawText("RETIRAR", x * 776, y * 189, x * 873, y * 216, (isCursorOnElement(x * 775, y * 191, x * 96, y * 24) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium2, "center", "center", false, false, false, false, false)
                    end
                end
            
                if slot[2].state == "ocupado" and paginaN == slot[2].p then
                    if slot[2]["veh"] == v["model"] then
                        dxDrawImage(x * slot[2].x, y * slot[2].y, x * slot[2].w, y * slot[2].h, "files/IMGs/conceSlot.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                        dxDrawText(slot[2]["nome"], x * 485, y * 295, x * 628, y * 323, tocolor(255, 255, 255, 255), x * 1.00, fontMedium, "left", "center", false, false, false, false, false)
                        dxDrawText("RETIRAR", x * 776, y * 325, x * 873, y * 353, (isCursorOnElement(x * 775, y * 323, x * 96, y * 24) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium2, "center", "center", false, false, false, false, false)
                    end
                end

                if slot[3].state == "ocupado" and paginaN == slot[3].p then
                    if slot[3]["veh"] == v["model"] then
                        dxDrawImage(x * slot[3].x, y * slot[3].y, x * slot[3].w, y * slot[3].h, "files/IMGs/conceSlot.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                        dxDrawText(slot[3]["nome"], x * 485, y * 426, x * 634, y * 467, tocolor(255, 255, 255, 255), x * 1.00, fontMedium, "left", "center", false, false, false, false, false)
                        dxDrawText("RETIRAR", x * 774, y * 448, x * 874, y * 499, (isCursorOnElement(x * 775, y * 460, x * 96, y * 24) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium2, "center", "center", false, false, false, false, false)
                    end
                end

                if slot[4].state == "ocupado" and paginaN == slot[4].p then
                    if slot[4]["veh"] == v["model"] then
                        dxDrawImage(x * slot[4].x, y * slot[4].y, x * slot[4].w, y * slot[4].h, "files/IMGs/conceSlot.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                        dxDrawText(slot[4]["nome"], x * 485, y * 150, x * 680, y * 202, tocolor(255, 255, 255, 255), x * 1.00, fontMedium, "left", "center", false, false, false, false, false)
                        dxDrawText("RETIRAR", x * 776, y * 189, x * 873, y * 216, (isCursorOnElement(x * 775, y * 191, x * 96, y * 24) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium2, "center", "center", false, false, false, false, false)
                    end
                end
                        
                if slot[5].state == "ocupado" and paginaN == slot[5].p then
                    if slot[5]["veh"] == v["model"] then
                        dxDrawImage(x * slot[5].x, y * slot[5].y, x * slot[5].w, y * slot[5].h, "files/IMGs/conceSlot.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                        dxDrawText(slot[5]["nome"], x * 485, y * 295, x * 628, y * 323, tocolor(255, 255, 255, 255), x * 1.00, fontMedium, "left", "center", false, false, false, false, false)
                        dxDrawText("RETIRAR", x * 776, y * 325, x * 873, y * 353, (isCursorOnElement(x * 775, y * 323, x * 96, y * 24) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium2, "center", "center", false, false, false, false, false)
                    end
                end
            
                if slot[6].state == "ocupado" and paginaN == slot[6].p then
                    if slot[6]["veh"] == v["model"] then
                        dxDrawImage(x * slot[6].x, y * slot[6].y, x * slot[6].w, y * slot[6].h, "files/IMGs/conceSlot.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                        dxDrawText(slot[6]["nome"], x * 485, y * 426, x * 634, y * 467, tocolor(255, 255, 255, 255), x * 1.00, fontMedium, "left", "center", false, false, false, false, false)
                        dxDrawText("RETIRAR", x * 774, y * 448, x * 874, y * 499, (isCursorOnElement(x * 775, y * 460, x * 96, y * 24) and tocolor(0, 173, 255, 255) or tocolor(255, 255, 255, 255)), x * 1.00, fontMedium2, "center", "center", false, false, false, false, false)
                    end
                end
            end
        end
    end
end

function dxDoc()
    if painelD == true then
        dxDrawImage(x * 423, y * 89, x * 520, y * 565, "files/IMGs/documento.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
        for type, arr in pairs(Config["VEICULOS"]) do
            for i, v in ipairs(arr) do
                if v["model"] == getVehicleModelFromName(getVehicleName(getPedOccupiedVehicle(localPlayer))) then
                    dxDrawText(v["nome"], x * 502, y * 223, x * 900, y * 279, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    dxDrawText(tostring((getElementData(localPlayer, "ID") or "0")), x * 502, y * 298, x * 721, y * 341, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    dxDrawText("N/A", x * 720, y * 298, x * 900, y * 340, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    dxDrawText("Gasolina", x * 502, y * 480, x * 730, y * 520, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    dxDrawText("N/A", x * 715, y * 480, x * 901, y * 520, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    if getElementHealth(getPedOccupiedVehicle(localPlayer)) >= 600 then
                        dxDrawText("Bom", x * 715, y * 418, x * 901, y * 457, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    else
                        dxDrawText("Ruim", x * 715, y * 418, x * 901, y * 457, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                    end
                    
                    dxDrawText("N/A", x * 502, y * 418, x * 705, y * 457, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
                end
            end
        end
        dxDrawText(getElementData(getPedOccupiedVehicle(localPlayer), "Yammy.vehicleBank"), x * 502, y * 360, x * 903, y * 395, tocolor(0, 0, 0, 255), x * 1.00, fontMedium, "center", "center", false, false, false, false, false)
    end
end

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Códigos               ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

function dxControllerG()
    if painelG == false then
        triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)
        addEventHandler("onClientRender", root, dxGaragem)
        setElementFrozen(localPlayer, true)
        showCursor(true)
        showChat(false)
        painelG = true
        paginaN = 1

    else 
        removeEventHandler("onClientRender", root, dxGaragem)
        setElementFrozen(localPlayer, false)
        showCursor(false)
        painelG = false
        showChat(true)
    end
end

addCommandHandler("doc", 
    function()
        if isPedInVehicle(localPlayer) then
            if painelD == false then
                triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)
                addEventHandler("onClientRender", root, dxDoc)
                setElementFrozen(localPlayer, true)
                showCursor(true)
                showChat(false)
                painelD = true
            else
                removeEventHandler("onClientRender", root, dxDoc)
                setElementFrozen(localPlayer, false)
                showCursor(false)
                painelD = false
                showChat(true)
            end
        else
            triggerEvent("addBox", localPlayer, "Entre no veículo e tente novamente!", "warning")
        end
    end
)

function dxClickG(_, state)
    if painelG == true then
        if state == "down" then
            if isCursorOnElement(x * 577, y * 593, x * 194, y * 32) then
                if isPedInVehicle(localPlayer) then
                    local vehicle = getPedOccupiedVehicle(localPlayer)
                    local model = getElementModel(vehicle)
                    triggerServerEvent("Yammy.addVeh", localPlayer, localPlayer, model)
                    dxControllerG()
                else
                    triggerEvent("addBox", localPlayer, "Você não está dentro de um veículo!", "warning")
                end

            elseif isCursorOnElement(x * 775, y * 191, x * 96, y * 24) then
                
                if slot[1].state == "ocupado" and paginaN == slot[1].p then
                    local model = slot[1].veh
                    triggerServerEvent("Yammy.removeVeh", localPlayer, localPlayer, model)
                    triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)

                    if slot[2].state == "ocupado" then
                        slot[1].nome = slot[2].nome
                        slot[1].chassi = slot[2].c
                        slot[1].state = "ocupado"
                        slot[1].veh = slot[2].veh


                        slot[2].state = "desocupado"
                        slot[2].chassi = ""
                        slot[2].nome = ""
                        slot[2].veh = 0
                    end

                    if slot[3].state == "ocupado" then
                        slot[2].nome = slot[3].nome
                        slot[2].chassi = slot[3].c
                        slot[2].state = "ocupado"
                        slot[2].veh = slot[3].veh

                        slot[3].state = "desocupado"
                        slot[3].chassi = ""
                        slot[3].nome = ""
                        slot[3].veh = 0
                    end

                    if slot[4].state == "ocupado" then
                        slot[3].nome = slot[4].nome
                        slot[3].chassi = slot[4].c
                        slot[3].state = "ocupado"
                        slot[3].veh = slot[4].veh

                        slot[4].state = "desocupado"
                        slot[4].chassi = ""
                        slot[4].nome = ""
                        slot[4].veh = 0
                    end

                    if slot[5].state == "ocupado" then
                        slot[4].nome = slot[5].nome
                        slot[4].chassi = slot[5].c
                        slot[4].state = "ocupado"
                        slot[4].veh = slot[5].veh

                        slot[5].state = "desocupado"
                        slot[5].chassi = ""
                        slot[5].nome = ""
                        slot[5].veh = 0
                    end

                    if slot[6].state == "ocupado" then
                        slot[5].nome = slot[6].nome
                        slot[5].chassi = slot[6].c
                        slot[5].state = "ocupado"
                        slot[5].veh = slot[6].veh

                        slot[6].state = "desocupado"
                        slot[6].chassi = " "
                        slot[6].nome = ""
                        slot[6].veh = 0
                    end
                    dxControllerG()
                    
                elseif slot[4].state == "ocupado" and paginaN == slot[4].p then
                    local model = slot[4].veh
                    triggerServerEvent("Yammy.removeVeh", localPlayer, localPlayer, model)
                    triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)

                    if slot[5].state == "ocupado" then
                        slot[4].nome = slot[5].nome
                        slot[4].state = "ocupado"
                        slot[4].veh = slot[5].veh
                        
                        slot[5].state = "desocupado"
                        slot[5].nome = ""
                        slot[5].veh = 0
                    end

                    if slot[6].state == "ocupado" then
                        slot[5].nome = slot[6].nome
                        slot[5].state = "ocupado"
                        slot[5].veh = slot[6].veh

                        slot[6].state = "desocupado"
                        slot[6].nome = ""
                        slot[6].veh = 0
                    end
                    dxControllerG()
                end
                
            elseif isCursorOnElement(x * 775, y * 323, x * 96, y * 24) then
                if slot[2].state == "ocupado" and paginaN == slot[2].p then
                    local model = slot[2].veh
                    triggerServerEvent("Yammy.removeVeh", localPlayer, localPlayer, model)
                    triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)

                    if slot[2].state == "ocupado" then
                        slot[2].state = "desocupado"
                        slot[2].nome = ""
                        slot[2].veh = 0
                    end

                    if slot[3].state == "ocupado" then
                        slot[2].nome = slot[3].nome
                        slot[2].state = "ocupado"
                        slot[2].veh = slot[3].veh

                        slot[3].state = "desocupado"
                        slot[3].nome = ""
                        slot[3].veh = 0
                    end

                    if slot[4].state == "ocupado" then
                        slot[3].nome = slot[4].nome
                        slot[3].state = "ocupado"
                        slot[3].veh = slot[4].veh

                        slot[4].state = "desocupado"
                        slot[4].nome = ""
                        slot[4].veh = 0
                    end

                    if slot[5].state == "ocupado" then
                        slot[4].nome = slot[5].nome
                        slot[4].state = "ocupado"
                        slot[4].veh = slot[5].veh

                        slot[5].state = "desocupado"
                        slot[5].nome = ""
                        slot[5].veh = 0
                    end

                    if slot[6].state == "ocupado" then
                        slot[5].nome = slot[6].nome
                        slot[5].state = "ocupado"
                        slot[5].veh = slot[6].veh

                        slot[6].state = "desocupado"
                        slot[6].nome = ""
                        slot[6].veh = 0
                    end
                    dxControllerG()

                elseif slot[5].state == "ocupado" and paginaN == slot[5].p then
                    local model = slot[5].veh
                    triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)
                    triggerServerEvent("Yammy.removeVeh", localPlayer, localPlayer, model)
                    
                    if slot[5].state == "ocupado" then
                        slot[5].state = "desocupado"
                        slot[5].nome = ""
                        slot[5].veh = 0
                    end
                    
                    if slot[6].state == "ocupado" then
                        slot[5].nome = slot[6].nome
                        slot[5].state = "ocupado"
                        slot[5].veh = slot[6].veh

                        slot[6].state = "desocupado"
                        slot[6].nome = ""
                        slot[6].veh = 0
                    end
                    dxControllerG()
                end
                
            elseif isCursorOnElement(x * 775, y * 460, x * 96, y * 24) then
                if slot[3].state == "ocupado" and paginaN == slot[3].p then
                    local model = slot[3].veh
                    triggerServerEvent("Yammy.removeVeh", localPlayer, localPlayer, model)
                    triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)
                    
                    if slot[3].state == "ocupado" then
                        slot[3].state = "desocupado"
                        slot[3].nome = ""
                        slot[3].veh = 0
                    end

                    if slot[4].state == "ocupado" then
                        slot[3].nome = slot[4].nome
                        slot[3].state = "ocupado"
                        slot[3].veh = slot[4].veh
                    end

                    if slot[5].state == "ocupado" then
                        slot[4].nome = slot[5].nome
                        slot[4].state = "ocupado"
                        slot[4].veh = slot[5].veh
                    end

                    if slot[6].state == "ocupado" then
                        slot[5].nome = slot[6].nome
                        slot[5].state = "ocupado"
                        slot[5].veh = slot[6].veh

                        slot[6].state = "desocupado"
                        slot[6].nome = ""
                        slot[6].veh = 0
                    end
                    dxControllerG()

                elseif slot[6].state == "ocupado" and paginaN == slot[6].p then
                    local model = slot[6].veh
                    triggerServerEvent("Yammy.removeVeh", localPlayer, localPlayer, model)
                    triggerServerEvent("Yammy.changeEventG", localPlayer, localPlayer)

                    slot[6].state = "desocupado"
                    slot[6].nome = ""
                    slot[6].veh = 0
                    dxControllerG()
                end
            end
        end
    end
end

function sairGaragem()
    if painelG == true then
        dxControllerG()
    end
end

function wheelPage(button, press)
    if painelG == true then
        if press then
            if button == "mouse_wheel_up" then
                if paginaN == 2 then
                    paginaN = 1
                end
            elseif button == "mouse_wheel_down" then
                if paginaN == 1 then
                    paginaN = 2
                end
            end
        end
    end
end

bindKey(Config["BIND"], "down", 
    function()
        triggerServerEvent("Yammy.bindLock", localPlayer, localPlayer)
    end
)

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><            RegisterEvents          ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

bindKey("backspace", "down", sairGaragem)

addEvent("Yammy.openGaragem", true)
addEvent("Yammy.passarGaragem", true)

addEventHandler("onClientKey", root, wheelPage)
addEventHandler("onClientClick", root, dxClickG)
addEventHandler("Yammy.passarGaragem", root, puxarVehG)
addEventHandler("Yammy.openGaragem", root, dxControllerG)