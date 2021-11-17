
addEventHandler('onClientResourceStart',resourceRoot,function ()
txd = engineLoadTXD( 'renZ_skin.txd' )
engineImportTXD( txd, 211 )
dff = engineLoadDFF('renZ_skin.dff', 211)
engineReplaceModel( dff, 211 )
end)