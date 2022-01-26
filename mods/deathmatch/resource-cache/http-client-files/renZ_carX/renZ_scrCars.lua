local LOAD = {
	{txd = "renZ_Trail.txd", dff = "renZ_Trail.dff", id = 597},
	{txd = "renZ_Corolla.txd", dff = "renZ_Corolla.dff", id = 596},
	{txd = "renZ_cayenne.txd", dff = "renZ_cayenne.dff", id = 598},
	{txd = "renZ_Hilux.txd", dff = "renZ_Hilux.dff", id = 490},
  {txd = "renZ_rocam.txd", dff = "renZ_rocam.dff", id = 523},
	{txd = "renZ_Helicopter.txd", dff = "renZ_Helicopter.dff", id = 497},
	{txd = "renZ_m5.txd", dff = "renZ_m5.dff", id = 445},
	{txd = "renZ_cooper.txd", dff = "renZ_cooper.dff", id = 496},
	{txd = "renZ_eqc.txd", dff = "renZ_eqc.dff", id = 540},
	{txd = "renZ_540i.txd", dff = "renZ_540i.dff", id = 550}
}

addEventHandler("onClientResourceStart", resourceRoot,
	function()
		for _, v in ipairs(LOAD) do
			if v.txd then
				engineImportTXD(engineLoadTXD(v.txd), v.id)
			end
			if v.dff then
				engineReplaceModel(engineLoadDFF(v.dff), v.id)
			end
		end
	end
)
