
Dinheiroganho = 12000


---======================== Players Minimos On para receber o Salario ========
PlayersM = 10  --- Lembrando Que o script Original so da o Pagamento com mas de 10 on


---======================== ACL Para poder dar /trabalhar ==================
Grupo = "Policial"   --- Deixe a ACL entre Aspas

--============================================================================





--XX======================================================================-- Corp 1
-------------- Marker Para entra em Serviço
pegarT = createMarker(2023.13745, -1411.13867, 16.99219 -1, "cylinder", 1.1,255,255,255,50)
createPickup(-2409.32764, -600.28540, 132.64844 , 3, 1247, 1)
------------------------------------------


function salariop(player)
if isElementWithinMarker(player, pegarT) then
if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(player)), aclGetGroup ( Grupo )) then
if getElementData(player, "TrabalhoPolicial") then
setElementData(player, "TrabalhoPolicial", false)
exports["infobox"]:addBox(player, "info", "Você saiu em serviço                   ")
setElementModel(player, 0)
else
setElementData(player, "TrabalhoPolicial", true)
exports["infobox"]:addBox(player, "info", "Você entrou em serviço               ")
setElementModel(player, 283)
end
else
    exports["infobox"]:addBox(player, "error", "Você não tem permissão para usar esse marker")
end
end
end


addCommandHandler("trabalhar", salariop)


function salario (thePlayer)
    for i,player in ipairs(getElementsByType("player")) do
        if ( player ) then
                    if getElementData(player, "TrabalhoPolicial") then
					local players = getPlayerCount()
					if players >= PlayersM then

                            givePlayerMoney(player,Dinheiroganho)

							exports["infobox"]:addBox(player, "info", "Você Recebeu Seu Salário pagamento 12,000")

							else
                            exports["infobox"]:addBox(player, "info", "Você não recebeu seu salario por não ter mais de 10 player online")
							end
                    end
                end
        end
    end
setTimer(salario,6000000,0)
--------------------------------------------
addEventHandler("onMarkerHit", pegarT,

function(player)
    if getElementType(player) == "player" then
	exports["infobox"]:addBox(player, "info", "Digite /trabalhar para entrar em serviço")
    end
end)
---==============================================================================================================================================================XX
