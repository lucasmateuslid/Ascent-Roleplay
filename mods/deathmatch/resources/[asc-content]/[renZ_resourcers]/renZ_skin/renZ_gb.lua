
addEventHandler('onClientResourceStart',resourceRoot,function ()
txd = engineLoadTXD( 'renZ_gb.txd' )
engineImportTXD( txd, 107 )
dff = engineLoadDFF('renZ_gb.dff', 107)
engineReplaceModel( dff, 107 )
end)

