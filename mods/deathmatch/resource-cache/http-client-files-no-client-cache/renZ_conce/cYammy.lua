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

local fontBold = dxCreateFont("files/FONTs/Roboto-Bold.ttf", 18)
local fontBold2 = dxCreateFont("files/FONTs/Roboto-Bold.ttf", 32)
local fontBold3 = dxCreateFont("files/FONTs/Roboto-Bold.ttf", 22)
local fontMedium = dxCreateFont("files/FONTs/Roboto-Medium.ttf", 18)
local fontRegular = dxCreateFont("files/FONTs/Roboto-Regular.ttf", 18)

local index = 1

local dxveh = "menu"
local painel = false
local pagina = "menu"

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Desenhos              ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

function pegarEstoque(dados)
    if painel == true then
        if dxveh == "veiculo" then
            if dados then
                for i, v in ipairs(dados) do
                    if pagina == "carro" then
                        if dados[i].m == Config["VEICULOS"]["CARROS"][index].model then
                            stockChave = dados[i].s
                            return
                        end
                    elseif pagina == "moto" then
                        if  dados[i].m == Config["VEICULOS"]["MOTOS"][index].model then
                            stockChave = dados[i].s
                            return
                        end
                    elseif pagina == "caminhao" then
                        if  dados[i].m == Config["VEICULOS"]["CAMINHOES"][index].model then
                            stockChave = dados[i].s
                            return
                        end
                    elseif pagina == "barco" then
                        if  dados[i].m == Config["VEICULOS"]["BARCOS"][index].model then
                            stockChave = dados[i].s
                            return
                        end
                    end
                end
            end
        end
    end
end

if PREFERENCE == "qualidade" then
    txdImage = "files/IMGs/conceMenu.jpg"
elseif PREFERENCE == "desempenho" then
    txdImage = dxCreateTexture("files/IMGs/conceMenu.jpg", "dxt3", false, "clamp")
end

function dxPainel()
    local mx, my = getCursorPosition()
    local cx, cy = mx * screenW , my * screenH
    if painel == true then
        if pagina == "menu" then
            dxDrawImage(x * 0, y * 0, x * 1366, y * 768, txdImage, 0, 0, 0, tocolor(255, 255, 255, 255), false)
            dxDrawImage(x * 557, y * 651, x * 252, y * 102, "files/IMGs/logo.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
            
            if isCursorOnElement(x * 74, y * 146, x * 289, y * 474) then
                dxDrawText("Carros", x * cx - 30, y * cy - 30, x * 625, y * 326, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "left", "top", false, false, false, false, false)
            
            elseif isCursorOnElement(x * 382, y * 146, x * 289, y * 474) then
                dxDrawText("Motos", x * cx - 30, y * cy - 30, x * 625, y * 326, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "left", "top", false, false, false, false, false)

            elseif isCursorOnElement(x * 692, y * 146, x * 289, y * 474) then
                dxDrawText("Caminhões", x * cx - 60, y * cy - 30, x * 625, y * 326, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "left", "top", false, false, false, false, false)
            
            elseif isCursorOnElement(x * 1002, y * 146, x * 289, y * 474) then
                dxDrawText("Barcos", x * cx - 60, y * cy - 30, x * 625, y * 326, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "left", "top", false, false, false, false, false)
            end
        elseif dxveh == "veiculo" then
            dxDrawImage(x * 0, y * 0, x * 1366, y * 768, "files/IMGs/conceCarro.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
            if pagina == "carro" then
                dxDrawText("CARROS", x * 62, y * 172, x * 353, y * 328, tocolor(0, 0, 0, 50), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText("CARROS", x * 64, y * 165, x * 353, y * 328, tocolor(255, 255, 255, 255), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(Config["VEICULOS"]["CARROS"][index].nome), x * 62, y * 257, x * 281, y * 385, tocolor(0, 0, 0, 50), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(Config["VEICULOS"]["CARROS"][index].nome), x * 64, y * 250, x * 281, y * 385, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)

                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["CARROS"][index].valor)..",00"), x * 135, y * 292, x * 352, y * 427, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["CARROS"][index].valor)..",00"), x * 137, y * 285, x * 352, y * 427, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(stockChave), x * 134, y * 372, x * 353, y * 514, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(stockChave), x * 136, y * 365, x * 353, y * 514, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
            
            elseif pagina == "moto" then
                dxDrawText("MOTOS", x * 62, y * 172, x * 353, y * 328, tocolor(0, 0, 0, 50), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText("MOTOS", x * 64, y * 165, x * 353, y * 328, tocolor(255, 255, 255, 255), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(Config["VEICULOS"]["MOTOS"][index].nome), x * 62, y * 257, x * 281, y * 385, tocolor(0, 0, 0, 50), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(Config["VEICULOS"]["MOTOS"][index].nome), x * 64, y * 250, x * 281, y * 385, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)

                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["MOTOS"][index].valor)..",00"), x * 135, y * 292, x * 352, y * 427, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["MOTOS"][index].valor)..",00"), x * 137, y * 285, x * 352, y * 427, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(stockChave), x * 134, y * 372, x * 353, y * 514, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(stockChave), x * 136, y * 365, x * 353, y * 514, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)

            elseif pagina == "caminhao" then
                dxDrawText("CAMINHOES", x * 62, y * 172, x * 353, y * 328, tocolor(0, 0, 0, 50), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText("CAMINHOES", x * 64, y * 165, x * 353, y * 328, tocolor(255, 255, 255, 255), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(Config["VEICULOS"]["CAMINHOES"][index].nome), x * 62, y * 257, x * 281, y * 385, tocolor(0, 0, 0, 50), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(Config["VEICULOS"]["CAMINHOES"][index].nome), x * 64, y * 250, x * 281, y * 385, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)

                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["CAMINHOES"][index].valor)..",00"), x * 135, y * 292, x * 352, y * 427, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["CAMINHOES"][index].valor)..",00"), x * 137, y * 285, x * 352, y * 427, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(stockChave), x * 134, y * 372, x * 353, y * 514, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(stockChave), x * 136, y * 365, x * 353, y * 514, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)

            elseif pagina == "barco" then
                dxDrawText("BARCOS", x * 62, y * 172, x * 353, y * 328, tocolor(0, 0, 0, 50), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText("BARCOS", x * 64, y * 165, x * 353, y * 328, tocolor(255, 255, 255, 255), x * 1.00, fontBold2, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(Config["VEICULOS"]["BARCOS"][index].nome), x * 62, y * 257, x * 281, y * 385, tocolor(0, 0, 0, 50), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(Config["VEICULOS"]["BARCOS"][index].nome), x * 64, y * 250, x * 281, y * 385, tocolor(255, 255, 255, 255), x * 1.00, fontBold, "center", "center", false, false, false, false, false, -10.58)

                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["BARCOS"][index].valor)..",00"), x * 135, y * 292, x * 352, y * 427, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(formatNumber(Config["VEICULOS"]["BARCOS"][index].valor)..",00"), x * 137, y * 285, x * 352, y * 427, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                
                dxDrawText(tostring(stockChave), x * 134, y * 372, x * 353, y * 514, tocolor(0, 0, 0, 50), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
                dxDrawText(tostring(stockChave), x * 136, y * 365, x * 353, y * 514, tocolor(255, 255, 255, 255), x * 1.00, fontBold3, "center", "center", false, false, false, false, false, -10.58)
            end
        end
    end
end

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Códigos               ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

function dxController()
    if painel == false then
        addEventHandler("onClientRender", root, dxPainel)
        setElementFrozen(localPlayer, true)
        showCursor(true)
        showChat(false)
        pagina = "menu"
        dxveh = "menu"
        painel = true
        index = 1
    else
        if isElement(carro) then
            destroyElement(carro)
        end

        removeEventHandler("onClientRender", root, dxPainel)
        setElementFrozen(localPlayer, false)
        setCameraTarget(localPlayer)
        showCursor(false)
        showChat(true)
        painel = false
    end
end

function dxClick(_, state)
    if painel == true then 
        if state == "down" then
            if pagina == "menu" then
                if isCursorOnElement(x * 74, y * 146, x * 289, y * 474) then
                    carro = createVehicle(Config["VEICULOS"]["CARROS"][index].model, -2235.406, -1743.622, 480.261 + 0.30)
                    setCameraMatrix(-2243.500, -1738.047, 482.533, -2236.814, -1742.324, 480.836)
                    setVehicleColor(carro, 255, 255, 255, 255, 255, 255, 255, 255, 255)
                    triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
                    setVehicleDamageProof(carro, true)
                    setElementDimension(carro, 0)
				    setElementFrozen(carro, true)
                    setElementInterior(carro, 0)
                    dxveh = "veiculo"
                    pagina = "carro"
                
                elseif isCursorOnElement(x * 382, y * 146, x * 289, y * 474) then
                    carro = createVehicle(Config["VEICULOS"]["MOTOS"][index].model, -2235.406, -1743.622, 480.261)
                    setCameraMatrix(-2240.577, -1738.047, 482.533, -2236.814, -1742.324, 480.836)
                    setVehicleColor(carro, 255, 255, 255, 255, 255, 255, 255, 255, 255)
                    triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
                    setVehicleDamageProof(carro, true)
                    setElementDimension(carro, 0)
				    setElementFrozen(carro, true)
                    setElementInterior(carro, 0)
                    dxveh = "veiculo"
                    pagina = "moto"
                
                elseif isCursorOnElement(x * 692, y * 146, x * 289, y * 474) then
                    carro = createVehicle(Config["VEICULOS"]["CAMINHOES"][index].model, -1135.783, -336.216, 14.921)
                    setCameraMatrix(-1150.688, -336.384, 16.485, -1138.042, -335.900, 14.148)
                    setVehicleColor(carro, 255, 255, 255, 255, 255, 255, 255, 255, 255)
                    triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
                    setVehicleDamageProof(carro, true)
                    setElementDimension(carro, 0)
				    setElementFrozen(carro, true)
                    setElementInterior(carro, 0)
                    pagina = "caminhao"
                    dxveh = "veiculo"
                
                elseif isCursorOnElement(x * 1002, y * 146, x * 289, y * 474) then
                    carro = createVehicle(Config["VEICULOS"]["BARCOS"][index].model, -1271.712, 379.219, 3.349)
                    setCameraMatrix(-1247.31, 390.034, 10.332, -1263.965, 383.042, 5.627)
                    setVehicleColor(carro, 255, 255, 255, 255, 255, 255, 255, 255, 255)
                    triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
                    setVehicleDamageProof(carro, true)
                    setElementDimension(carro, 0)
				    setElementFrozen(carro, true)
                    setElementInterior(carro, 0)
                    dxveh = "veiculo"
                    pagina = "barco"
                end
            elseif dxveh == "veiculo" then
                if isCursorOnElement(x * 1108, y * 347, x * 66, y * 33) then
                    vehicleColor = setVehicleColor(carro, 114, 181, 164, 114, 181, 164, 114, 181, 164) --
                elseif isCursorOnElement(x * 1177, y * 335, x * 66, y * 33) then
                    vehicleColor = setVehicleColor(carro, 89, 87, 87, 89, 87, 87, 89, 87, 87) --
                elseif isCursorOnElement(x * 1247, y * 320, x * 66, y * 33) then
                    vehicleColor = setVehicleColor(carro, 242, 206, 171, 242, 206, 171, 242, 206, 171) --
                elseif isCursorOnElement(x * 1107, y * 398, x * 65, y * 35) then
                    vehicleColor = setVehicleColor(carro, 241, 94, 94, 241, 94, 94, 241, 94, 94) --
                elseif isCursorOnElement(x * 1177, y * 382, x * 65, y * 35) then
                    vehicleColor = setVehicleColor(carro, 247, 154, 135, 247, 154, 135, 247, 154, 135) --
                elseif isCursorOnElement(x * 1247, y * 369, x * 66, y * 33) then
                    vehicleColor = setVehicleColor(carro, 30, 157, 58, 30, 157, 58, 30, 157, 58) --
                elseif isCursorOnElement(x * 1108, y * 434, x * 65, y * 35) then
                    vehicleColor = setVehicleColor(carro, 53, 40, 107, 53, 40, 107, 53, 40, 107) --
                elseif isCursorOnElement(x * 1177, y * 434, x * 65, y * 35) then
                    vehicleColor = setVehicleColor(carro, 131, 19, 11, 131, 19, 11, 131, 19, 11) --
                elseif isCursorOnElement(x * 1247, y * 418, x * 66, y * 33) then
                    vehicleColor = setVehicleColor(carro, 255, 255, 255, 255, 255, 255, 255, 255, 255) --
                end
            end
        end
    end
end

function backConce()
    if painel == true then
        if pagina == "menu" then
            dxController()
        elseif pagina == "carro" then
            destroyElement(carro)
            pagina = "menu"
            dxveh = "menu"
            carro = nil
            index = 1
        elseif pagina == "moto" then
            destroyElement(carro)
            pagina = "menu"
            dxveh = "menu"
            carro = nil
            index = 1
        elseif pagina == "caminhao" then
            destroyElement(carro)
            pagina = "menu"
            dxveh = "menu"
            carro = nil
            index = 1
        elseif pagina == "barco" then
            destroyElement(carro)
            pagina = "menu"
            dxveh = "menu"
            carro = nil
            index = 1
        end
    end
end

function moveConceLeft()
    if painel == true then
        if pagina == "carro" then
            if index >= #Config["VEICULOS"]["CARROS"] then
                index = 1
            else
                index = index + 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["CARROS"][index].model, -2235.406, -1743.622, 480.261)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)

        elseif pagina == "moto" then
            if index >= #Config["VEICULOS"]["MOTOS"] then
                index = 1
            else
                index = index + 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["MOTOS"][index].model, -2235.406, -1743.622, 480.261)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)

        elseif pagina == "caminhao" then
            if index >= #Config["VEICULOS"]["CAMINHOES"] then
                index = 1
            else
                index = index + 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["CAMINHOES"][index].model, -1135.783, -336.216, 14.921)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)

        elseif pagina == "barco" then
            if index >= #Config["VEICULOS"]["BARCOS"] then
                index = 1
            else
                index = index + 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["BARCOS"][index].model, -1271.712, 379.219, 3.349)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)
        end
    end
end

function moveConceRight()
    if painel == true then
        if pagina == "carro" then
            if index == 1 then
                index = #Config["VEICULOS"]["CARROS"]
            else
                index = index - 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["CARROS"][index].model, -2235.406, -1743.622, 480.261)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)

        elseif pagina == "moto" then
            if index == 1 then
                index = #Config["VEICULOS"]["MOTOS"]
            else
                index = index - 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["MOTOS"][index].model, -2235.406, -1743.622, 480.261)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)

        elseif pagina == "caminhao" then
            if index == 1 then
                index = #Config["VEICULOS"]["CAMINHOES"]
            else
                index = index - 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["CAMINHOES"][index].model, -1135.783, -336.216, 14.921)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)

        elseif pagina == "barco" then
            if index == 1 then
                index = #Config["VEICULOS"]["BARCOS"]
            else
                index = index - 1
            end

            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro)

            destroyElement(carro)
            carro = createVehicle(Config["VEICULOS"]["BARCOS"][index].model, -1271.712, 379.219, 3.349)
            triggerServerEvent("Yammy.changeEvent", localPlayer, localPlayer)
            setVehicleColor(carro, r1, g1, b1, r2, g2, b2, r3, g3, b3)
            setElementDimension(carro, 0)
            setElementInterior(carro, 0)
        end
    end
end

function moveConceUp()
    if painel == true then
        if dxveh == "veiculo" then
            local rx, ry, rz = getElementRotation(carro)
            setElementRotation(carro, rx, ry, rz + 8)
        end
    end
end

function moveConceDown()
    if painel == true then
        if dxveh == "veiculo" then
            local rx, ry, rz = getElementRotation(carro)
            setElementRotation(carro, rx, ry, rz - 8)
        end
    end
end

function enterConceBuy()
    if painel == true then
        if dxveh == "veiculo" then
            local r1, g1, b1, r2, g2, b2, r3, g3, b3 = getVehicleColor(carro, true)
            local color = {r1, g1, b1, r2, g2, b2, r3, g3, b3}
            if pagina == "carro" then
                local type = "carro"
                triggerServerEvent("Yammy.vehEscolhido", localPlayer, index, type, color)
                dxController()
            elseif pagina == "moto" then
                local type = "moto"
                triggerServerEvent("Yammy.vehEscolhido", localPlayer, index, type, color)
                dxController()
            elseif pagina == "caminhao" then
                local type = "caminhao"
                triggerServerEvent("Yammy.vehEscolhido", localPlayer, index, type, color)
                dxController()
            elseif pagina == "barco" then
                local type = "barco"
                triggerServerEvent("Yammy.vehEscolhido", localPlayer, index, type, color)
                dxController()
            end
        end
    end
end

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><            RegisterEvents          ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

bindKey("enter", "down", enterConceBuy)
bindKey("backspace", "down", backConce)
bindKey("arrow_u", "both", moveConceUp)
bindKey("arrow_l", "down", moveConceLeft)
bindKey("arrow_d", "both", moveConceDown)
bindKey("arrow_r", "down", moveConceRight)

addEvent("Yammy.pegarDados", true)
addEvent("Yammy.openConcessionaria", true)

addEventHandler("onClientClick", root, dxClick)
addEventHandler("Yammy.pegarDados", root, pegarEstoque)
addEventHandler("Yammy.openConcessionaria", root, dxController)