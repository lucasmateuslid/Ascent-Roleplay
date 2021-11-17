
addEventHandler('onClientResourceStart',resourceRoot,function ()
txd = engineLoadTXD( 'renZ_lira.txd' )
engineImportTXD( txd, 310 )
dff = engineLoadDFF('renZ_lira.dff', 310)
engineReplaceModel( dff, 310 )
end)