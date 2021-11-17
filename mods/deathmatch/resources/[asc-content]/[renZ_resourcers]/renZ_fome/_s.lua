--[[



 ################################################
 #                                              #
 #              Script Criado Por               #
 #           FACEBOOK.COM/AIRNEWSCR             #
 #                                              #
 #                                              #
 ################################################



--]]

Limite_de_Tudo = 5

Valor_Agua = 2.00
Valor_Refrigerante = 4.00
Valor_Suco = 8.00
Valor_X_Bacon = 10.00
Valor_X_Salada = 11.00
Valor_X_Burguer_Cheddar = 15.00
Valor_X_Tudo = 19.00

function AirNewSCR_Efetuar_Compra ( Pedido_01, Pedido_02, Pedido_03, Pedido_04, Pedido_05, Pedido_06, Pedido_07, SomaTotal )
    if getPlayerMoney ( source ) < SomaTotal then
	    return outputChatBox("Você não possui dinheiro Suficiente!",source,255,255,255,true)
	end
    if Pedido_01 == "Sim" then
        local Pedido_01_Data = getElementData ( source, "AirNewSCR_Inventario_Agua" ) or 0
		if Pedido_01_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_Agua
		else
            setElementData ( source, "AirNewSCR_Inventario_Agua", Pedido_01_Data + 1 )
		end
	end
	if Pedido_02 == "Sim" then
        local Pedido_02_Data = getElementData ( source, "AirNewSCR_Inventario_Refrigerante" ) or 0
		if Pedido_02_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_Refrigerante
		else
            setElementData ( source, "AirNewSCR_Inventario_Refrigerante", Pedido_02_Data + 1 )
		end
	end
	if Pedido_03 == "Sim" then
        local Pedido_03_Data = getElementData ( source, "AirNewSCR_Inventario_Suco" ) or 0
		if Pedido_03_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_Suco
		else
            setElementData ( source, "AirNewSCR_Inventario_Suco", Pedido_03_Data + 1 )
		end
	end
	if Pedido_04 == "Sim" then
        local Pedido_04_Data = getElementData ( source, "AirNewSCR_Inventario_X_Bacon" ) or 0
		if Pedido_04_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_X_Bacon
		else
            setElementData ( source, "AirNewSCR_Inventario_X_Bacon", Pedido_04_Data + 1 )
		end
	end
	if Pedido_05 == "Sim" then
        local Pedido_05_Data = getElementData ( source, "AirNewSCR_Inventario_X_Salada" ) or 0
		if Pedido_05_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_X_Salada
		else
            setElementData ( source, "AirNewSCR_Inventario_X_Salada", Pedido_05_Data + 1 )
		end
	end
	if Pedido_06 == "Sim" then
        local Pedido_06_Data = getElementData ( source, "AirNewSCR_Inventario_X_Burguer_Cheddar" ) or 0
		if Pedido_06_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_X_Burguer_Cheddar
		else
            setElementData ( source, "AirNewSCR_Inventario_X_Burguer_Cheddar", Pedido_06_Data + 1 )
		end
	end
	if Pedido_07 == "Sim" then
        local Pedido_07_Data = getElementData ( source, "AirNewSCR_Inventario_X_Tudo" ) or 0
		if Pedido_07_Data == Limite_de_Tudo then
		    SomaTotal = SomaTotal - Valor_X_Tudo
		else
            setElementData ( source, "AirNewSCR_Inventario_X_Tudo", Pedido_07_Data + 1 )
		end
	end
	outputChatBox("Você gastou um Total de $"..SomaTotal.." na Lanchonete!",source,255,255,255,true)
	takePlayerMoney ( source, SomaTotal )
end
addEvent( "AirNewSCR_Finalizar_Compra_01", true )
addEventHandler( "AirNewSCR_Finalizar_Compra_01", getRootElement(), AirNewSCR_Efetuar_Compra )

function AirNewSCR_Efetuar_Compra_Uti ( Produto, Valor_Produto )
    if getPlayerMoney ( source ) < Valor_Produto then
	    return outputChatBox("Você não possui dinheiro Suficiente!",source,255,255,255,true)
	end
	if Produto == "Kit(s) de Reparo" then
	    local Kit_Reparo = getElementData ( source, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
		setElementData ( source, "AirNewSCR_Inventario_Kit_Reparo", Kit_Reparo + 1 )
	    takePlayerMoney ( source, Valor_Produto )
	elseif Produto == "Kit(s) de Vida" then
	    local Kit_Vida = getElementData ( source, "AirNewSCR_Inventario_Kit_Vida" ) or 0
		setElementData ( source, "AirNewSCR_Inventario_Kit_Vida", Kit_Vida + 1 )
		takePlayerMoney ( source, Valor_Produto )
	end
	outputChatBox("Você comprou um "..Produto.." no Valor de $"..Valor_Produto.." na Loja de Utilitarios!",source,255,255,255,true)
end
addEvent( "AirNewSCR_Finalizar_Compra_02", true )
addEventHandler( "AirNewSCR_Finalizar_Compra_02", getRootElement(), AirNewSCR_Efetuar_Compra_Uti )

function Kit_de_Reparo ()
    if isPedInVehicle ( source ) then
		local seat = getPedOccupiedVehicleSeat ( source )
		if seat == 0 then			
			local vh = getPedOccupiedVehicle ( source )
			if isElement ( vh ) then
				fixVehicle ( vh )
				if getVehicleEngineState ( vh ) == false then
				    setVehicleEngineState ( vh, true )
				    setVehicleDamageProof ( vh, false )
				end
			end
		end
	end
end
addEvent( "AirNewSCR_Kit_Reparo", true )
addEventHandler( "AirNewSCR_Kit_Reparo", getRootElement(), Kit_de_Reparo )

--- Salvamento / Carregamento ---

addEventHandler ( "onPlayerLogin", root,
  function ( _, acc )
	setTimer ( Carregar_AirNewSCR_FS, 50, 1, acc )
  end
)

function Carregar_AirNewSCR_FS ( conta )
	if not isGuestAccount ( conta ) then
		if conta then	
			local source = getAccountPlayer ( conta )
			setElementData ( source, "AirNewSCR_Logado", "Sim" ) -- Confirmação de Login
			local AirNewSCR_Fome = getAccountData ( conta, "AirNewSCR_Fome" ) or 100
			setElementData ( source, "AirNewSCR_Fome", AirNewSCR_Fome )
			local AirNewSCR_Sede = getAccountData ( conta, "AirNewSCR_Sede" ) or 100
			setElementData ( source, "AirNewSCR_Sede", AirNewSCR_Sede )
			local AirNewSCR_Entrada = getAccountData ( conta, "AirNewSCR_Entrada" ) or 0
			setElementData ( source, "AirNewSCR_Entrada", AirNewSCR_Entrada )
			local AirNewSCR_Entrada_Uti = getAccountData ( conta, "AirNewSCR_Entrada_Uti" ) or 0
			setElementData ( source, "AirNewSCR_Entrada_Uti", AirNewSCR_Entrada_Uti )
			local AirNewSCR_Inventario_Agua = getAccountData ( conta, "AirNewSCR_Inventario_Agua" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_Agua", AirNewSCR_Inventario_Agua )
			local AirNewSCR_Inventario_Refrigerante = getAccountData ( conta, "AirNewSCR_Inventario_Refrigerante" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_Refrigerante", AirNewSCR_Inventario_Refrigerante )
			local AirNewSCR_Inventario_Suco = getAccountData ( conta, "AirNewSCR_Inventario_Suco" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_Suco", AirNewSCR_Inventario_Suco )
			local AirNewSCR_Inventario_X_Bacon = getAccountData ( conta, "AirNewSCR_Inventario_X_Bacon" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_X_Bacon", AirNewSCR_Inventario_X_Bacon )
			local AirNewSCR_Inventario_X_Salada = getAccountData ( conta, "AirNewSCR_Inventario_X_Salada" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_X_Salada", AirNewSCR_Inventario_X_Salada )
			local AirNewSCR_Inventario_X_Burguer_Cheddar = getAccountData ( conta, "AirNewSCR_Inventario_X_Burguer_Cheddar" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_X_Burguer_Cheddar", AirNewSCR_Inventario_X_Burguer_Cheddar )
			local AirNewSCR_Inventario_X_Tudo = getAccountData ( conta, "AirNewSCR_Inventario_X_Tudo" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_X_Tudo", AirNewSCR_Inventario_X_Tudo )
			local AirNewSCR_Inventario_Kit_Reparo = getAccountData ( conta, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_Kit_Reparo", AirNewSCR_Inventario_Kit_Reparo )
			local AirNewSCR_Inventario_Kit_Vida = getAccountData ( conta, "AirNewSCR_Inventario_Kit_Vida" ) or 0
			setElementData ( source, "AirNewSCR_Inventario_Kit_Vida", AirNewSCR_Inventario_Kit_Vida )
		end
	end	
end

function Iniciar_FS_Resource ( res )
	if res == getThisResource ( ) then
		for i, player in ipairs(getElementsByType("player")) do
			local acc = getPlayerAccount ( player )
			if not isGuestAccount ( acc ) then
				Carregar_AirNewSCR_FS ( acc )
			end
		end
	end
end
addEventHandler ( "onResourceStart", getRootElement ( ), Iniciar_FS_Resource )

function Salvar_AirNewSCR_FS ( conta )
	if conta then
		local source = getAccountPlayer ( conta )
		local AirNewSCR_Fome = getElementData ( source, "AirNewSCR_Fome" ) or 100
		setAccountData ( conta, "AirNewSCR_Fome", AirNewSCR_Fome )
		local AirNewSCR_Sede = getElementData ( source, "AirNewSCR_Sede" ) or 100
		setAccountData ( conta, "AirNewSCR_Sede", AirNewSCR_Sede )
		local AirNewSCR_Entrada = getElementData ( source, "AirNewSCR_Entrada" ) or 0
		setAccountData ( conta, "AirNewSCR_Entrada", AirNewSCR_Entrada )
		local AirNewSCR_Entrada_Uti = getElementData ( source, "AirNewSCR_Entrada_Uti" ) or 0
		setAccountData ( conta, "AirNewSCR_Entrada_Uti", AirNewSCR_Entrada_Uti )
        local AirNewSCR_Inventario_Agua = getElementData ( source, "AirNewSCR_Inventario_Agua" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_Agua", AirNewSCR_Inventario_Agua )
		local AirNewSCR_Inventario_Refrigerante = getElementData ( source, "AirNewSCR_Inventario_Refrigerante" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_Refrigerante", AirNewSCR_Inventario_Refrigerante )
		local AirNewSCR_Inventario_Suco = getElementData ( source, "AirNewSCR_Inventario_Suco" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_Suco", AirNewSCR_Inventario_Suco )
		local AirNewSCR_Inventario_X_Bacon = getElementData ( source, "AirNewSCR_Inventario_X_Bacon" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_X_Bacon", AirNewSCR_Inventario_X_Bacon )
		local AirNewSCR_Inventario_X_Salada = getElementData ( source, "AirNewSCR_Inventario_X_Salada" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_X_Salada", AirNewSCR_Inventario_X_Salada )
		local AirNewSCR_Inventario_X_Burguer_Cheddar = getElementData ( source, "AirNewSCR_Inventario_X_Burguer_Cheddar" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_X_Burguer_Cheddar", AirNewSCR_Inventario_X_Burguer_Cheddar )
		local AirNewSCR_Inventario_X_Tudo = getElementData ( source, "AirNewSCR_Inventario_X_Tudo" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_X_Tudo", AirNewSCR_Inventario_X_Tudo )
		local AirNewSCR_Inventario_Kit_Reparo = getElementData ( source, "AirNewSCR_Inventario_Kit_Reparo" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_Kit_Reparo", AirNewSCR_Inventario_Kit_Reparo )
		local AirNewSCR_Inventario_Kit_Vida = getElementData ( source, "AirNewSCR_Inventario_Kit_Vida" ) or 0
		setAccountData ( conta, "AirNewSCR_Inventario_Kit_Vida", AirNewSCR_Inventario_Kit_Vida )
	end
end

function Desligar_AirNewSCR_FS ( res )
    if res == getThisResource ( ) then
		for i, player in ipairs(getElementsByType("player")) do
			local acc = getPlayerAccount ( player )
			if not isGuestAccount ( acc ) then
				Salvar_AirNewSCR_FS ( acc )
			end
		end
	end
end 
addEventHandler ( "onResourceStop", getRootElement(), Desligar_AirNewSCR_FS )

function Sair_AirNewSCR_Servidor ( quitType )
	local acc = getPlayerAccount(source)
	if not isGuestAccount ( acc ) then
		if acc then
			Salvar_AirNewSCR_FS ( acc )
		end
	end
end
addEventHandler ( "onPlayerQuit", getRootElement(), Sair_AirNewSCR_Servidor )

local Tamanho, R, G, B, Alpha = 1.2, 255, 255, 255, 75

-- // -- FastFood Abaixo -- // --

local FastFood = createMarker ( 374.76648, -119.22549, 1001.49951 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Dentro da Pizzaria
setElementInterior ( FastFood, 5 )

local Entrada_01 = createMarker ( 2104.78149, -1806.51270, 13.55469 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Entrada Pizza (LS)
local Entrada_01_Blip = createBlipAttachedTo ( Entrada_01, 29 )
setBlipVisibleDistance ( Entrada_01_Blip, 150 )

local Entrada_02 = createMarker ( 2332.36743, 75.11456, 26.62098 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Entrada Pizza Palomino Creek >
local Entrada_02_Blip = createBlipAttachedTo ( Entrada_02, 29 )
setBlipVisibleDistance ( Entrada_02_Blip, 150 )

local Entrada_03 = createMarker ( 1367.18225, 248.51717, 19.56693 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Monthgomery
local Entrada_03_Blip = createBlipAttachedTo ( Entrada_03, 29 )
setBlipVisibleDistance ( Entrada_03_Blip, 150 )

local Entrada_04 = createMarker ( -1721.33093, 1359.71289, 7.18532 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Esplanade North (SF)
local Entrada_04_Blip = createBlipAttachedTo ( Entrada_04, 29 )
setBlipVisibleDistance ( Entrada_04_Blip, 150 )

local Entrada_05 = createMarker ( -1808.42517, 945.58209, 24.89063 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Financial (SF)
local Entrada_05_Blip = createBlipAttachedTo ( Entrada_05, 29 )
setBlipVisibleDistance ( Entrada_05_Blip, 150 )

local Entrada_06 = createMarker ( 2351.85938, 2533.16479, 10.82031 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Roca Escalante (LV)
local Entrada_06_Blip = createBlipAttachedTo ( Entrada_06, 29 )
setBlipVisibleDistance ( Entrada_06_Blip, 150 )

local Entrada_07 = createMarker ( 203.47427, -202.32063, 1.57813 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Blueberry
local Entrada_07_Blip = createBlipAttachedTo ( Entrada_07, 29 )
setBlipVisibleDistance ( Entrada_07_Blip, 150 )

local Saida_01 = createMarker ( 372.30219, -133.13411, 1001.49219 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Saida Pizzaria
setElementInterior ( Saida_01, 5 )

-- // -- Utilitarios Abaixo -- // --

local Utilitarios = createMarker ( -2237.04028, 130.47052, 1035.41406 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Dentro Utilitarios
setElementInterior ( Utilitarios, 6 )

local Entrada_Uti_01 = createMarker ( 875.85657, -1565.00342, 13.53343 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Los Santos
local Entrada_Uti_01_Blip = createBlipAttachedTo ( Entrada_Uti_01, 47 )
setBlipVisibleDistance ( Entrada_Uti_01_Blip, 150 )

local Entrada_Uti_02 = createMarker ( -2242.15967, 128.55904, 35.32031 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- San Fierro
local Entrada_Uti_02_Blip = createBlipAttachedTo ( Entrada_Uti_02, 47 )
setBlipVisibleDistance ( Entrada_Uti_02_Blip, 150 )

local Entrada_Uti_03 = createMarker ( 2194.70239, 1990.98083, 12.29688 - 1, "cylinder", Tamanho, R, G, B, Alpha ) -- Las Venturas
local Entrada_Uti_03_Blip = createBlipAttachedTo ( Entrada_Uti_03, 47 )
setBlipVisibleDistance ( Entrada_Uti_03_Blip, 150 )

local Saida_02 = createMarker ( -2240.71387, 137.20779, 1035.41406 - 1,  "cylinder", Tamanho, R, G, B, Alpha ) -- Saida Utilitarios
setElementInterior ( Saida_02, 6 )

function AirNewSCR_Marker_Entrar ( marker, md )
	if md then
        if marker == Entrada_01 or marker == Entrada_02 or marker == Entrada_03 or marker == Entrada_04 or marker == Entrada_05 or marker == Entrada_06 or marker == Entrada_07 then
		    if not isPedInVehicle ( source ) then
                setTimer ( setElementInterior, 400, 1, source, 5 )
                setTimer ( setElementDimension, 400, 1, source, 0 )
                setTimer ( setElementPosition, 400, 1, source, 372.30219, -133.13411 + 1.5, 1001.49219 )
                setTimer ( setElementRotation, 900, 1, source, 0, 0, 0 )
                fadeCamera ( source, false, 0.1, 0, 0, 0 )   
                setTimer ( fadeCamera, 900, 1, source , true, 0.5 )
                setTimer ( setCameraTarget, 900, 1, source )
				if marker == Entrada_01 then
				    setElementData ( source, "AirNewSCR_Entrada", 1 )
				elseif marker == Entrada_02 then
				    setElementData ( source, "AirNewSCR_Entrada", 2 )
				elseif marker == Entrada_03 then
				    setElementData ( source, "AirNewSCR_Entrada", 3 )
				elseif marker == Entrada_04 then
				    setElementData ( source, "AirNewSCR_Entrada", 4 )
				elseif marker == Entrada_05 then
				    setElementData ( source, "AirNewSCR_Entrada", 5 )
				elseif marker == Entrada_06 then
				    setElementData ( source, "AirNewSCR_Entrada", 6 )
				elseif marker == Entrada_07 then
				    setElementData ( source, "AirNewSCR_Entrada", 7 )
				end
			end
		end
		if marker == Saida_01 then
		    if not isPedInVehicle ( source ) then
                setTimer ( setElementInterior, 400, 1, source, 0 )
                setTimer ( setElementDimension, 400, 1, source, 0 )
				if getElementData ( source, "AirNewSCR_Entrada" ) == 1 then
                    setTimer ( setElementPosition, 400, 1, source, 2104.78149 - 1.5, -1806.51270, 13.55469 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 90 )
				elseif getElementData ( source, "AirNewSCR_Entrada" ) == 2 then
				    setTimer ( setElementPosition, 400, 1, source, 2332.36743 + 1.5, 75.11456, 26.62098 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 270 )
				elseif getElementData ( source, "AirNewSCR_Entrada" ) == 3 then
				    setTimer ( setElementPosition, 400, 1, source, 1366.15173, 248.95653, 19.56693 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 65 )
				elseif getElementData ( source, "AirNewSCR_Entrada" ) == 4 then
				    setTimer ( setElementPosition, 400, 1, source, -1722.57056, 1359.80823, 7.18750 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 90 )
				elseif getElementData ( source, "AirNewSCR_Entrada" ) == 5 then
				    setTimer ( setElementPosition, 400, 1, source, -1807.55688, 944.61932, 24.89063 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 225 )
				elseif getElementData ( source, "AirNewSCR_Entrada" ) == 6 then
				    setTimer ( setElementPosition, 400, 1, source, 2351.85938, 2533.16479 - 1, 10.82031 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 180 )
				elseif getElementData ( source, "AirNewSCR_Entrada" ) == 7 then
				    setTimer ( setElementPosition, 400, 1, source, 203.47427, -202.32063 - 1, 1.57813 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 180 )
				end
                fadeCamera ( source, false, 0.1, 0, 0, 0 )   
                setTimer ( fadeCamera, 900, 1, source , true, 0.5 )
                setTimer ( setCameraTarget, 900, 1, source )
			end
		end
		if marker == FastFood then
		    if not isPedInVehicle ( source ) then
		        triggerClientEvent ( source, "AirNewSCR_Abrir_FS", root )
			end
		elseif marker == Utilitarios then
		    if not isPedInVehicle ( source ) then
			    triggerClientEvent ( source, "AirNewSCR_Abrir_Uti", root )
			end
		end
        if marker == Entrada_Uti_01 or marker == Entrada_Uti_02 or marker == Entrada_Uti_03 then
		    if not isPedInVehicle ( source ) then
                setTimer ( setElementInterior, 400, 1, source, 6 )
                setTimer ( setElementDimension, 400, 1, source, 0 )
                setTimer ( setElementPosition, 400, 1, source, -2240.71387 + 1, 137.20779, 1035.41406 )
                setTimer ( setElementRotation, 900, 1, source, 0, 0, 270 )
                fadeCamera ( source, false, 0.1, 0, 0, 0 )   
                setTimer ( fadeCamera, 900, 1, source , true, 0.5 )
                setTimer ( setCameraTarget, 900, 1, source )
				if marker == Entrada_Uti_01 then
				    setElementData ( source, "AirNewSCR_Entrada_Uti", 1 )
				elseif marker == Entrada_Uti_02 then
				    setElementData ( source, "AirNewSCR_Entrada_Uti", 2 )
				elseif marker == Entrada_Uti_03 then
				    setElementData ( source, "AirNewSCR_Entrada_Uti", 3 )
				end
			end
		end
		if marker == Saida_02 then
		    if not isPedInVehicle ( source ) then
                setTimer ( setElementInterior, 400, 1, source, 0 )
                setTimer ( setElementDimension, 400, 1, source, 0 )
				if getElementData ( source, "AirNewSCR_Entrada_Uti" ) == 1 then
                    setTimer ( setElementPosition, 400, 1, source, 876.36047, -1566.19800, 13.53908 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 205 )
				elseif getElementData ( source, "AirNewSCR_Entrada_Uti" ) == 2 then
				    setTimer ( setElementPosition, 400, 1, source, -2242.15967 - 1, 128.55904, 35.32031 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 90 )
				elseif getElementData ( source, "AirNewSCR_Entrada_Uti" ) == 3 then
				    setTimer ( setElementPosition, 400, 1, source, 2194.70239 - 1, 1990.98083, 12.29688 )
					setTimer ( setElementRotation, 900, 1, source, 0, 0, 90 )
				end
                fadeCamera ( source, false, 0.1, 0, 0, 0 )   
                setTimer ( fadeCamera, 900, 1, source , true, 0.5 )
                setTimer ( setCameraTarget, 900, 1, source )
			end
		end
    end
end
addEventHandler ( "onPlayerMarkerHit", getRootElement(), AirNewSCR_Marker_Entrar )

function AirNewSCR_Marker_Sair ( marker, md )
	if md then
		if marker == FastFood then
		    triggerClientEvent ( source, "AirNewSCR_Fechar_FS", root )
		elseif marker == Utilitarios then
		    triggerClientEvent ( source, "AirNewSCR_Fechar_Uti", root )
		end
    end
end
addEventHandler ( "onPlayerMarkerLeave", getRootElement(), AirNewSCR_Marker_Sair )

function setCargo(player)
    if player then
        local acc = getPlayerAccount ( player )
        if isGuestAccount ( acc ) then return end
        if isObjectInACLGroup("user."..getAccountName(getPlayerAccount(player)), aclGetGroup("Console")) then
            setElementData(player, "Anti_Fome", "Sim")
        elseif isObjectInACLGroup("user."..getAccountName(getPlayerAccount(player)), aclGetGroup("Admin")) then
            setElementData(player, "Anti_Fome", "Não")
        elseif isObjectInACLGroup("user."..getAccountName(getPlayerAccount(player)), aclGetGroup("Moderator")) then
            setElementData(player, "Anti_Fome", "Não")
        elseif isObjectInACLGroup("user."..getAccountName(getPlayerAccount(player)), aclGetGroup("Everyone")) then
            setElementData(player, "Anti_Fome", "Não")
        end
    end
end

setTimer(
function()
	for i, pl in pairs(getElementsByType("player")) do
		if pl ~= (false or nil) then
			setCargo(pl)
		end
	end
end,
3000,0)