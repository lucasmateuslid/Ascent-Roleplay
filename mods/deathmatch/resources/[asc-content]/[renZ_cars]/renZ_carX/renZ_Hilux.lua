addEventHandler('onClientResourceStart',resourceRoot,function ()
-- Hilux - 490
txd = engineLoadTXD( 'renZ_Hilux.txd' )
engineImportTXD( txd, 490)
dff = engineLoadDFF('renZ_Hilux.dff', 490)
engineReplaceModel( dff, 490)
end)