addEventHandler('onClientResourceStart',resourceRoot,function ()
-- Trail - 597
txd = engineLoadTXD( 'renZ_Trail.txd' )
engineImportTXD( txd, 597)
dff = engineLoadDFF('renZ_Trail.dff', 597)
engineReplaceModel( dff, 597)
end)
