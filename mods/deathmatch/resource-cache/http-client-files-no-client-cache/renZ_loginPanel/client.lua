--[[
 _______   ______   ___   ___  __  .___  ___. 
|   ____| /  __  \  \  \ /  / |  | |   \/   | 
|  |__   |  |  |  |  \  V  /  |  | |  \  /  | 
|   __|  |  |  |  |   >   <   |  | |  |\/|  | 
|  |     |  `--'  |  /  .  \  |  | |  |  |  | 
|__|      \______/  /__/ \__\ |__| |__|  |__| 

]]--

local screenW, screenH = guiGetScreenSize()
local x, y = (screenW/1024), (screenH/768)

Login = "Fechado"
LoginAba = "Login"


--- Login
local MsgUsuario = createElement("FX_Msg_Login")
local MsgSenha = createElement("FX_Msg_Login")

--- Register

local MsgUsuarioR = createElement("FX_Msg_Login")
local MsgSenhaR = createElement("FX_Msg_Login")
local MsgSenhaRR = createElement("FX_Msg_Login")

function DXLogin()
	if Login == "Aberto" then
		if LoginAba == "Login" then
			exports["Blur"]:dxDrawBluredRectangle(screenW * 0.0000, screenH * 0.0000, screenW * 1.0000, screenH * 1.0000, tocolor(255, 255, 255, 230))
			if isSoundPaused(Som) then
				dxDrawImage(screenW * 0.9414, screenH * 0.0000, screenW * 0.0537, screenH * 0.0716, "files/images/Som_Nao.png", 0, 0, 0, tocolor(203, 203, 203, 255), false)
            else
                dxDrawImage(screenW * 0.9414, screenH * 0.0000, screenW * 0.0537, screenH * 0.0716, "files/images/Som_Sim.png", 0, 0, 0, tocolor(203, 203, 203, 255), false)
            end
            if mousePosition(screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677) then
            dxBorder(screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 141), 7)
            else
            dxBorder(screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 181), 7)
            end
            if mousePosition(screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677) then
            dxBorder(screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 141), 7)
            else
            dxBorder(screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 181), 7)
            end
            dxDrawText("Login", x*355, y*302, x*670, y*354, tocolor(203, 203, 203, 255), x*3.00, "default-bold", "center", "center", false, false, false, false, false)
            if mousePosition(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599) then
            dxBorder(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599, tocolor(2, 147, 15, 254), 7)
            else
            dxBorder(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599, tocolor(0, 0, 0, 181), 7)
            end
            dxDrawText("Confirmar", x*437, y*614, x*589, y*660, tocolor(203, 203, 203, 255), x*1.70, "default-bold", "center", "center", false, false, false, false, false)
            if mousePosition(screenW * 0.6748, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521) then
                dxDrawImage(screenW * 0.6748, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521, "files/images/Seta.png", 180, 0, 0, tocolor(203, 203, 203, 255), false)
            else
                dxDrawImage(screenW * 0.6748, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521, "files/images/Seta.png", 180, 0, 0, tocolor(255, 255, 255, 255), false)
            end
            dxDrawEditBox("Nome De Usuário", screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677, false, 16, MsgUsuario)
            dxDrawEditBox("Senha Do Usuário", screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677, true, 16, MsgSenha)
        elseif LoginAba == "Register" then
            exports["Blur"]:dxDrawBluredRectangle(screenW * 0.0000, screenH * 0.0000, screenW * 1.0000, screenH * 1.0000, tocolor(255, 255, 255, 230))
            if isSoundPaused(Som) then
                dxDrawImage(screenW * 0.9414, screenH * 0.0000, screenW * 0.0537, screenH * 0.0716, "files/images/Som_Nao.png", 0, 0, 0, tocolor(203, 203, 203, 255), false)
            else
                 dxDrawImage(screenW * 0.9414, screenH * 0.0000, screenW * 0.0537, screenH * 0.0716, "files/images/Som_Sim.png", 0, 0, 0, tocolor(203, 203, 203, 255), false)
            end
            if mousePosition(screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677) then
            dxBorder(screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 141), 7)
            else
            dxBorder(screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 181), 7)
            end
            if mousePosition(screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677) then
            dxBorder(screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 141), 7)
            else
            dxBorder(screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 181), 7)
            end
            dxDrawText("Register", x*355, y*302, x*670, y*354, tocolor(203, 203, 203, 255), x*3.00, "default-bold", "center", "center", false, false, false, false, false)
            if mousePosition(screenW * 0.3467, screenH * 0.6680, screenW * 0.3076, screenH * 0.0677) then
            dxBorder(screenW * 0.3467, screenH * 0.6680, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 141), 7)
            else
            dxBorder(screenW * 0.3467, screenH * 0.6680, screenW * 0.3076, screenH * 0.0677, tocolor(0, 0, 0, 181), 7)
            end
            if mousePosition(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599) then
            dxBorder(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599, tocolor(2, 147, 15, 254), 7)
            else
            dxBorder(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599, tocolor(0, 0, 0, 181), 7)
            end
            dxDrawText("Confirmar", x*437, y*614, x*589, y*660, tocolor(203, 203, 203, 255), x*1.70, "default-bold", "center", "center", false, false, false, false, false)
            if mousePosition(screenW * 0.2969, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521) then
        	    dxDrawImage(screenW * 0.2969, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521, "files/images/Seta.png", 0, 0, 0, tocolor(203, 203, 203, 255), false)
            else
                dxDrawImage(screenW * 0.2969, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521, "files/images/Seta.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
            end
            dxDrawEditBox("Nome De Usuário", screenW * 0.3467, screenH * 0.5065, screenW * 0.3076, screenH * 0.0677, false, 16, MsgUsuarioR)
            dxDrawEditBox("Senha Do Usuário", screenW * 0.3467, screenH * 0.5872, screenW * 0.3076, screenH * 0.0677, true, 16, MsgSenhaR)
            dxDrawEditBox("Confirmar Senha", screenW * 0.3467, screenH * 0.6680, screenW * 0.3076, screenH * 0.0677, true, 16, MsgSenhaRR)
        end
    end
end


function AbrirLogin(res)
    if res == getThisResource() then
        if Login == "Fechado" then
            addEventHandler("onClientRender", getRootElement(), DXLogin)
            showCursor(true)
            showChat(false)
            Login = "Aberto"
            LoginAba = "Login"
            cameraTick = getTickCount( )
            activeCamera = math.random( 1, #cameraPosition )
            addEventHandler( "onClientPreRender", getRootElement( ), renderCamera )
            fadeCamera( true )

            Som = playSound("files/sounds/music.mp3", true)
            setSoundVolume(Som, config.VolumeDaMusica)

            local Usuario, Senha = loadLoginFromXML()

            if Usuario and Senha then
                setElementData(MsgUsuario, "FX_Texto_Login", Usuario)
                setElementData(MsgSenha, "FX_Texto_Login", Senha)
            else
                setElementData(MsgUsuario, "FX_Texto_Login", "")
                setElementData(MsgSenha, "FX_Texto_Login", "")
            end
        end
    end
end
addEventHandler("onClientResourceStart", getResourceRootElement(), AbrirLogin)

function FecharLogin()
    if Login == "Aberto" then
        removeEventHandler("onClientRender", getRootElement(), DXLogin)
        showCursor(false)
        showChat(true)
        Login = "Fechado"
        removeEventHandler( "onClientPreRender", getRootElement(), renderCamera )
        setCameraTarget(localPlayer)

        if Som then
            destroyElement(Som)
        end
    end
end
addEvent("FX:PlayerEntrar", true)
addEventHandler("FX:PlayerEntrar", getRootElement(), FecharLogin)

function Clicar(_, state)
    if Login == "Aberto" then 
        if state == "down" then
            if LoginAba == "Login" then
                if mousePosition(screenW * 0.6748, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521) then -- Mudar Aba Login = Register
                    setElementData(MsgUsuario, "FX_Texto_Login", "")
                    setElementData(MsgSenha, "FX_Texto_Login", "")
                    LoginAba = "Register"
                elseif mousePosition(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599) then -- Logar
                    local Usuario = getElementData(MsgUsuario, "FX_Texto_Login")
                    local Senha = getElementData(MsgSenha, "FX_Texto_Login")
                    triggerServerEvent("FX:EscritasLogin", localPlayer, tostring(Usuario), tostring(Senha))
                elseif mousePosition(screenW * 0.9414, screenH * 0.0000, screenW * 0.0537, screenH * 0.0716) then -- Pausar Som
                    if Som and not isSoundPaused(Som) then
                        setSoundPaused(Som, true)
                    else
                        setSoundPaused(Som, false)
                    end
                end


            elseif LoginAba == "Register" then
                if mousePosition(screenW * 0.2969, screenH * 0.5150, screenW * 0.0293, screenH * 0.0521) then -- Mudar Aba Register = Login
                    setElementData(MsgUsuarioR, "FX_Texto_Login", "")
                    setElementData(MsgSenhaR, "FX_Texto_Login", "")
                    setElementData(MsgSenhaRR, "FX_Texto_Login", "")
                    LoginAba = "Login"
                elseif mousePosition(screenW * 0.4268, screenH * 0.7995, screenW * 0.1484, screenH * 0.0599) then -- Registrar
                    local UsuarioR = getElementData(MsgUsuarioR, "FX_Texto_Login")
                    local SenhaR = getElementData(MsgSenhaR, "FX_Texto_Login")
                    local EmailR = getElementData(MsgSenhaRR, "FX_Texto_Login")
                    triggerServerEvent("FX:EscritasRegister", localPlayer, tostring(UsuarioR), tostring(SenhaR), tostring(EmailR))
                elseif mousePosition(screenW * 0.9414, screenH * 0.0000, screenW * 0.0537, screenH * 0.0716) then -- Pausar Som
                    if Som and not isSoundPaused(Som) then
                        setSoundPaused(Som, true)
                    else
                        setSoundPaused(Som, false)
                    end
                end
            end
        end
    end
end
addEventHandler("onClientClick", getRootElement(), Clicar)

function loadLoginFromXML()
	local xml_save_log_File = xmlLoadFile("files/xml/userdata.xml")
	if not xml_save_log_File then
		xml_save_log_File = xmlCreateFile("files/xml/userdata.xml", "login")
	end
	local usernameNode = xmlFindChild(xml_save_log_File, "username", 0)
	local passwordNode = xmlFindChild(xml_save_log_File, "password", 0)
	if usernameNode and passwordNode then
		return xmlNodeGetValue(usernameNode), xmlNodeGetValue(passwordNode)
	else
		return "", ""
	end
	xmlUnloadFile(xml_save_log_File)
end

function saveLoginToXML(username, password)
	local xml_save_log_File = xmlLoadFile("files/xml/userdata.xml")
	if not xml_save_log_File then
		xml_save_log_File = xmlCreateFile("files/xml/userdata.xml", "login")
	end
	if (username ~= "") then
		local usernameNode = xmlFindChild(xml_save_log_File, "username", 0)
		if not usernameNode then
			usernameNode = xmlCreateChild(xml_save_log_File, "username")
		end
		xmlNodeSetValue(usernameNode, tostring(username))
	end
	if (password ~= "") then
		local passwordNode = xmlFindChild(xml_save_log_File, "password", 0)
		if not passwordNode then
			passwordNode = xmlCreateChild(xml_save_log_File, "password")
		end
		xmlNodeSetValue(passwordNode, tostring(password))
	end
	xmlSaveFile(xml_save_log_File)
	xmlUnloadFile(xml_save_log_File)
end
addEvent("FX:SalvarDados", true)
addEventHandler("FX:SalvarDados", getRootElement(), saveLoginToXML)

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

function dxBorder(x, y, rx, ry, color, radius)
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