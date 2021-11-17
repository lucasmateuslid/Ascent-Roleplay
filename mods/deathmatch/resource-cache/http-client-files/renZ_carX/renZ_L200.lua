addEventHandler('onClientResourceStart',resourceRoot,function ()
-- Cayenne - 598
txd = engineLoadTXD( 'renZ_L200.txd' )
engineImportTXD( txd, 599)
dff = engineLoadDFF('renZ_L200.dff', 599)
engineReplaceModel( dff, 599)
end)