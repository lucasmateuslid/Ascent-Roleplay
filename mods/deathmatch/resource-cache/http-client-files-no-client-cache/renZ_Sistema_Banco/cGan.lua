--[[
         ██████╗  █████╗ ███╗   ██╗ █████╗ ███╗   ██╗    ██████╗ ██████╗  █████╗ 
        ██╔════╝ ██╔══██╗████╗  ██║██╔══██╗████╗  ██║    ╚════██╗╚════██╗██╔══██╗
        ██║  ███╗███████║██╔██╗ ██║███████║██╔██╗ ██║     █████╔╝ █████╔╝╚██████║
        ██║   ██║██╔══██║██║╚██╗██║██╔══██║██║╚██╗██║    ██╔═══╝ ██╔═══╝  ╚═══██║
        ╚██████╔╝██║  ██║██║ ╚████║██║  ██║██║ ╚████║    ███████╗███████╗ █████╔╝
         ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝╚═╝  ╚═══╝    ╚══════╝╚══════╝ ╚════╝ 
 Banking System 2.0 - Data de criação: 12/10/2021 - Não venda mods dropados é falta de dignidade.

                               By Ganan229 & Yammy_
                              Discord: Ganan229#0833
              Download de mais mods como este: https://discord.gg/GW3D73EKeQ

]]

local screenW, screenH = guiGetScreenSize()
local x, y = (screenW/1366), (screenH/768)


local medium = dxCreateFont("files/FONTs/font_medium.ttf", 8)
local medium2 = dxCreateFont("files/FONTs/font_medium.ttf", 10)
local medium3 = dxCreateFont("files/FONTs/font_medium.ttf", 9)
local montserrat = dxCreateFont("files/FONTs/font_montserrat.ttf", 15)
local montserratNor = dxCreateFont("files/FONTs/font_montserrat.ttf", 10)
local montserrat2 = dxCreateFont("files/FONTs/font_montserrat.ttf", 13)



--[[
    ><><><><><><><><><><><><><><><><><><><><
	><     Variáveis para os Paineís      ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

local keyTable = {
    "mouse2", "mouse3", "mouse4", "mouse5", "mouse_wheel_up", "mouse_wheel_down", "arrow_l", "arrow_u",
    "arrow_r", "arrow_d", "a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", 
    "v", "w", "x", "y", "z", "num_0", "num_1", "num_2", "num_3", "num_4", "num_5", "num_6", "num_7", "num_8", "num_9", "num_mul", "num_add", 
    "num_sep", "num_sub", "num_div", "num_dec", "num_enter", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12", "escape", 
    "tab", "lalt", "ralt", "enter", "space", "pgup", "pgdn", "end", "home", "insert", "delete", "lshift", "rshift", "lctrl", "rctrl", "[", "]", "pause", "capslock", "scroll", ";", ",", "-", ".", "/", "#", "\\", "="
}

local transferir = createElement("Yammy.bankSystem")
local depositar = createElement("Yammy.bankSystem")
local sacar = createElement("Yammy.bankSystem")
local pagar = createElement("Yammy.bankSystem")
local id = createElement("Yammy.bankSystem")

window = "menu"
painel = false


local extractBank = {
    {header = "", body = "", x = 305, y = 457, w = 922, h = 476, s = "desocupado"},
    {header = "", body = "", x = 305, y = 482, w = 922, h = 501, s = "desocupado"},
    {header = "", body = "", x = 305, y = 506, w = 922, h = 525, s = "desocupado"},
    {header = "", body = "", x = 305, y = 531, w = 922, h = 550, s = "desocupado"},
}



function pullExtractToServer(dados)
    if dados then
        for i = 1, #dados do
            if dados[i].d and dados[i].m then
                if extractBank[1].s == "desocupado" and extractBank[1].header == "" and extractBank[1].body == "" then
                    extractBank[1].header = dados[i].d
                    extractBank[1].body = dados[i].m
                    extractBank[1].s = "ocupado"
                    return false

                elseif extractBank[2].s == "desocupado" and extractBank[2].header == "" and extractBank[2].body == "" then
                    extractBank[2].header = extractBank[1].header
                    extractBank[2].body = extractBank[1].body
                    extractBank[2].s = "ocupado"

                    extractBank[1].header = dados[i].d
                    extractBank[1].body = dados[i].m
                    extractBank[1].s = "ocupado"
                    return false

                elseif extractBank[3].s == "desocupado" and extractBank[3].header == "" and extractBank[3].body == "" then
                    extractBank[3].header = extractBank[2].header
                    extractBank[3].body = extractBank[2].body
                    extractBank[3].s = "ocupado"

                    extractBank[2].header = extractBank[1].header
                    extractBank[2].body = extractBank[1].body
                    extractBank[2].s = "ocupado"

                    extractBank[1].header = dados[i].d
                    extractBank[1].body = dados[i].m
                    extractBank[1].s = "ocupado"
                    return false

                elseif extractBank[4].s == "desocupado" and extractBank[4].header == "" and extractBank[4].body == "" then
                    extractBank[4].header = extractBank[3].header
                    extractBank[4].body = extractBank[3].body
                    extractBank[4].s = "ocupado"

                    extractBank[3].header = extractBank[2].header
                    extractBank[3].body = extractBank[2].body
                    extractBank[3].s = "ocupado"

                    extractBank[2].header = extractBank[1].header
                    extractBank[2].body = extractBank[1].body
                    extractBank[2].s = "ocupado"

                    extractBank[1].header = dados[i].d
                    extractBank[1].body = dados[i].m
                    extractBank[1].s = "ocupado"
                    return false
                end
                
                if extractBank[4].s == "ocupado" and extractBank[4].header ~= "" and extractBank[4].body ~= "" then
                    extractBank[4].header = extractBank[3].header
                    extractBank[4].body = extractBank[3].body
                    extractBank[4].s = "ocupado"

                    extractBank[3].header = extractBank[2].header
                    extractBank[3].body = extractBank[2].body
                    extractBank[3].s = "ocupado"
                    
                    extractBank[2].header = extractBank[1].header
                    extractBank[2].body = extractBank[1].body
                    extractBank[2].s = "ocupado"

                    extractBank[1].header = dados[i].d
                    extractBank[1].body = dados[i].m
                    extractBank[1].s = "ocupado"
                    return false
                end
            end
        end
    end
end
    


--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Interface             ><
    ><><><><><><><><><><><><><><><><><><><><
--]]


function dxPainel()
    if painel == true then
        local dados = getElementData(localPlayer, "Yammy.bankDados")
        local Name = getPlayerName(localPlayer)  
        local IDPlayer = getElementData(getLocalPlayer(), "ID") or "N/A"
        local money = string.format(getPlayerMoney(getLocalPlayer()))
        local dados = getElementData(localPlayer, "Yammy.bankDados")

        local satu = interpolateBetween(0, 0, 0, 255, 0, 0, (getTickCount() - tickC)/1100, "Linear")
        local satu2 = interpolateBetween(0, 0, 0, 99, 0, 0, (getTickCount() - tickC)/1100, "Linear")

        dxDrawImage(x*231, y*139, x*899, y*491, "files/IMGs/fundo.png", 0, 0, 0, tocolor(255, 255, 255, satu), false)
        dxDrawImage(x*245, y*149, x*747, y*191, "files/IMGs/wallpaper.png", 0, 0, 0, tocolor(14, 88, 130, satu), false)
        dxDrawRectangle(x*292, y*446, x*643, y*143, tocolor(38,38,38, satu), false)
        dxDrawRectangle(x*1027, y*216, x*52, y*3, tocolor(33, 33, 33, satu), false)
        dxDrawRectangle(x*907, y*401, x*52, y*3, tocolor(33, 33, 33, satu), false)
        dxDrawRectangle(x*286, y*258, x*198, y*30, tocolor(13, 108, 181, satu), false)  -- DEPOSITAR 100
        dxDrawRectangle(x*286, y*293, x*198, y*30, tocolor(13, 108, 181, satu), false)  -- DEPOSITAR 1000
        dxDrawRectangle(x*286, y*328, x*198, y*30, tocolor(13, 108, 181, satu), false)  -- DEPOSITAR 10000
        dxDrawRectangle(x*488, y*258, x*198, y*30, tocolor(13, 108, 181, satu), false)  -- SACAR 100
        dxDrawRectangle(x*488, y*293, x*198, y*30, tocolor(13, 108, 181, satu), false)  -- SACAR 1000
        dxDrawRectangle(x*488, y*328, x*198, y*30, tocolor(13, 108, 181, satu), false)  -- SACAR 10000
        dxDrawText("Depositar $100", x*334, y*267, x*438, y*279, tocolor(255, 255, 255, 255), x*1.00, medium, "center", "top", false, false, false, false, false)
        dxDrawText("Depositar $1000", x*334, y*301, x*438, y*313, tocolor(255, 255, 255, 255), x*1.00, medium, "center", "top", false, false, false, false, false)
        dxDrawText("Depositar $10000", x*334, y*335, x*438, y*347, tocolor(255, 255, 255, 255), x*1.00, medium, "center", "top", false, false, false, false, false)
        dxDrawText("Sacar $10000", x*548, y*335, x*630, y*347, tocolor(255, 255, 255, 255), x*1.00, medium, "center", "top", false, false, false, false, false)
        dxDrawText("Sacar $1000", x*548, y*301, x*630, y*313, tocolor(255, 255, 255, 255), x*1.00, medium, "center", "top", false, false, false, false, false)
        dxDrawText("Sacar $100", x*548, y*267, x*630, y*279, tocolor(255, 255, 255, 255), x*1.00, medium, "center", "top", false, false, false, false, false)
        dxDrawImage(x*676, y*243, x*298, y*131, "files/IMGs/six.png", 0, 0, 0, tocolor(13, 108, 181, satu), false)
        dxDrawText("Olá,", x*278, y*173, x*318, y*201, tocolor(255, 255, 255, satu), 1.00, montserrat, "left", "top", false, false, false, false, false)
        dxDrawText(""..Name.." - ( "..IDPlayer.." )", x*278, y*201, x*758, y*216, tocolor(255, 255, 255, satu), 1.00, medium, "left", "top", false, false, false, false, false)
        dxDrawText("Saldo Bancario", x*700, y*262, x*796, y*277, tocolor(255, 255, 255, satu), 1.00, medium, "left", "top", false, false, false, false, false)
        dxDrawText("Saldo na carteira", x*701, y*315, x*806, y*330, tocolor(255, 255, 255, satu), 1.00, medium, "left", "top", false, false, false, false, false)
        dxDrawText("R$ "..(formatNumber(dados["AMOUNT"]) or 0).."", x*701, y*277, x*959, y*305, tocolor(255, 255, 255, 255), 1.00, montserrat2, "left", "top", false, false, false, false, false)
        dxDrawText("R$ "..money.."", x*701, y*330, x*959, y*358, tocolor(255, 255, 255, satu), 1.00, montserratNor, "left", "top", false, false, false, false, false)
        dxDrawText("Ultimos extratos", x*278, y*410, x*407, y*438, tocolor(255, 255, 255, satu), 1.00, montserrat2, "left", "top", false, false, false, false, false)


        if extractBank[1].s == "ocupado" then
                dxDrawText(extractBank[1].header.." - "..extractBank[1].body, x * extractBank[1].x, y * extractBank[1].y, x * extractBank[1].w, y * extractBank[1].h, tocolor(255, 255, 255, 255), x*0.9, medium2, "left", "top", false, false, false, false, false)
            end

            if extractBank[2].s == "ocupado" then
                dxDrawText(extractBank[2].header.." - "..extractBank[2].body, x * extractBank[2].x, y * extractBank[2].y, x * extractBank[2].w, y * extractBank[2].h, tocolor(255, 255, 255, 255), x*0.9, medium2, "left", "top", false, false, false, false, false)
            end

            if extractBank[3].s == "ocupado" then
                dxDrawText(extractBank[3].header.." - "..extractBank[3].body, x * extractBank[3].x, y * extractBank[3].y, x * extractBank[3].w, y * extractBank[3].h, tocolor(255, 255, 255, 255), x*0.9, medium2, "left", "top", false, false, false, false, false)
            end

            if extractBank[4].s == "ocupado" then
                dxDrawText(extractBank[4].header.." - "..extractBank[4].body, x * extractBank[4].x, y * extractBank[4].y, x * extractBank[4].w, y * extractBank[4].h, tocolor(255, 255, 255, 255), x*0.9, medium2, "left", "top", false, false, false, false, false)
            end


         if Ms(x*1029, y*233, x*46, y*44) then
            dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
            dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
          else
            dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
              dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(254, 254, 254, satu), false)
            end
        if Ms(x*1029, y*352, x*46, y*44) then
            dxDrawImage(x*1029, y*352, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
               dxDrawImage(x*1042, y*362, x*20, y*20, "files/IMGs/depositar.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
            else
                dxDrawImage(x*1029, y*352, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
               dxDrawImage(x*1042, y*362, x*20, y*20, "files/IMGs/depositar.png", 0, 0, 0, tocolor(254, 254, 254, satu2), false)
            end
        if Ms(x*1029, y*293, x*46, y*44) then
            dxDrawImage(x*1029, y*293, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
               dxDrawImage(x*1042, y*304, x*20, y*20, "files/IMGs/sacar.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
            else
                dxDrawImage(x*1029, y*293, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
              dxDrawImage(x*1042, y*304, x*20, y*20, "files/IMGs/sacar.png", 0, 0, 0, tocolor(254, 254, 254, satu2), false) 
            end
        if Ms(x*1029, y*471, x*46, y*44) then
              dxDrawImage(x*1029, y*471, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
               dxDrawImage(x*1042, y*481, x*20, y*20, "files/IMGs/multar.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
            else
                dxDrawImage(x*1029, y*471, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
               dxDrawImage(x*1042, y*481, x*20, y*20, "files/IMGs/multar.png", 0, 0, 0, tocolor(254, 254, 254, satu2), false) 
            end
        if Ms(x*1029, y*411, x*46, y*44) then
               dxDrawImage(x*1029, y*411, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
               dxDrawImage(x*1042, y*423, x*20, y*20, "files/IMGs/ciclo.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
            else
                dxDrawImage(x*1029, y*411, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
               dxDrawImage(x*1042, y*423, x*20, y*20, "files/IMGs/ciclo.png", 0, 0, 0, tocolor(254, 254, 254, satu2), false) 
            end
        if Ms(x*1035, y*169, x*36, y*33) then
               dxDrawImage(x*1035, y*169, x*36, y*33, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
               dxDrawImage(x*1043, y*175, x*20, y*20, "files/IMGs/exit.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
            else
               dxDrawImage(x*1035, y*169, x*36, y*33, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
               dxDrawImage(x*1043, y*175, x*20, y*20, "files/IMGs/exit.png", 0, 0, 0, tocolor(255, 255, 255, satu2), false)
            end

        if window == "pagar" then
            if Ms(x*1029, y*233, x*46, y*44) then
                dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(254, 254, 254, 99), false)
                end
                if Ms(x*1029, y*471, x*46, y*44) then
                dxDrawImage(x*1029, y*471, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                dxDrawImage(x*1042, y*481, x*20, y*20, "files/IMGs/multar.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                dxDrawImage(x*1029, y*471, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                dxDrawImage(x*1042, y*481, x*20, y*20, "files/IMGs/multar.png", 0, 0, 0, tocolor(254, 254, 254, 255), false) 
                end
                dxDrawImage(x*201, y*136, x*932, y*490, "files/IMGs/six.png", 0, 0, 0, tocolor(0, 0, 0, 130), false)
                dxDrawImage(x*399, y*294, x*470, y*184, "files/IMGs/six.png", 0, 0, 0, tocolor(47, 47, 47, 255), false)
                dxDrawRectangle(x*427, y*360, x*421, y*62, tocolor(36, 36, 36, 190), false)
                dxDrawRectangle(x*427, y*311, x*421, y*39, tocolor(36, 36, 36, 255), false)
                dxDrawRectangle(x*738, y*435, x*110, y*28, (isCursorOnElement(x*738, y*435, x*110, y*28) and tocolor(92, 241, 80, 255) or tocolor(13, 92, 7, 255)), false)  -- BOTÃO REALIZAR TRANSFERENCIA
                dxDrawRectangle(x*618, y*435, x*110, y*28, (isCursorOnElement(x*618, y*435, x*110, y*28) and tocolor(254, 71, 71, 255) or tocolor(79, 79, 79, 255)), false)  -- BOTAO VOLTAR
                dxDrawText("Voltar", x*656, y*444, x*696, y*453, (isCursorOnElement(x*618, y*435, x*110, y*28) and tocolor(255, 255, 255, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "center", "center", false, false, false, false, false)
                dxDrawText("Pagar", x*762, y*440, x*823, y*456, (isCursorOnElement(x*738, y*435, x*110, y*28) and tocolor(0, 0, 0, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "center", "center", false, false, false, false, false)
                dxDrawText("R$ "..(formatNumber(dados["PENALLY"]) or 0)..",00", x*322, y*378, x*968, y*286, tocolor(255, 255, 255, 255), x*1.0, montserratNor, "center", "center", false, false, false, false, false)
                dxDrawText("Multas Pendentes", x*605, y*299, x*669, y*228, tocolor(255, 255, 255, 255), x*0.8, medium3, "left", "top", false, false, false, false, false)   
                dxDrawEditBox("DIGITE A QUANTIDADE", x*542, y*373, x*218, y*35, false, 10, pagar)

            elseif window == "sacar" then
                if Ms(x*1029, y*233, x*46, y*44) then
                   dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                   dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                   dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                   dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(254, 254, 254, 99), false)
               end
               if Ms(x*1029, y*293, x*46, y*44) then
                    dxDrawImage(x*1029, y*293, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                    dxDrawImage(x*1042, y*304, x*20, y*20, "files/IMGs/sacar.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                    dxDrawImage(x*1029, y*293, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                    dxDrawImage(x*1042, y*304, x*20, y*20, "files/IMGs/sacar.png", 0, 0, 0, tocolor(254, 254, 254, 255), false) 
                end
                dxDrawImage(x*201, y*136, x*932, y*490, "files/IMGs/six.png", 0, 0, 0, tocolor(0, 0, 0, 130), false)
                dxDrawImage(x*399, y*294, x*470, y*162, "files/IMGs/six.png", 0, 0, 0, tocolor(47, 47, 47, 255), false)
                dxDrawRectangle(x*428, y*318, x*421, y*64, tocolor(36, 36, 36, 255), false)
                dxDrawRectangle(x*739, y*405, x*110, y*28, (isCursorOnElement(x*739, y*405, x*110, y*28) and tocolor(92, 241, 80, 255) or tocolor(13, 92, 7, 255)), false)  -- BOTÃO REALIZAR SAQUE
                dxDrawRectangle(x*619, y*405, x*110, y*28, (isCursorOnElement(x*619, y*405, x*110, y*28) and tocolor(254, 71, 71, 255) or tocolor(79, 79, 79, 255)), false)  -- BOTAO VOLTAR
                dxDrawEditBox("DIGITE A QUANTIDADE", x*535, y*332, x*218, y*37, false, 8, sacar)
                dxDrawText("Voltar", x*655, y*411, x*690, y*427, (isCursorOnElement(x*619, y*405, x*110, y*28) and tocolor(255, 255, 255, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "left", "top", false, false, false, false, false)
                dxDrawText("Sacar", x*774, y*411, x*825, y*427, (isCursorOnElement(x*739, y*405, x*110, y*28) and tocolor(0, 0, 0, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "left", "top", false, false, false, false, false)
            elseif window == "transf" then
                if Ms(x*1029, y*233, x*46, y*44) then
                   dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                   dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                   dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                   dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(254, 254, 254, 99), false)
               end
               if Ms(x*1029, y*411, x*46, y*44) then
                    dxDrawImage(x*1029, y*411, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                    dxDrawImage(x*1042, y*423, x*20, y*20, "files/IMGs/ciclo.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                    dxDrawImage(x*1029, y*411, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                    dxDrawImage(x*1042, y*423, x*20, y*20, "files/IMGs/ciclo.png", 0, 0, 0, tocolor(254, 254, 254, 255), false) 
                end
                dxDrawImage(x*201, y*136, x*932, y*490, "files/IMGs/six.png", 0, 0, 0, tocolor(0, 0, 0, 130), false)
                dxDrawImage(x*399, y*294, x*470, y*184, "files/IMGs/six.png", 0, 0, 0, tocolor(47, 47, 47, 255), false)
                dxDrawRectangle(x*427, y*360, x*421, y*62, tocolor(36, 36, 36, 190), false)
                dxDrawRectangle(x*427, y*311, x*421, y*39, tocolor(36, 36, 36, 255), false)
                dxDrawRectangle(x*738, y*435, x*110, y*28, (isCursorOnElement(x*738, y*435, x*110, y*28) and tocolor(92, 241, 80, 255) or tocolor(13, 92, 7, 255)), false)  -- BOTÃO REALIZAR TRANSFERENCIA
                dxDrawRectangle(x*618, y*435, x*110, y*28, (isCursorOnElement(x*618, y*435, x*110, y*28) and tocolor(254, 71, 71, 255) or tocolor(79, 79, 79, 255)), false)  -- BOTAO VOLTAR
                dxDrawEditBox("DIGITE A CONTA", x*545, y*313, x*218, y*37, false, 12, id)
                dxDrawEditBox("DIGITE A QUANTIDADE", x*545, y*373, x*218, y*37, false, 8, transferir)  
                dxDrawText("Voltar", x*656, y*444, x*696, y*453, (isCursorOnElement(x*618, y*435, x*110, y*28) and tocolor(255, 255, 255, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "center", "center", false, false, false, false, false)
                dxDrawText("Transferir", x*762, y*440, x*823, y*456, (isCursorOnElement(x*738, y*435, x*110, y*28) and tocolor(0, 0, 0, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "center", "center", false, false, false, false, false)

            elseif window == "depositar" then
                if Ms(x*1029, y*233, x*46, y*44) then
                   dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                   dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                   dxDrawImage(x*1029, y*233, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                   dxDrawImage(x*1042, y*244, x*20, y*20, "files/IMGs/home.png", 0, 0, 0, tocolor(254, 254, 254, 99), false)
               end
               if Ms(x*1029, y*352, x*46, y*44) then
                    dxDrawImage(x*1029, y*352, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
                    dxDrawImage(x*1042, y*362, x*20, y*20, "files/IMGs/depositar.png", 0, 0, 0, tocolor(0, 0, 0, 255), false)
                else
                    dxDrawImage(x*1029, y*352, x*46, y*44, "files/IMGs/cir.png", 0, 0, 0, tocolor(38, 38, 38, 255), false)
                    dxDrawImage(x*1042, y*362, x*20, y*20, "files/IMGs/depositar.png", 0, 0, 0, tocolor(254, 254, 254, 255), false)
                end
                dxDrawImage(x*201, y*136, x*932, y*490, "files/IMGs/six.png", 0, 0, 0, tocolor(0, 0, 0, 130), false)
                dxDrawImage(x*399, y*294, x*470, y*162, "files/IMGs/six.png", 0, 0, 0, tocolor(47, 47, 47, 255), false)
                dxDrawRectangle(x*428, y*318, x*421, y*64, tocolor(36, 36, 36, 255), false)
                dxDrawRectangle(x*739, y*405, x*110, y*28, (isCursorOnElement(x*739, y*405, x*110, y*28) and tocolor(92, 241, 80, 255) or tocolor(13, 92, 7, 255)), false)  -- BOTÃO REALIZAR DEPOSITO
                dxDrawRectangle(x*619, y*405, x*110, y*28, (isCursorOnElement(x*619, y*405, x*110, y*28) and tocolor(254, 71, 71, 255) or tocolor(79, 79, 79, 255)), false)  -- BOTAO VOLTAR
                dxDrawEditBox("DIGITE A QUANTIDADE", x*535, y*332, x*218, y*37, false, 8, depositar)
                dxDrawText("Voltar", x*655, y*411, x*690, y*427, (isCursorOnElement(x*619, y*405, x*110, y*28) and tocolor(255, 255, 255, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "left", "top", false, false, false, false, false)
                dxDrawText("Depositar", x*763, y*411, x*825, y*427, (isCursorOnElement(x*739, y*405, x*110, y*28) and tocolor(0, 0, 0, 255) or tocolor(255, 255, 255, 200)), x*1.00, montserratNor, "left", "top", false, false, false, false, false)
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
        tickC = getTickCount()
        addEventHandler("onClientRender", root, dxPainel)
        setElementData(transferir, "text2", "")
        setElementData(depositar, "text2", "")
        setElementData(pagar, "text2", "")
        setElementData(sacar, "text2", "")
        setElementData(id, "text2", "")
        showCursor(true)
        showChat(false)
        window = "menu"
        painel = true
    else
        removeEventHandler("onClientRender", root, dxPainel)
        showCursor(false)
        painel = false
        showChat(true)
    end
end


function dxClick(_, state)
    if painel == true then
        if state == "down" then
            if isCursorOnElement(x*1035, y*169, x*36, y*33) then
                dxController()
            end
            if window == "menu" then

                if isCursorOnElement(x * 652, y * 543, x * 74, y * 74) then  -- Abrir extrato (OFF)
                    window = "extrato"
                elseif isCursorOnElement(x*1029, y*471, x*46, y*44) then  -- Abrir pagar multas
                    window = "pagar"
                elseif isCursorOnElement(x*1029, y*352, x*46, y*44) then  -- Abrir deposito bancario
                    window = "depositar"
                elseif isCursorOnElement(x*1029, y*293, x*46, y*44) then  -- Abrir sacar dinheiro no banco
                    window = "sacar"
                elseif isCursorOnElement(x*1029, y*411, x*46, y*44) then  -- Abrir transferencia
                    window = "transf"
                elseif isCursorOnElement(x*286, y*258, x*198, y*30) then  -- DEPOSITAR 100
                    local valor = getElementData(depositar, "text2")
                    if tonumber(100) then
                        triggerServerEvent("Yammy.efetuarDeposito", localPlayer, localPlayer, 100)
                    end
                elseif isCursorOnElement(x*286, y*293, x*198, y*30) then  -- DEPOSITAR 1000
                    local valor = getElementData(depositar, "text2")
                    if tonumber(1000) then
                        triggerServerEvent("Yammy.efetuarDeposito", localPlayer, localPlayer, 1000)
                    end
                elseif isCursorOnElement(x*286, y*328, x*198, y*30) then  -- DEPOSITAR 10000
                    local valor = getElementData(depositar, "text2")
                    if tonumber(10000) then
                        triggerServerEvent("Yammy.efetuarDeposito", localPlayer, localPlayer, 10000)
                    end
                elseif isCursorOnElement(x*488, y*258, x*198, y*30) then  -- SACAR 100
                    local valor = getElementData(sacar, "text2")
                    if tonumber(100) then
                        triggerServerEvent("Yammy.efetuarSaque", localPlayer, localPlayer, 100)
                    end
                elseif isCursorOnElement(x*488, y*293, x*198, y*30) then  -- SACAR 1000
                    local valor = getElementData(sacar, "text2")
                    if tonumber(1000) then
                        triggerServerEvent("Yammy.efetuarSaque", localPlayer, localPlayer, 1000)
                    end
                elseif isCursorOnElement(x*488, y*328, x*198, y*30) then  -- SACAR 10000
                    local valor = getElementData(sacar, "text2")
                    if tonumber(10000) then
                        triggerServerEvent("Yammy.efetuarSaque", localPlayer, localPlayer, 10000)
                    end
                   end
                 elseif window == "extrato" then
                if isCursorOnElement(x * 626, y * 482, x * 114, y * 30) then
                    window = "menu"
                 end
            elseif window == "pagar" then
                if isCursorOnElement(x*618, y*435, x*110, y*28) then
                    window = "menu"  
                elseif isCursorOnElement(x*738, y*435, x*110, y*28) then
                    local valor = getElementData(pagar, "text2")
                    if tonumber(valor) then
                        triggerServerEvent("Yammy.efetuarPagamento", localPlayer, localPlayer, valor)
                    end
                end
            elseif window == "transf" then
                if isCursorOnElement(x*618, y*435, x*110, y*28) then
                    window = "menu"
                elseif isCursorOnElement(x*738, y*435, x*110, y*28) then
                    local conta = getElementData(id, "text2")
                    local valor = getElementData(transferir, "text2")
                    if tonumber(conta) and tonumber(valor) then
                        triggerServerEvent("Yammy.efetuarTransferencia", localPlayer, localPlayer, conta, valor)
                    end
                end
            elseif window == "sacar" then
                if isCursorOnElement(x*619, y*405, x*110, y*28) then
                    window = "menu"
                elseif isCursorOnElement(x*739, y*405, x*110, y*28) then
                    local valor = getElementData(sacar, "text2")
                    if tonumber(valor) then
                        triggerServerEvent("Yammy.efetuarSaque", localPlayer, localPlayer, valor)
                    end
                end
            elseif window == "depositar" then
                if isCursorOnElement(x*619, y*405, x*110, y*28) then
                    window = "menu"
                elseif isCursorOnElement(x*739, y*405, x*110, y*28) then
                    local valor = getElementData(depositar, "text2")
                    if tonumber(valor) then
                        triggerServerEvent("Yammy.efetuarDeposito", localPlayer, localPlayer, valor)
                    end
                end
            end
        end
    end
end

        
addEventHandler("onClientKey", root, 
    function(button, press)
        if painel == true then 
            if window == "menu" or window == "deposito" or  window == "extrato" or  window == "sacar" or window == "pagar" or window == "transf" then
                for i, v in ipairs(keyTable) do
                    if button == v then
                        cancelEvent()
                    end
                end
                return false
            end
        end
    end 
)



--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><            RegisterEvents          ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

addEvent("Yammy.openBankSystem", true)
addEvent("Yammy.passExtractToClient", true)
addEventHandler("onClientClick", root, dxClick)
addEventHandler("Yammy.openBankSystem", root, dxController)
addEventHandler("Yammy.passExtractToClient", root, pullExtractToServer)



function Ms (x,y,w,h)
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