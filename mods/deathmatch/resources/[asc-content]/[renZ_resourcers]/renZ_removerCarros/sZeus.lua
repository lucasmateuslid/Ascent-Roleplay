--======================================================--
--===== FUNÇÃO PARA DELETAR OS CARROS SEM PLAYERS ======--
--======================================================--


setTimer( function()
    for _, carro in ipairs(getElementsByType("vehicle")) do
        local jogadores = getVehicleOccupant(carro)
        if not jogadores then
            destroyElement(carro)
            exports["infobox"]:addBox(source, "success", "Todos os carros desocupados foram removidos do servidor.")
            restartResource(getThisResource())
            outputDebugString ( "O resource de Deletas carros vazios foi reiniciado Automaticamente para evitar bugs." )
        end
    end
end, Minutos*60000, 0)


--======================================================--
--====== AVISO PARA QUANDO FOR DELETAR OS CARROS =======--
--======================================================--

setTimer( function(source)
    exports["infobox"]:addBox(source, "info", "Os carros serão deletados dentro de 1 Minuto.")
end, Minutos*60000-58000, 0, 60000)

addCommandHandler("res", function(source)
	exports["infobox"]:addBox(source, "info", "info test")
end)
