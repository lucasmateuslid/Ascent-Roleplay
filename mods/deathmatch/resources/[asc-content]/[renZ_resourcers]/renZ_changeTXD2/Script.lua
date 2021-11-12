function AndrixxClient ()
txd = engineLoadTXD("51palete.txd")
engineImportTXD(txd, 3095 )
txd = engineLoadTXD("51metal.txd")
engineImportTXD(txd, 3117 )
txd = engineLoadTXD("cj_office.txd")
engineImportTXD(txd, 2165 )
end
addEventHandler( "onClientResourceStart", resourceRoot, AndrixxClient )