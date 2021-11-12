addEventHandler('onClientResourceStart',resourceRoot,function ()
-- Cayenne - 598
txd = engineLoadTXD( 'renZ_cayenne.txd' )
engineImportTXD( txd, 598)
dff = engineLoadDFF('renZ_cayenne.dff', 598)
engineReplaceModel( dff, 598)
end)