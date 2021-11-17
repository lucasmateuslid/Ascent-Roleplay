local screenW, screenH = guiGetScreenSize ( )
local resW, resH = 1366, 768
local x, y =  ( screenW/resW ), ( screenH/resH )

Limite_de_Tudo = 5

Valor_Agua = 2.00
Valor_Refrigerante = 4.00
Valor_Suco = 8.00
Valor_X_Bacon = 10.00
Valor_X_Salada = 11.00
Valor_X_Burguer_Cheddar = 15.00
Valor_X_Tudo = 19.00

Valor_Kit_Reparo = 1000
Valor_Kit_Vida = 500

DX_AirNewSCR_FastFood = false
DX_AirNewSCR_Inventario = false
DX_AirNewSCR_Utilitarios = false

Abrir_Fechar_Inventario = "b"

function AirNewSCR_Utilitarios ()
    local Selecionado = getElementData ( localPlayer, "AirNewSCR_Selecionado_Uti" ) or nil
    dxDrawRectangle(x*479, y*252, x*409, y*265, tocolor(0, 0, 0, 100), false)
    dxDrawRectangle(x*479, y*258, x*409, y*24, tocolor(0, 0, 0, 100), false)
    dxDrawText("Utilitarios", x*479, y*258, x*888, y*282, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
	if Selecionado == "Kit(s) de Vida" or Posicao_Mouse_AirNewSCR ( x*522, y*292, x*148, y*159 ) then
	    dxDrawRectangle(x*522, y*292, x*148, y*159, tocolor(12, 158, 242, 100), false) -- Kit de Vida
	else
	    dxDrawRectangle(x*522, y*292, x*148, y*159, tocolor(0, 0, 0, 100), false) -- Kit de Vida
	end
	if Posicao_Mouse_AirNewSCR ( x*522, y*461, x*148, y*38 ) then
	    dxDrawRectangle(x*522, y*461, x*148, y*38, tocolor(0, 255, 0, 100), false) -- Comprar
	else
	    dxDrawRectangle(x*522, y*461, x*148, y*38, tocolor(0, 0, 0, 100), false) -- Comprar
	end
	if Selecionado == "Kit(s) de Reparo" or Posicao_Mouse_AirNewSCR ( x*697, y*292, x*148, y*159 ) then
	    dxDrawRectangle(x*697, y*292, x*148, y*159, tocolor(12, 158, 242, 100), false) -- Kit de Reparo
	else
	    dxDrawRectangle(x*697, y*292, x*148, y*159, tocolor(0, 0, 0, 100), false) -- Kit de Reparo
	end
	if Posicao_Mouse_AirNewSCR ( x*697, y*461, x*148, y*38 ) then
        dxDrawRectangle(x*697, y*461, x*148, y*38, tocolor(255, 0, 0, 100), false) -- Fechar
	else
	    dxDrawRectangle(x*697, y*461, x*148, y*38, tocolor(0, 0, 0, 100), false) -- Fechar
	end
    dxDrawImage(x*557, y*309, x*79, y*70, "Arquivos/Coracao.png", 0, 0, 0, tocolor(251, 0, 0, 202), false)
	dxDrawImage(x*743, y*317, x*56, y*53, "Arquivos/Chave_de_Fenda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
	local Kit_Reparo = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
	local Kit_Vida = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Vida" ) or 0
	dxDrawText("Kit(s) de Vida\n("..Kit_Vida.."/"..Limite_de_Tudo..")\n$500", x*522, y*394, x*670, y*451, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
    dxDrawText("Kit(s) de Reparo\n("..Kit_Reparo.."/"..Limite_de_Tudo..")\n$1.000", x*697, y*394, x*845, y*451, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
    dxDrawText("Comprar", x*522, y*461, x*670, y*499, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
    dxDrawText("Fechar", x*697, y*461, x*845, y*499, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
end

function AirNewSCR_Abrir_Utilitarios ()
	if DX_AirNewSCR_Utilitarios == false then
		showCursor ( true )
		DX_AirNewSCR_Utilitarios = true
		addEventHandler ( "onClientRender", getRootElement(), AirNewSCR_Utilitarios )
		playSoundFrontEnd ( 1 )
	end
end
addEvent( "AirNewSCR_Abrir_Uti", true )
addEventHandler( "AirNewSCR_Abrir_Uti", localPlayer, AirNewSCR_Abrir_Utilitarios )

function AirNewSCR_Fechar_Utilitarios ( )
    if DX_AirNewSCR_Utilitarios == true then
		showCursor ( false )
		DX_AirNewSCR_Utilitarios = false
		removeEventHandler ( "onClientRender", getRootElement(), AirNewSCR_Utilitarios )
		setElementData ( localPlayer, "AirNewSCR_Selecionado_Uti", nil )
		playSoundFrontEnd ( 2 )
	end
end
addEvent( "AirNewSCR_Fechar_Uti", true )
addEventHandler( "AirNewSCR_Fechar_Uti", localPlayer, AirNewSCR_Fechar_Utilitarios )

function Click_AirNewSCR_Utilitarios ( _,state )
    if DX_AirNewSCR_Utilitarios == true then
        if state == "down" then
			if Posicao_Mouse_AirNewSCR ( x*522, y*292, x*148, y*159 ) then -- Kit(s) de Vida
			    setElementData ( localPlayer, "AirNewSCR_Selecionado_Uti", "Kit(s) de Vida" )
				playSoundFrontEnd ( 11 )
			elseif Posicao_Mouse_AirNewSCR ( x*697, y*292, x*148, y*159 ) then -- Kit(s) de Reparo
			    setElementData ( localPlayer, "AirNewSCR_Selecionado_Uti", "Kit(s) de Reparo" )
				playSoundFrontEnd ( 11 )
			elseif Posicao_Mouse_AirNewSCR ( x*697, y*461, x*148, y*38 ) then -- Fechar
			    AirNewSCR_Fechar_Utilitarios ( )
				playSoundFrontEnd ( 11 )
			elseif Posicao_Mouse_AirNewSCR ( x*522, y*461, x*148, y*38 ) then -- Comprar
			    playSoundFrontEnd ( 43 )
			    local Selecionado = getElementData ( localPlayer, "AirNewSCR_Selecionado_Uti" ) or nil
				if Selecionado == "Kit(s) de Vida" then
			        local Kit_Vida = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Vida" ) or 0
				    if Kit_Vida == Limite_de_Tudo then
					    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você já possui o Maximo de Kit(s) de Vida no Seu Inventario!", "Erro" )
					else
					    triggerServerEvent ( "AirNewSCR_Finalizar_Compra_02", getLocalPlayer(), "Kit(s) de Vida", Valor_Kit_Vida )
					end
				elseif Selecionado == "Kit(s) de Reparo" then
				    local Kit_Reparo = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
					if Kit_Reparo == Limite_de_Tudo then
					    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você já possui o Maximo de Kit(s) de Reparo no Seu Inventario!", "Erro" )
					else
					    triggerServerEvent ( "AirNewSCR_Finalizar_Compra_02", getLocalPlayer(), "Kit(s) de Reparo", Valor_Kit_Reparo )
					end
				end
				setElementData ( localPlayer, "AirNewSCR_Selecionado_Uti", nil )
			end
		end
	end
end
addEventHandler ( "onClientClick", root, Click_AirNewSCR_Utilitarios )


function Inventario_AirNewSCR ()
        local Painel_Status = getElementData ( localPlayer, "AirNewSCR_Painel_Parte" ) or false
		local Selecionado = getElementData ( localPlayer, "AirNewSCR_Selecionado" ) or nil
		local Agua_01 = getElementData ( localPlayer, "AirNewSCR_Inventario_Agua" ) or 0
		local Refrigerante_02 = getElementData ( localPlayer, "AirNewSCR_Inventario_Refrigerante" ) or 0
		local Suco_03 = getElementData ( localPlayer, "AirNewSCR_Inventario_Suco" ) or 0
		local X_Bacon_04 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Bacon" ) or 0
		local X_Salada_05 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Salada" ) or 0
		local X_Burguer_Cheddar_06 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Burguer_Cheddar" ) or 0
		local X_Tudo_07 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Tudo" ) or 0
		local Kit_Reparo_01 = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
		local Kit_Vida_02 = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Vida" ) or 0
	    dxDrawLine(x*433 - 1, y*183 - 1, x*433 - 1, y*234, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*934, y*183 - 1, x*433 - 1, y*183 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*433 - 1, y*234, x*934, y*234, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*934, y*234, x*934, y*183 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawRectangle(x*433, y*183, x*501, y*51, tocolor(0, 0, 0, 100), false) -- Comidas e Outros (Fundo)
        dxDrawLine(x*449 - 1, y*191 - 1, x*449 - 1, y*229, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*666, y*191 - 1, x*449 - 1, y*191 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*449 - 1, y*229, x*666, y*229, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*666, y*229, x*666, y*191 - 1, tocolor(0, 0, 0, 255), x*1, false)
		if Posicao_Mouse_AirNewSCR ( x*449, y*191, x*217, y*38 ) then
            dxDrawRectangle(x*449, y*191, x*217, y*38, tocolor(255, 0, 0, 100), false) -- Comidas
		else
		    dxDrawRectangle(x*449, y*191, x*217, y*38, tocolor(0, 0, 0, 100), false) -- Comidas
		end
		dxDrawText("Comidas", x*449, y*191, x*668, y*228, tocolor(255, 255, 255, 255), x*1.00, "clear", "center", "center", false, false, false, false, false)
		dxDrawImage(x*462, y*182, x*45, y*56, "Arquivos/Lanche.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawLine(x*699 - 1, y*191 - 1, x*699 - 1, y*229, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*916, y*191 - 1, x*699 - 1, y*191 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*699 - 1, y*229, x*916, y*229, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*916, y*229, x*916, y*191 - 1, tocolor(0, 0, 0, 255), x*1, false)
		if Posicao_Mouse_AirNewSCR ( x*699, y*191, x*217, y*38 ) then
            dxDrawRectangle(x*699, y*191, x*217, y*38, tocolor(255, 0, 0, 100), false) -- Outros
		else
		    dxDrawRectangle(x*699, y*191, x*217, y*38, tocolor(0, 0, 0, 100), false) -- Outros
		end
		dxDrawText("Outros", x*698, y*191, x*917, y*228, tocolor(255, 255, 255, 255), x*1.00, "clear", "center", "center", false, false, false, false, false)
		dxDrawImage(x*712, y*192, x*36, y*35, "Arquivos/Outros.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawLine(x*433 - 1, y*240 - 1, x*433 - 1, y*528, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*934, y*240 - 1, x*433 - 1, y*240 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*433 - 1, y*528, x*934, y*528, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*934, y*528, x*934, y*240 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawRectangle(x*433, y*240, x*501, y*288, tocolor(0, 0, 0, 100), false) -- Fundo Inventario (Meio)
		dxDrawRectangle(x*433, y*244, x*501, y*26, tocolor(0, 0, 0, 100), false) -- Escrita Inventario
        dxDrawText("Inventario", x*433, y*244, x*934, y*270, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
		dxDrawLine(x*443 - 1, y*280 - 1, x*443 - 1, y*518, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*924, y*280 - 1, x*443 - 1, y*280 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*443 - 1, y*518, x*924, y*518, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*924, y*518, x*924, y*280 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawRectangle(x*443, y*280, x*481, y*238, tocolor(0, 0, 0, 60), false) -- SubFundo Inventario (Meio)
		dxDrawLine(x*433 - 1, y*534 - 1, x*433 - 1, y*573, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*934, y*534 - 1, x*433 - 1, y*534 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*433 - 1, y*573, x*934, y*573, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*934, y*573, x*934, y*534 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawRectangle(x*433, y*534, x*501, y*39, tocolor(0, 0, 0, 100), false) -- Fundo Confirmar / Fechar
		dxDrawLine(x*448 - 1, y*538 - 1, x*448 - 1, y*568, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*665, y*538 - 1, x*448 - 1, y*538 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*448 - 1, y*568, x*665, y*568, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*665, y*568, x*665, y*538 - 1, tocolor(0, 0, 0, 255), x*1, false)
		if Posicao_Mouse_AirNewSCR ( x*448, y*538, x*217, y*30 ) then
            dxDrawRectangle(x*448, y*538, x*217, y*30, tocolor(0, 255, 0, 100), false) -- Comer / Confirmar
		else
		    dxDrawRectangle(x*448, y*538, x*217, y*30, tocolor(0, 0, 0, 100), false) -- Comer / Confirmar
		end
		if Painel_Status == "Comidas" then
		    dxDrawText("Comer / Beber", x*448, y*537, x*665, y*568, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
		elseif Painel_Status == "Outros" then
		    dxDrawText("Utilizar", x*448, y*537, x*665, y*568, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
		end
		dxDrawLine(x*702 - 1, y*538 - 1, x*702 - 1, y*568, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*919, y*538 - 1, x*702 - 1, y*538 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*702 - 1, y*568, x*919, y*568, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*919, y*568, x*919, y*538 - 1, tocolor(0, 0, 0, 255), x*1, false)
		if Posicao_Mouse_AirNewSCR ( x*702, y*538, x*217, y*30 ) then
            dxDrawRectangle(x*702, y*538, x*217, y*30, tocolor(255, 0, 0, 100), false) -- Fechar
		else
		    dxDrawRectangle(x*702, y*538, x*217, y*30, tocolor(0, 0, 0, 100), false) -- Fechar
		end
        dxDrawText("Fechar", x*702, y*537, x*919, y*568, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
		dxDrawLine(x*449 - 1, 286 - 1, 449 - 1, 334, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, 286 - 1, 449 - 1, 286 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*449 - 1, 334, x*669, 334, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, 334, x*669, 286 - 1, tocolor(0, 0, 0, 255), x*1, false)
        if Selecionado == "Agua" or Selecionado == "Kit(s) de Reparo" or Posicao_Mouse_AirNewSCR ( x*449, y*286, x*220, y*48 ) then
		    dxDrawRectangle(x*449, y*286, x*220, y*48, tocolor(255, 0, 0, 60), false) -- Agua
		else
		    dxDrawRectangle(x*449, y*286, x*220, y*48, tocolor(0, 0, 0, 60), false) -- Agua
		end
		if Painel_Status == "Comidas" then
		    dxDrawImage(x*449, y*286, x*56, y*48, "Arquivos/Agua.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		    dxDrawText("Agua Mineral - ("..Agua_01.."/"..Limite_de_Tudo..")", x*511, y*286, x*654, y*334, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		elseif Painel_Status == "Outros" then
            dxDrawImage(466, 293, 35, 34, "Arquivos/Chave_de_Fenda.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		    dxDrawText("Kit(s) de Reparo - ("..Kit_Reparo_01.."/"..Limite_de_Tudo..")", x*511, y*286, x*654, y*334, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		end
		dxDrawLine(x*449 - 1, y*340 - 1, x*449 - 1, y*388, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, y*340 - 1, x*449 - 1, y*340 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*449 - 1, y*388, x*669, y*388, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, y*388, x*669, y*340 - 1, tocolor(0, 0, 0, 255), x*1, false)
		if Selecionado == "Refrigerante" or Selecionado == "Kit(s) de Vida" or Posicao_Mouse_AirNewSCR ( x*449, y*340, x*220, y*48 ) then
            dxDrawRectangle(x*449, y*340, x*220, y*48, tocolor(255, 0, 0, 60), false) -- Refrigerante
		else
		    dxDrawRectangle(x*449, y*340, x*220, y*48, tocolor(0, 0, 0, 60), false) -- Refrigerante
		end
		if Painel_Status == "Comidas" then
		    dxDrawImage(x*466, y*342, x*21, y*44, "Arquivos/Refrigerante.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		    dxDrawText("Refrigerante - ("..Refrigerante_02.."/"..Limite_de_Tudo..")", x*511, y*340, x*654, y*388, tocolor(255, 255, 255, 255), 1.00, "default", "right", "center", false, false, false, false, false)
		elseif Painel_Status == "Outros" then
            dxDrawImage(466, 347, 35, 31, "Arquivos/Coracao.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		    dxDrawText("Kit(s) de Vida - ("..Kit_Vida_02.."/"..Limite_de_Tudo..")", x*511, y*340, x*654, y*388, tocolor(255, 255, 255, 255), 1.00, "default", "right", "center", false, false, false, false, false)
		end
		if Painel_Status == "Comidas" then
		dxDrawLine(x*449 - 1, y*393 - 1, x*449 - 1, y*441, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, y*393 - 1, x*449 - 1, y*393 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*449 - 1, y*441, x*669, y*441, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, y*441, x*669, y*393 - 1, tocolor(0, 0, 0, 255), x*1, false)
		if Selecionado == "Suco" or Posicao_Mouse_AirNewSCR ( x*449, y*393, x*220, y*48 ) then
            dxDrawRectangle(x*449, y*393, x*220, y*48, tocolor(255, 0, 0, 60), false) -- Suco de Laranja
		else
		    dxDrawRectangle(x*449, y*393, x*220, y*48, tocolor(0, 0, 0, 60), false) -- Suco de Laranja
		end
		dxDrawImage(x*458, y*394, x*41, y*44, "Arquivos/Suco.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawText("Suco de Laranja - ("..Suco_03.."/"..Limite_de_Tudo..")", x*511, y*393, x*654, y*441, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		dxDrawLine(x*449 - 1, y*446 - 1, x*449 - 1, y*494, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, y*446 - 1, x*449 - 1, y*446 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*449 - 1, y*494, x*669, y*494, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*669, y*494, x*669, y*446 - 1, tocolor(0, 0, 0, 255), x*1, false)
        if Selecionado == "X-Bacon" or Posicao_Mouse_AirNewSCR ( x*449, y*446, x*220, y*48 ) then
		    dxDrawRectangle(x*449, y*446, x*220, y*48, tocolor(255, 0, 0, 60), false) -- X-Bacon
		else
		    dxDrawRectangle(x*449, y*446, x*220, y*48, tocolor(0, 0, 0, 60), false) -- X-Bacon
		end
		dxDrawImage(x*455, y*442, x*45, y*56, "Arquivos/Lanche.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawText("X-Bacon - ("..X_Bacon_04.."/"..Limite_de_Tudo..")", x*511, y*446, x*654, y*494, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		dxDrawLine(x*698 - 1, y*286 - 1, x*698 - 1, y*334, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*918, y*286 - 1, x*698 - 1, y*286 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*698 - 1, y*334, x*918, y*334, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*918, y*334, x*918, y*286 - 1, tocolor(0, 0, 0, 255), x*1, false)
        if Selecionado == "X-Salada" or Posicao_Mouse_AirNewSCR ( x*698, y*286, x*220, y*48 ) then
		    dxDrawRectangle(x*698, y*286, x*220, y*48, tocolor(255, 0, 0, 60), false) -- X-Salada
		else
		    dxDrawRectangle(x*698, y*286, x*220, y*48, tocolor(0, 0, 0, 60), false) -- X-Salada
		end
		dxDrawImage(x*705, y*282, x*45, y*56, "Arquivos/Lanche.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawText("X-Salada - ("..X_Salada_05.."/"..Limite_de_Tudo..")", x*760, y*286, x*903, y*334, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		dxDrawLine(x*698 - 1, y*340 - 1, x*698 - 1, y*388, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*918, y*340 - 1, x*698 - 1, y*340 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*698 - 1, y*388, x*918, y*388, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*918, y*388, x*918, y*340 - 1, tocolor(0, 0, 0, 255), x*1, false)
        if Selecionado == "X-Burguer Cheddar" or Posicao_Mouse_AirNewSCR ( x*698, y*340, x*220, y*48 ) then
		    dxDrawRectangle(x*698, y*340, x*220, y*48, tocolor(255, 0, 0, 60), false) -- X-Burguer Cheddar
		else
		    dxDrawRectangle(x*698, y*340, x*220, y*48, tocolor(0, 0, 0, 60), false) -- X-Burguer Cheddar
		end
		dxDrawImage(x*705, y*336, x*45, y*56, "Arquivos/Lanche.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawText("X-Burguer Cheddar - ("..X_Burguer_Cheddar_06.."/"..Limite_de_Tudo..")", x*760, y*340, x*903, y*388, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		dxDrawLine(x*698 - 1, y*393 - 1, x*698 - 1, y*441, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*918, y*393 - 1, x*698 - 1, y*393 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*698 - 1, y*441, x*918, y*441, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*918, y*441, x*918, y*393 - 1, tocolor(0, 0, 0, 255), x*1, false)
        if Selecionado == "X-Tudo" or Posicao_Mouse_AirNewSCR ( x*698, y*393, x*220, y*48 ) then
		    dxDrawRectangle(x*698, y*393, x*220, y*48, tocolor(255, 0, 0, 60), false) -- X-Tudo
		else
		    dxDrawRectangle(x*698, y*393, x*220, y*48, tocolor(0, 0, 0, 60), false) -- X-Tudo
		end
		dxDrawImage(x*705, y*389, x*45, y*56, "Arquivos/Lanche.png", 0, 0, 0, tocolor(255, 255, 255, 255), false)
		dxDrawText("X-Tudo Completo - ("..X_Tudo_07.."/"..Limite_de_Tudo..")", x*760, y*393, x*903, y*441, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
		end
		dxDrawLine(x*683, y*197, x*683, y*224, tocolor(255, 255, 255, 255), 1, false) -- Linha Branca no Meio do Fundo (Comidas e Outros)
end

function AirNewSCR_Abrir_Fechar_Inventario ()
	if DX_AirNewSCR_Inventario == false then
		showCursor ( true )
		DX_AirNewSCR_Inventario = true
		local Painel_Status = getElementData ( localPlayer, "AirNewSCR_Painel_Parte" ) or nil
		if Painel_Status == nil then
		    setElementData ( localPlayer, "AirNewSCR_Painel_Parte", "Comidas" )
		end
		addEventHandler ( "onClientRender", getRootElement(), Inventario_AirNewSCR )
		playSoundFrontEnd ( 1 )
    else
	    showCursor ( false )
		DX_AirNewSCR_Inventario = false
		removeEventHandler ( "onClientRender", getRootElement(), Inventario_AirNewSCR )
		setElementData ( localPlayer, "AirNewSCR_Selecionado", nil )
		playSoundFrontEnd ( 2 )
	end
end
bindKey ( Abrir_Fechar_Inventario, "down", AirNewSCR_Abrir_Fechar_Inventario )

function Click_AirNewSCR_Comidas ( _,state )
    if DX_AirNewSCR_Inventario == true then
        if state == "down" then
		    local Painel_Status = getElementData ( localPlayer, "AirNewSCR_Painel_Parte" ) or nil
			if Painel_Status == "Comidas" then
			    if Posicao_Mouse_AirNewSCR ( x*699, y*191, x*217, y*38 ) then -- Outros
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", nil )
				    setElementData ( localPlayer, "AirNewSCR_Painel_Parte", "Outros" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*449, y*286, x*220, y*48 ) then -- Agua
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "Agua" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*449, y*340, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "Refrigerante" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*449, y*393, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "Suco" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*449, y*446, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "X-Bacon" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*698, y*286, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "X-Salada" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*698, y*340, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "X-Burguer Cheddar" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*698, y*393, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "X-Tudo" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*448, y*538, x*217, y*30 ) then -- Comer
				    playSoundFrontEnd ( 43 )
				    local Selecionado = getElementData ( localPlayer, "AirNewSCR_Selecionado" ) or nil
					local Sede_Atual = getElementData ( localPlayer, "AirNewSCR_Sede" )
					local Fome_Atual = getElementData ( localPlayer, "AirNewSCR_Fome" )
					local Agua_01 = getElementData ( localPlayer, "AirNewSCR_Inventario_Agua" ) or 0
					local Refrigerante_02 = getElementData ( localPlayer, "AirNewSCR_Inventario_Refrigerante" ) or 0
					local Suco_03 = getElementData ( localPlayer, "AirNewSCR_Inventario_Suco" ) or 0
					local X_Bacon_04 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Bacon" ) or 0
					local X_Salada_05 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Salada" ) or 0
					local X_Burguer_Cheddar_06 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Burguer_Cheddar" ) or 0
					local X_Tudo_07 = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Tudo" ) or 0
					if Fome_Atual > 100 then
					    setElementData ( localPlayer, "AirNewSCR_Fome", 100 )
					end
					if Sede_Atual > 100 then
					    setElementData ( localPlayer, "AirNewSCR_Sede", 100 )
					end
					if Selecionado == "Agua" then
					    if Agua_01 > 0 then
						    local Sede_Atual = getElementData ( localPlayer, "AirNewSCR_Sede" )
					        if Sede_Atual == 100 then
							    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Sede!", "Erro" )
						    else
					            setElementData ( localPlayer, "AirNewSCR_Sede", Sede_Atual + 15 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_Agua", Agua_01 - 1 )
						    end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui Agua no Inventario!", "Erro" )
						end
					elseif Selecionado == "Refrigerante" then
					    if Refrigerante_02 > 0 then
						    local Sede_Atual = getElementData ( localPlayer, "AirNewSCR_Sede" )
						    if Sede_Atual == 100 then
							    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Sede!", "Erro" )
							else
							    setElementData ( localPlayer, "AirNewSCR_Sede", Sede_Atual + 7 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_Refrigerante", Refrigerante_02 - 1 )
							end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui Refrigerante no Inventario!", "Erro" )
						end
					elseif Selecionado == "Suco" then
					    if Suco_03 > 0 then
						    local Sede_Atual = getElementData ( localPlayer, "AirNewSCR_Sede" )
						    if Sede_Atual == 100 then
							    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Sede!", "Erro" )
							else
							    setElementData ( localPlayer, "AirNewSCR_Sede", Sede_Atual + 10 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_Suco", Suco_03 - 1 )
							end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui Suco de Laranja no Inventario!", "Erro" )
						end
					elseif Selecionado == "X-Bacon" then
					    if X_Bacon_04 > 0 then
						    local Fome_Atual = getElementData ( localPlayer, "AirNewSCR_Fome" )
						    if Fome_Atual == 100 then
								triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Fome!", "Erro" )
							else
							    setElementData ( localPlayer, "AirNewSCR_Fome", Fome_Atual + 7 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_X_Bacon", X_Bacon_04 - 1 )
							end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui X-Bacon no Inventario!", "Erro" )
						end								
					elseif Selecionado == "X-Salada" then
					    if X_Salada_05 > 0 then
						    local Fome_Atual = getElementData ( localPlayer, "AirNewSCR_Fome" )
						    if Fome_Atual == 100 then
							    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Fome!", "Erro" )
							else
					            setElementData ( localPlayer, "AirNewSCR_Fome", Fome_Atual + 14 )
							    setElementData ( localPlayer, "AirNewSCR_Inventario_X_Salada", X_Salada_05 - 1 )
							end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui X-Salada no Inventario!", "Erro" )
						end
					elseif Selecionado == "X-Burguer Cheddar" then
					    if X_Burguer_Cheddar_06 > 0 then
						    local Fome_Atual = getElementData ( localPlayer, "AirNewSCR_Fome" )
						    if Fome_Atual == 100 then
							    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Fome!", "Erro" )
							else
					            setElementData ( localPlayer, "AirNewSCR_Fome", Fome_Atual + 21 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_X_Burguer_Cheddar", X_Burguer_Cheddar_06 - 1 )
							end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui X-Burguer Cheddar no Inventario!", "Erro" )
						end
					elseif Selecionado == "X-Tudo" then
					    if X_Tudo_07 > 0 then
						    local Fome_Atual = getElementData ( localPlayer, "AirNewSCR_Fome" )
						    if Fome_Atual == 100 then
							    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não está com Fome!", "Erro" )
							else
					            setElementData ( localPlayer, "AirNewSCR_Fome", Fome_Atual + 32 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_X_Tudo", X_Tudo_07 - 1 )
							end
						else
						triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui X-Tudo no Inventario!", "Erro" )
						end
					end
					local Sede_Atual = getElementData ( localPlayer, "AirNewSCR_Sede" )
					local Fome_Atual = getElementData ( localPlayer, "AirNewSCR_Fome" )
					if Fome_Atual > 100 then
					    setElementData ( localPlayer, "AirNewSCR_Fome", 100 )
					end
					if Sede_Atual > 100 then
					    setElementData ( localPlayer, "AirNewSCR_Sede", 100 )
					end
					setElementData ( localPlayer, "AirNewSCR_Selecionado", nil )
				elseif Posicao_Mouse_AirNewSCR ( x*702, y*538, x*217, y*30 ) then -- Fechar
					AirNewSCR_Abrir_Fechar_Inventario ()
					playSoundFrontEnd ( 11 )
			    end
			end
		end
	end
end
addEventHandler ( "onClientClick", root, Click_AirNewSCR_Comidas )

function Click_AirNewSCR_Outros ( _,state )
    if DX_AirNewSCR_Inventario == true then
        if state == "down" then
		    local Painel_Status = getElementData ( localPlayer, "AirNewSCR_Painel_Parte" ) or nil
			if Painel_Status == "Outros" then
			    if Posicao_Mouse_AirNewSCR ( x*449, y*191, x*217, y*38 ) then -- Comidas
				    playSoundFrontEnd ( 11 )
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", nil )
				    setElementData ( localPlayer, "AirNewSCR_Painel_Parte", "Comidas" )
				elseif Posicao_Mouse_AirNewSCR ( x*449, y*286, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "Kit(s) de Reparo" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*449, y*340, x*220, y*48 ) then
				    setElementData ( localPlayer, "AirNewSCR_Selecionado", "Kit(s) de Vida" )
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*702, y*538, x*217, y*30 ) then -- Fechar
					AirNewSCR_Abrir_Fechar_Inventario ()
					playSoundFrontEnd ( 11 )
				elseif Posicao_Mouse_AirNewSCR ( x*448, y*538, x*217, y*30 ) then -- Utilizar
				    playSoundFrontEnd ( 43 )
				    local Selecionado = getElementData ( localPlayer, "AirNewSCR_Selecionado" ) or nil
				    local Kit_Reparo_01 = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
		            local Kit_Vida_02 = getElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Vida" ) or 0
					if Selecionado == "Kit(s) de Reparo" then
					    if isPedInVehicle ( localPlayer ) then
						    local seat = getPedOccupiedVehicleSeat ( localPlayer )
				            if seat == 0 then
							    local Veiculo = getPedOccupiedVehicle ( localPlayer )
								local Vida_Veiculo = getElementHealth ( Veiculo ) / 10
								if Vida_Veiculo <= 60 then
					                if Kit_Reparo_01 > 0 then
						                triggerServerEvent ( "AirNewSCR_Kit_Reparo", getLocalPlayer() )
									    setElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Reparo", Kit_Reparo_01 - 1 )
									    playSoundFrontEnd ( 46 )
						            else
						                triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui Kit(s) de Reparo no Inventario!", "Erro" )
						            end
								else
								    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você só pode Utilizar o Kit de Reparo se Seu Veiculo estiver mais Danificado!", "Erro" )
								end
						    else
								triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você só poder Utilizar o Kit de Reparo se estiver Dirigindo!", "Erro" )
							end
						else
							triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você Precisa estar em um Veiculo para Utilizar o Kit de Reparo!", "Erro" )
						end
					elseif Selecionado == "Kit(s) de Vida" then
					    if getElementHealth ( localPlayer ) < 50 then
						    if Kit_Vida_02 > 0 then
						        setElementHealth ( localPlayer, 100 )
								setElementData ( localPlayer, "AirNewSCR_Inventario_Kit_Vida", Kit_Vida_02 - 1 )
						    else
						        triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você não Possui Kit(s) de Vida no Inventario!", "Erro" )
						    end
						else
						    triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você só pode Utilizar o Kit de Vida com menos de 50% de Vida!", "Erro" )
						end
					end
					setElementData ( localPlayer, "AirNewSCR_Selecionado", nil )
			    end
			end
		end
	end
end
addEventHandler ( "onClientClick", root, Click_AirNewSCR_Outros )

--[[function Mostrar_AirNewSCR_FS ()
    if getElementData ( localPlayer, "AirNewSCR_Logado" ) == "Sim" then
	    local AirNewSCR_Fome = getElementData ( localPlayer, "AirNewSCR_Fome" )
		local AirNewSCR_Sede = getElementData ( localPlayer, "AirNewSCR_Sede" )
        dxDrawLine(x*1260 - 1, y*713 - 1, x*1260 - 1, y*728, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*1360, y*713 - 1, x*1260 - 1, y*713 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*1260 - 1, y*728, x*1360, y*728, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*1360, y*728, x*1360, y*713 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawRectangle(x*1260, y*713, x*100, y*15, tocolor(1, 179, 253, 45), false)
	    dxDrawRectangle(x*1260, y*713, x*AirNewSCR_Sede, y*15, tocolor(1, 179, 253, 95), false) -- Sede
	    dxDrawText("Sede", x*1260, y*713, x*1360, y*728, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
	    dxDrawLine(x*1150 - 1, y*713 - 1, x*1150 - 1, y*728, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*1250, y*713 - 1, x*1150 - 1, y*713 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*1150 - 1, y*728, x*1250, y*728, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawLine(x*1250, y*728, x*1250, y*713 - 1, tocolor(0, 0, 0, 255), x*1, false)
        dxDrawRectangle(x*1150, y*713, x*100, y*15, tocolor(246, 125, 7, 45), false)
    	dxDrawRectangle(x*1150, y*713, x*AirNewSCR_Fome, y*15, tocolor(246, 125, 7, 95), false) -- Fome
        dxDrawText("Fome", x*1150, y*713, x*1250, y*728, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
	end
end
addEventHandler ( "onClientRender", getRootElement(), Mostrar_AirNewSCR_FS )--]]

Checkbox_Agua = guiCreateCheckBox(x*853, y*294, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_Agua, false )
Checkbox_Refrigerante = guiCreateCheckBox(x*853, y*317, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_Refrigerante, false )
Checkbox_Suco = guiCreateCheckBox(x*853, y*340, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_Suco, false )
Checkbox_X_Bacon = guiCreateCheckBox(x*853, y*363, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_X_Bacon, false )
Checkbox_X_Salada = guiCreateCheckBox(x*853, y*385, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_X_Salada, false )
Checkbox_X_Burguer_Cheddar = guiCreateCheckBox(x*853, y*407, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_X_Burguer_Cheddar, false )
Checkbox_X_Tudo = guiCreateCheckBox(x*853, y*429, x*20, y*18, "", false, false)
guiSetVisible( Checkbox_X_Tudo, false )
	
function FastFood_AirNewSCR ()
    dxDrawRectangle(x*444, y*222, x*478, y*324, tocolor(0, 0, 0, 100), false) -- Fundo
    dxDrawRectangle(x*444, y*226, x*478, y*28, tocolor(0, 0, 0, 100), false) -- Barra Titulo
    dxDrawText("Fast-food", x*444, y*226, x*922, y*254, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
    dxDrawRectangle(x*478, y*294, x*411, y*18, tocolor(1, 179, 253, 100), false) -- 01 (Agua)
    dxDrawRectangle(x*478, y*317, x*411, y*18, tocolor(1, 179, 253, 100), false) -- 02 (Refrigerante)
    dxDrawRectangle(x*478, y*340, x*411, y*18, tocolor(1, 179, 253, 100), false) -- 03 (Suco)
    dxDrawRectangle(x*478, y*363, x*411, y*18, tocolor(246, 125, 7, 100), false) -- 04 (X-Bacon)
    dxDrawRectangle(x*478, y*385, x*411, y*18, tocolor(246, 125, 7, 100), false) -- 05 (X-Salada)
    dxDrawRectangle(x*478, y*407, x*411, y*18, tocolor(246, 125, 7, 100), false) -- 06 (X-Burguer Cheddar)
    dxDrawRectangle(x*478, y*429, x*411, y*18, tocolor(246, 125, 7, 100), false) -- 07 (X-Tudo)
    dxDrawText("Agua Mineral sem Gás 1.5 Litros", x*502, y*294, x*889, y*312, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("Refrigerante Coca-Cola 500ml", x*502, y*317, x*889, y*335, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("Suco de Laranja Natural 900ml", x*502, y*340, x*889, y*358, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("X-Bacon", x*502, y*363, x*889, y*381, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
	dxDrawText("X-Salada", x*502, y*385, x*889, y*403, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("X-Burguer Cheddar", x*502, y*407, x*889, y*425, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("X-Tudo Completo", x*502, y*429, x*889, y*447, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
	local Quantidade_Agua = getElementData ( localPlayer, "AirNewSCR_Inventario_Agua" ) or 0
	local Quantidade_Refrigerante = getElementData ( localPlayer, "AirNewSCR_Inventario_Refrigerante" ) or 0
	local Quantidade_Suco = getElementData ( localPlayer, "AirNewSCR_Inventario_Suco" ) or 0
	local Quantidade_X_Bacon = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Bacon" ) or 0
	local Quantidade_X_Salada = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Salada" ) or 0
	local Quantidade_X_Burguer_Cheddar = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Burguer_Cheddar" ) or 0
	local Quantidade_X_Tudo = getElementData ( localPlayer, "AirNewSCR_Inventario_X_Tudo" ) or 0
	dxDrawText("["..Quantidade_Agua.."/"..Limite_de_Tudo.."] - ( $"..Valor_Agua.." )", x*756, y*294, x*889, y*312, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("["..Quantidade_Refrigerante.."/"..Limite_de_Tudo.."] - ( $"..Valor_Refrigerante.." )", x*756, y*317, x*889, y*335, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("["..Quantidade_Suco.."/"..Limite_de_Tudo.."] - ( $"..Valor_Suco.." )", x*756, y*340, x*889, y*358, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("["..Quantidade_X_Bacon.."/"..Limite_de_Tudo.."] - ( $"..Valor_X_Bacon.." )", x*756, y*363, x*889, y*381, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("["..Quantidade_X_Salada.."/"..Limite_de_Tudo.."] - ( $"..Valor_X_Salada.." )", x*756, y*385, x*889, y*403, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("["..Quantidade_X_Burguer_Cheddar.."/"..Limite_de_Tudo.."] - ( $"..Valor_X_Burguer_Cheddar.." )", x*756, y*407, x*889, y*425, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
    dxDrawText("["..Quantidade_X_Tudo.."/"..Limite_de_Tudo.."] - ( $"..Valor_X_Tudo.." )", x*756, y*429, x*889, y*447, tocolor(255, 255, 255, 255), x*1.00, "default", "left", "center", false, false, false, false, false)
	if Posicao_Mouse_AirNewSCR ( x*735, y*486, x*154, y*18 ) then
	    dxDrawRectangle( x*735, y*486, x*154, y*18, tocolor(249, 175, 95, 75), false)
	else
	    dxDrawRectangle( x*735, y*486, x*154, y*18, tocolor(94, 252, 73, 75), false)
	end
    dxDrawText("Finalizar Compra", x*735, y*486, x*889, y*504, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
	SomaTotal = 0
    if guiCheckBoxGetSelected ( Checkbox_Agua ) then
        SomaTotal = SomaTotal + Valor_Agua
	end
    if guiCheckBoxGetSelected ( Checkbox_Refrigerante ) then
        SomaTotal = SomaTotal + Valor_Refrigerante
	end
	if guiCheckBoxGetSelected ( Checkbox_Suco ) then
	    SomaTotal = SomaTotal + Valor_Suco
	end
	if guiCheckBoxGetSelected ( Checkbox_X_Bacon ) then
	    SomaTotal = SomaTotal + Valor_X_Bacon
	end
	if guiCheckBoxGetSelected ( Checkbox_X_Salada ) then
	    SomaTotal = SomaTotal + Valor_X_Salada
	end
	if guiCheckBoxGetSelected ( Checkbox_X_Burguer_Cheddar ) then
	    SomaTotal = SomaTotal + Valor_X_Burguer_Cheddar
	end
	if guiCheckBoxGetSelected ( Checkbox_X_Tudo ) then
	    SomaTotal = SomaTotal + Valor_X_Tudo
    end
	if SomaTotal == 0 then
	    dxDrawText("O Valor Total de sua compra é de $00.00", x*502, y*457, x*889, y*475, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
    else
	    dxDrawText("O Valor Total de sua compra é de $"..SomaTotal.."", x*502, y*457, x*889, y*475, tocolor(255, 255, 255, 255), x*1.00, "default", "right", "center", false, false, false, false, false)
	end
	dxDrawText("Selecione o que deseja comprar e clique em \"Finalizar Compra\"", x*478, y*264, x*889, y*284, tocolor(255, 255, 255, 255), x*1.00, "default", "center", "center", false, false, false, false, false)
	dxDrawText("X", x*889 - 1, y*226 - 1, x*922 - 1, y*254 - 1, tocolor(0, 0, 0, 255), x*1.00, "default-bold", "center", "center", false, false, false, false, false)
    dxDrawText("X", x*889 + 1, y*226 - 1, x*922 + 1, y*254 - 1, tocolor(0, 0, 0, 255), x*1.00, "default-bold", "center", "center", false, false, false, false, false)
    dxDrawText("X", x*889 - 1, y*226 + 1, x*922 - 1, y*254 + 1, tocolor(0, 0, 0, 255), x*1.00, "default-bold", "center", "center", false, false, false, false, false)
    dxDrawText("X", x*889 + 1, y*226 + 1, x*922 + 1, y*254 + 1, tocolor(0, 0, 0, 255), x*1.00, "default-bold", "center", "center", false, false, false, false, false)
    if Posicao_Mouse_AirNewSCR ( x*889, y*226, x*33, y*28 ) then
	    dxDrawText("X", x*889, y*226, x*922, y*254, tocolor(219, 232, 75, 255), x*1.00, "default-bold", "center", "center", false, false, false, false, false)
	else
	    dxDrawText("X", x*889, y*226, x*922, y*254, tocolor(254, 54, 54, 255), x*1.00, "default-bold", "center", "center", false, false, false, false, false)
	end
end

function Sistema_Aumentar_FS_AirNewSCR ( )
    if getElementData ( localPlayer, "afkdate" ) == true or getElementData ( localPlayer, "Anti_Fome" ) == "Sim" then return end
    if getElementData ( localPlayer, "AirNewSCR_Logado" ) == "Sim" then
        local Fome = getElementData ( localPlayer, "AirNewSCR_Fome" )
		local Sede = getElementData ( localPlayer, "AirNewSCR_Sede" )
		if Sede > 0 then
		    setElementData ( localPlayer, "AirNewSCR_Sede", Sede - 0.5 ) -- 6 Horas
		else
		    setElementHealth ( localPlayer, 0 )
			setElementData ( localPlayer, "AirNewSCR_Sede", 10 )
			triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você morreu de Sede, Vá até um Fast-Food e Evite de Morrer Novamente!", "Aviso" )
		end
		if Fome > 0 then
            setElementData ( localPlayer, "AirNewSCR_Fome", Fome - 1 ) -- 3 Horas
		else
		    setElementHealth ( localPlayer, 0 )
			setElementData ( localPlayer, "AirNewSCR_Fome", 10 )
			triggerServerEvent ( "AirNewSCR_Exports_Mensagem", localPlayer, "Você morreu de Fome, Vá até um Fast-Food e Evite de Morrer Novamente!", "Aviso" )
		end
	end
end
setTimer ( Sistema_Aumentar_FS_AirNewSCR, 108000, 0 )

function AirNewSCR_Abrir ()
	if DX_AirNewSCR_FastFood == false then
		showCursor ( true )
		showChat ( false )
		DX_AirNewSCR_FastFood = true
		addEventHandler ( "onClientRender", getRootElement(), FastFood_AirNewSCR )
		playSoundFrontEnd ( 1 )
	    guiSetVisible( Checkbox_Agua, true )
		guiCheckBoxSetSelected ( Checkbox_Agua, false )
	    guiSetVisible( Checkbox_Refrigerante, true )
		guiCheckBoxSetSelected ( Checkbox_Refrigerante, false )
	    guiSetVisible( Checkbox_Suco, true )
		guiCheckBoxSetSelected ( Checkbox_Suco, false )
	    guiSetVisible( Checkbox_X_Bacon, true )
		guiCheckBoxSetSelected ( Checkbox_X_Bacon, false )
	    guiSetVisible( Checkbox_X_Salada, true )
		guiCheckBoxSetSelected ( Checkbox_X_Salada, false )
	    guiSetVisible( Checkbox_X_Burguer_Cheddar, true )
		guiCheckBoxSetSelected ( Checkbox_X_Burguer_Cheddar, false )
	    guiSetVisible( Checkbox_X_Tudo, true )
		guiCheckBoxSetSelected ( Checkbox_X_Tudo, false )
	end
end
addEvent( "AirNewSCR_Abrir_FS", true )
addEventHandler( "AirNewSCR_Abrir_FS", localPlayer, AirNewSCR_Abrir )

function AirNewSCR_Fechar ()
    if DX_AirNewSCR_FastFood == true then
		showCursor ( false )
		showChat ( true )
		DX_AirNewSCR_FastFood = false
	    guiSetVisible( Checkbox_Agua, false )
	    guiSetVisible( Checkbox_Refrigerante, false )
	    guiSetVisible( Checkbox_Suco, false )
	    guiSetVisible( Checkbox_X_Bacon, false )
	    guiSetVisible( Checkbox_X_Salada, false )
	    guiSetVisible( Checkbox_X_Burguer_Cheddar, false )
	    guiSetVisible( Checkbox_X_Tudo, false )
		removeEventHandler ( "onClientRender", getRootElement(), FastFood_AirNewSCR )
		playSoundFrontEnd ( 2 )
	end
end
addEvent( "AirNewSCR_Fechar_FS", true )
addEventHandler( "AirNewSCR_Fechar_FS", localPlayer, AirNewSCR_Fechar )


function Click_AirNewSCR ( _,state )
    if DX_AirNewSCR_FastFood == true then
        if state == "down" then
		    if Posicao_Mouse_AirNewSCR ( x*889, y*226, x*33, y*28 ) then
			    AirNewSCR_Fechar () -- Fechar
			elseif Posicao_Mouse_AirNewSCR ( x*735, y*486, x*154, y*18 ) then
			    SomaTotal = 0
    		    if guiCheckBoxGetSelected ( Checkbox_Agua ) then
    		        SomaTotal = SomaTotal + Valor_Agua
					Pedido_01 = "Sim"
				else
				    Pedido_01 = "Não"
			    end
    		    if guiCheckBoxGetSelected ( Checkbox_Refrigerante ) then
    		        SomaTotal = SomaTotal + Valor_Refrigerante
					Pedido_02 = "Sim"
				else
				    Pedido_02 = "Não"
			    end
			    if guiCheckBoxGetSelected ( Checkbox_Suco ) then
			        SomaTotal = SomaTotal + Valor_Suco
					Pedido_03 = "Sim"
				else
				    Pedido_03 = "Não"
			    end
			    if guiCheckBoxGetSelected ( Checkbox_X_Bacon ) then
			        SomaTotal = SomaTotal + Valor_X_Bacon
					Pedido_04 = "Sim"
				else
				    Pedido_04 = "Não"
			    end
			    if guiCheckBoxGetSelected ( Checkbox_X_Salada ) then
			        SomaTotal = SomaTotal + Valor_X_Salada
					Pedido_05 = "Sim"
				else
				    Pedido_05 = "Não"
			    end
			    if guiCheckBoxGetSelected ( Checkbox_X_Burguer_Cheddar ) then
			        SomaTotal = SomaTotal + Valor_X_Burguer_Cheddar
					Pedido_06 = "Sim"
				else
				    Pedido_06 = "Não"
			    end
			    if guiCheckBoxGetSelected ( Checkbox_X_Tudo ) then
			        SomaTotal = SomaTotal + Valor_X_Tudo
					Pedido_07 = "Sim"
				else
				    Pedido_07 = "Não"
			    end
				triggerServerEvent ( "AirNewSCR_Finalizar_Compra_01", getLocalPlayer(), Pedido_01, Pedido_02, Pedido_03, Pedido_04, Pedido_05, Pedido_06, Pedido_07, SomaTotal )
				AirNewSCR_Fechar () -- Fechar
			end
		end
	end
end
addEventHandler ( "onClientClick", root, Click_AirNewSCR )

function Posicao_Mouse_AirNewSCR ( x, y, w, h )
	if not isCursorShowing() then
		return false
	end
	local mx, my = getCursorPosition ()
	local fullx, fully = guiGetScreenSize ()
	cursorx, cursory = mx*fullx, my*fully
	if cursorx > x and cursorx < x + w and cursory > y and cursory < y + h then
		return true
	else
		return false
	end
end