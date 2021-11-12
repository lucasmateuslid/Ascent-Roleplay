function loadModelDff(file, id)
	engineReplaceModel(engineLoadDFF(file), id)
end

function loadModelTxd(file, id)
print("a")
	engineImportTXD(engineLoadTXD(file), id)
end

addEventHandler("onClientResourceStart", getResourceRootElement(),
	function ()
		for k, v in pairs(availableModels) do
			if fileExists("files/" .. k .. ".dff") then
				loadModelTxd("files/".. k .. ".txd", v)
				loadModelDff("files/".. k .. ".dff", v)
			end
		end
	end
)