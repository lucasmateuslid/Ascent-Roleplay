--[[

     ██╗   ██╗ █████╗ ███╗   ███╗███╗   ███╗██╗   ██╗     
	 ╚██╗ ██╔╝██╔══██╗████╗ ████║████╗ ████║╚██╗ ██╔╝     
	  ╚████╔╝ ███████║██╔████╔██║██╔████╔██║ ╚████╔╝      
	   ╚██╔╝  ██╔══██║██║╚██╔╝██║██║╚██╔╝██║  ╚██╔╝       
		██║   ██║  ██║██║ ╚═╝ ██║██║ ╚═╝ ██║   ██║███████╗
		╚═╝   ╚═╝  ╚═╝╚═╝     ╚═╝╚═╝     ╚═╝   ╚═╝╚══════╝
                                                     
				» CopyRight © 2020
			» Script feito por » Yammy_#9999																			
]]--

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Save Date             ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

local allowed = {{48, 57}, {65, 90}, {97, 122}} -- numbers/lowercase chars/uppercase chars

function generateString(len)
    if tonumber(len) then
        math.randomseed(getTickCount())
        local str = ""
        for i = 1, len do
            local charlist = allowed[math.random(1, 3)]
            str = str..string.char(math.random(charlist[1], charlist[2]))
        end
        return str
    end
    return false
end

-- print(generateString(8))

database = dbConnect("sqlite", "DBConce.db")
dbExec(database, "create table if not exists adminConce (ID integer primary key autoincrement, Model integer, Veiculo text, Estoque text)")
dbExec(database, "create table if not exists playersConce (ID integer primary key autoincrement, Conta text, Model integer, Veiculo text, Chassi text, Estado text, Vivo text, Dados text)")

function pegarDados(source)
    local result = dbPoll(dbQuery(database, "SELECT * FROM adminConce"), -1)
    local conce = {}
    if (#result > 0) then
        for _, v in ipairs(result) do
            local stock = v["Estoque"]
            local model = v["Model"]
            table.insert(conce, {m = model, s = stock})
        end
    end
    if (#conce > 0) then
        triggerClientEvent(source, "Yammy.pegarDados", source, conce)
    else
        return false
    end
end

addEvent("Yammy.changeEvent", true)
addEventHandler("Yammy.changeEvent", root, 
    function(source)
        pegarDados(source)
    end
)

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><              Códigos               ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

function carregarVeiculos()
    -- local file = fileExists("license.lua")
    -- if not file then
    --     outputDebugString("[Yammy] O arquivo 'license.luac' não existe!", 1, 255, 0, 0)
    --     cancelEvent()
    -- end

    for i, v in ipairs(Config["CONF"]) do
        local markerFalso = createMarker(v.x, v.y, v.z -1.6, "cylinder", 1.2, 115, 0, 0, 255)
        local markerReal = createMarker(v.x, v.y, v.z, "cylinder", 1.5, 0, 0, 0, 0)
        local blip = createBlipAttachedTo(markerReal, v.blip, 4, 255, 255, 255, 255, 1)

        addEventHandler("onMarkerHit", markerReal, 
            function(source)
                if getElementType(source) == "player" then
                    if not isPedInVehicle(source) then
                        triggerClientEvent(source, "Yammy.openConcessionaria", source)
                    else
                        dxMsg(source, "Para você poder abrir a concessionária, saia do veículo.", "info")
                    end
                end
            end
        )
    end

    local queryAdmin = dbPoll(dbQuery(database, "SELECT * FROM adminConce"), -1)
    local foundValues = {}
    for i, v in ipairs(queryAdmin) do
        foundValues[v["Model"]] = true
    end

    for tipo, arr in pairs(Config["VEICULOS"]) do
        for _, v in ipairs(arr) do
            if (not foundValues[v["model"]]) then
                dbExec(database, "INSERT INTO adminConce (Model, Veiculo, Estoque) VALUES (?, ?, ?)", v.model, v.nome, 10)
            end
        end
    end
    foundValues = nil
end


function comprarVeh(index, type, color)
    local conceSQL = {
        vehLife = 1000,
    
        vehColor = {
            color[1], color[2], color[3],
            color[4], color[5], color[6],
            color[7], color[8], color[9],
        },
    
        vehTunning = {},
        vehUpgrade = {},
    }

    if getElementType(source) == "player" then
        local pMoney = getPlayerMoney(source)
        local queryAdmin = dbPoll(dbQuery(database, "SELECT * FROM adminConce"), -1)
        local query = dbPoll(dbQuery(database, "SELECT * FROM playersConce WHERE Conta = ?", getAccountName(getPlayerAccount(source))), -1)        
        
        if type == "carro" then
            if queryAdmin and #queryAdmin > 0 then
                for i, v in ipairs(queryAdmin) do
                    if queryAdmin[i]["Model"] == Config["VEICULOS"]["CARROS"][index].model then
                        if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                            dxMsg(source, "O carro selecionado não está em estoque.", "warning") 
                            return
                        end
                        contaResolvida = queryAdmin[i]["Estoque"] - 1
                    end
                end
            end

            if query and #query > 0 then
                for i = 1, #query do
                    if #query >= 6 then
                        dxMsg(source, "Você já possui 6 veiculos em sua garagem!", "info")
                        return
                    end

                    if query[i]["Model"] == Config["VEICULOS"]["CARROS"][index].model then
                        dxMsg(source, "Você já possui esse carro em sua garagem!", "info")
                        return
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["CARROS"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["CARROS"][index].valor)
                    dxMsg(source, "Você adquiriu um carro! Vá até sua garagem para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["CARROS"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["CARROS"][index].model, Config["VEICULOS"]["CARROS"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar este carro!", "warning")
                    return
                end
            else
                if queryAdmin and #queryAdmin > 0 then
                    for i, v in ipairs(queryAdmin) do
                        if queryAdmin[i]["Model"] == Config["VEICULOS"]["CARROS"][index].model then
                            if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                                dxMsg(source, "O carro selecionado não está em estoque.", "warning") 
                                return
                            end
                            contaResolvida = queryAdmin[i]["Estoque"] - 1
                        end
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["CARROS"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["CARROS"][index].valor)
                    dxMsg(source, "Você adquiriu um carro! Vá até sua garagem para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["CARROS"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["CARROS"][index].model, Config["VEICULOS"]["CARROS"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar este carro!", "warning")
                    return
                end
            end

        elseif type == "moto" then
            if queryAdmin and #queryAdmin > 0 then
                for i, v in ipairs(queryAdmin) do
                    if queryAdmin[i]["Model"] == Config["VEICULOS"]["MOTOS"][index].model then
                        if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                            dxMsg(source, "A moto selecionada não está em estoque.", "warning") 
                            return
                        end
                        contaResolvida = queryAdmin[i]["Estoque"] - 1
                    end
                end
            end

            if query and #query > 0 then
                for i = 1, #query do
                    if #query >= 6 then
                        dxMsg(source, "Você já possui 6 veiculos em sua garagem!", "info")
                        return
                    end

                    if query[i]["Model"] == Config["VEICULOS"]["MOTOS"][index].model then
                        dxMsg(source, "Você já possui essa moto em sua garagem!", "info")
                        return
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["MOTOS"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["MOTOS"][index].valor)
                    dxMsg(source, "Você adquiriu uma moto! Vá até sua garagem para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["MOTOS"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["MOTOS"][index].model, Config["VEICULOS"]["MOTOS"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar esta moto!", "warning")
                    return
                end
            else
                if queryAdmin and #queryAdmin > 0 then
                    for i, v in ipairs(queryAdmin) do
                        if queryAdmin[i]["Model"] == Config["VEICULOS"]["MOTOS"][index].model then
                            if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                                dxMsg(source, "A moto selecionada não está em estoque.", "warning") 
                                return
                            end
                            contaResolvida = queryAdmin[i]["Estoque"] - 1
                        end
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["MOTOS"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["MOTOS"][index].valor)
                    dxMsg(source, "Você adquiriu uma moto! Vá até sua garagem para pega-la.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["MOTOS"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["MOTOS"][index].model, Config["VEICULOS"]["MOTOS"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar esta moto!", "warning")
                    return
                end
            end
        elseif type == "caminhao" then
            if queryAdmin and #queryAdmin > 0 then
                for i, v in ipairs(queryAdmin) do
                    if queryAdmin[i]["Model"] == Config["VEICULOS"]["CAMINHOES"][index].model then
                        if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                            dxMsg(source, "O caminhão selecionado não está em estoque.", "warning") 
                            return
                        end
                        contaResolvida = queryAdmin[i]["Estoque"] - 1
                    end
                end
            end
            
            if query and #query > 0 then
                for i = 1, #query do
                    if #query >= 6 then
                        dxMsg(source, "Você já possui 6 veiculos em sua garagem!", "info")
                        return
                    end

                    if query[i]["Model"] == Config["VEICULOS"]["CAMINHOES"][index].model then
                        dxMsg(source, "Você já possui esse caminhão em sua garagem!", "info")
                        return
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["CAMINHOES"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["CAMINHOES"][index].valor)
                    dxMsg(source, "Você adquiriu um caminhão! Vá até sua garagem para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["CAMINHOES"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["CAMINHOES"][index].model, Config["VEICULOS"]["CAMINHOES"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar este caminhão!", "warning")
                    return
                end
            else
                if queryAdmin and #queryAdmin > 0 then
                    for i, v in ipairs(queryAdmin) do
                        if queryAdmin[i]["Model"] == Config["VEICULOS"]["CAMINHOES"][index].model then
                            if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                                dxMsg(source, "O caminhão selecionado não está em estoque.", "warning") 
                                return
                            end
                            contaResolvida = queryAdmin[i]["Estoque"] - 1
                        end
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["CAMINHOES"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["CAMINHOES"][index].valor)
                    dxMsg(source, "Você adquiriu um caminhão! Vá até sua garagem para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["CAMINHOES"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["CAMINHOES"][index].model, Config["VEICULOS"]["CAMINHOES"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar este caminhão!", "warning")
                    return
                end
            end

        elseif type == "barco" then
            if queryAdmin and #queryAdmin > 0 then
                for i, v in ipairs(queryAdmin) do
                    if queryAdmin[i]["Model"] == Config["VEICULOS"]["BARCOS"][index].model then
                        if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                            dxMsg(source, "O barco selecionado não está em estoque.", "warning") 
                            return
                        end
                        contaResolvida = queryAdmin[i]["Estoque"] - 1
                    end
                end
            end
            
            if query and #query > 0 then
                for i = 1, #query do
                    if #query >= 6 then
                        dxMsg(source, "Você já possui 6 veiculos em sua garagem!", "info")
                        return
                    end

                    if query[i]["Model"] == Config["VEICULOS"]["BARCOS"][index].model then
                        dxMsg(source, "Você já possui esse barco em sua garagem!", "info")
                        return
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["BARCOS"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["BARCOS"][index].valor)
                    dxMsg(source, "Você adquiriu um barco! Vá até sua garagem no porto para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["BARCOS"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["BARCOS"][index].model, Config["VEICULOS"]["BARCOS"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar este barco!", "warning")
                    return
                end
            else
                if queryAdmin and #queryAdmin > 0 then
                    for i, v in ipairs(queryAdmin) do
                        if queryAdmin[i]["Model"] == Config["VEICULOS"]["BARCOS"][index].model then
                            if tonumber(queryAdmin[i]["Estoque"]) < 1 then
                                dxMsg(source, "O barco selecionado não está em estoque.", "warning") 
                                return
                            end
                            contaResolvida = queryAdmin[i]["Estoque"] - 1
                        end
                    end
                end

                if tonumber(pMoney) >= tonumber(Config["VEICULOS"]["BARCOS"][index].valor) then
                    takePlayerMoney(source, Config["VEICULOS"]["BARCOS"][index].valor)
                    dxMsg(source, "Você adquiriu um barco! Vá até sua garagem no porto para pega-lo.", "success")
                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?", contaResolvida, Config["VEICULOS"]["BARCOS"][index].model)
                    dbExec(database, "INSERT INTO playersConce (Conta, Model, Veiculo, Chassi, Estado, Vivo, Dados) VALUES (?, ?, ?, ?, ?, ?, ?)", getAccountName(getPlayerAccount(source)), Config["VEICULOS"]["BARCOS"][index].model, Config["VEICULOS"]["BARCOS"][index].nome, generateString(8), "Garagem", "Sim", toJSON(conceSQL))
                else
                    dxMsg(source, "Você não possui dinheiro suficiente para comprar este barco!", "warning")
                    return
                end
            end
        end
    end
end

addCommandHandler(Config["ADMINS"].cmd, 
    function(source, _, scmd, model, value)
        if getElementType(source) == "player" then
            if scmd then
                if scmd == tostring(Config["ADMINS"].scmd) then
                    if model then
                        if tonumber(model) >= 400 and tonumber(model) <= 611 then
                            local queryAdmin = dbPoll(dbQuery(database, "SELECT * FROM adminConce WHERE Model = ?", tonumber(model)), -1)
                            if queryAdmin and #queryAdmin > 0 then
                                if value and tonumber(value) > 1 then
                                    dbExec(database, "UPDATE adminConce SET Estoque = ? WHERE Model = ?",  tonumber(value),  tonumber(model))
                                    dxMsg(source, "O estoque do veículo ("..tostring(model).." / "..tostring(getVehicleNameFromModel(tonumber(model)))..") foi alterado para "..tostring(value).."!", "success")
                                else
                                    dxMsg(source, "Você não inseriu o valor de estoque para ser alterado!", "warning")
                                end
                            else
                                dxMsg(source, "O veículo não foi encontrado no banco de dados! Tente novamente.", "error")
                            end
                        else
                            dxMsg(source, "Você não inseriu um veículo válido!", "warning")
                        end
                    else
                        dxMsg(source, "Você não inseriu o ID do veículo para ser alterado!", "warning")
                    end
                else
                    dxMsg(source, "Você não inseriu o Sub Comando! Use: '"..Config["ADMINS"].cmd.." "..Config["ADMINS"].scmd.."' .", "info")
                end
            else
                dxMsg(source, "Você não inseriu o Sub Comando! Use: '"..Config["ADMINS"].cmd.." "..Config["ADMINS"].scmd.."' .", "info")
            end
        end
    end
)

--[[
    ><><><><><><><><><><><><><><><><><><><><
    ><            RegisterEvents          ><
    ><><><><><><><><><><><><><><><><><><><><
--]]

addEvent("Yammy.vehEscolhido", true)
addEventHandler("Yammy.vehEscolhido", root, comprarVeh)
addEventHandler("onResourceStart", getResourceRootElement(getThisResource()), carregarVeiculos)