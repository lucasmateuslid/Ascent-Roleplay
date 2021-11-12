addEventHandler('onClientResourceStart',resourceRoot,function ()
-- Corolla - 596
txd = engineLoadTXD( 'renZ_Corolla.txd' )
engineImportTXD( txd, 596)
dff = engineLoadDFF('renZ_Corolla.dff', 596)
engineReplaceModel( dff, 596)
end)
-- Trail - 597
