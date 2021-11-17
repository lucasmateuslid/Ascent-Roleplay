exports["scoreboard"]:scoreboardAddColumn("getLevel", getRootElement(), 50, "Level")
exports["scoreboard"]:scoreboardAddColumn("getExp", getRootElement(), 50, "Exp")
exports["scoreboard"]:scoreboardAddColumn("getFaltam", getRootElement(), 50, "Up")

function sistemaLevelScores()
	for _, player in ipairs(getElementsByType "player") do
		setElementData(player, "getMatou", getElementData(player, "matou"))
		setElementData(player, "getMorreu", getElementData(player, "morreu"))
		setElementData(player, "getLevel", getElementData(player, "level"))
		setElementData(player, "getExp", getElementData(player, "exp"))
		setElementData(player, "getFaltam", getElementData(player, "faltam"))
	end
end
setTimer(sistemaLevelScores, 1000, 0)

function sistemaLevelUpou(level)
	outputChatBox ("#2F2F2F║ #A2FF00Level-Bva #2F2F2F| #FFFFFF"..getPlayerName(source).."#A2FF00 Upou para o level: "..level,source,255,255,255,true)
end
addEvent("sistemaLevelUpou", true)
addEventHandler("sistemaLevelUpou", getRootElement(), sistemaLevelUpou)

function sistemaLevelMorrer()
	triggerClientEvent(source, "sistemaLevelMorreu", source)
end
addEventHandler("onPlayerWasted", getRootElement(), sistemaLevelMorrer)

function sistemaLevelMatar(ammo, killer, killerweapon, bodypart)
	if (killer) and (killer ~= source) then
		triggerClientEvent(killer, "sistemaLevelFunction", killer)
		triggerClientEvent(killer, "sistemaLevelMatou", killer)
	end
end
addEventHandler("onPlayerWasted", getRootElement(), sistemaLevelMatar)

function sistemaLevelIniciar()
	local jogadores = getElementsByType("player")
	for _, player in ipairs(jogadores) do
		local conta = getPlayerAccount(player)
		if isGuestAccount(conta) then
			setElementData(player, "matou", 0)
			setElementData(player, "morreu", 0)
			setElementData(player, "level", 0)
			setElementData(player, "exp", 0)
			setElementData(player, "faltam", 100)
		else
			if (getAccountData(conta, "matou")) then
				setElementData(player, "matou", getAccountData(conta, "matou"))
			end
			if (getAccountData(conta, "morreu")) then
				setElementData(player, "morreu", getAccountData(conta, "morreu"))
			end
			if (getAccountData(conta, "level")) then
				setElementData(player, "level", getAccountData(conta, "level"))
			end
			if (getAccountData(conta, "exp")) then
				setElementData(player, "exp", getAccountData(conta, "exp"))
			end
			if (getAccountData(conta, "faltam")) then
				setElementData(player, "faltam", getAccountData(conta, "faltam"))
			end

			if not(getAccountData(conta, "matou")) then
				setElementData(player, "matou", 0)
			end
			if not(getAccountData(conta, "morreu")) then
				setElementData(player, "morreu", 0)
			end
			if not(getAccountData(conta, "level")) then
				setElementData(player, "level", 0)
			end
			if not(getAccountData(conta, "exp")) then
				setElementData(player, "exp", 0)
			end
			if not(getAccountData(conta, "faltam")) then
				setElementData(player, "faltam", 100)
			end
		end
	end
end
addEventHandler("onResourceStart", getResourceRootElement(getThisResource()), sistemaLevelIniciar)

function sistemaLevelCarregar(_, account)
	if (getAccountData(account, "matou")) then
		setElementData(source, "matou", getAccountData(account, "matou"))
	end
	if (getAccountData(account, "morreu")) then
		setElementData(source, "morreu", getAccountData(account, "morreu"))
	end
	if (getAccountData(account, "level")) then
		setElementData(source, "level", getAccountData(account, "level"))
	end
	if (getAccountData(account, "exp")) then
		setElementData(source, "exp", getAccountData(account, "exp"))
	end
	if (getAccountData(account, "faltam")) then
		setElementData(source, "faltam", getAccountData(account, "faltam"))
	end
end
addEventHandler("onPlayerLogin", getRootElement(), sistemaLevelCarregar)

function sistemaLevelSalvarSair()
	setAccountData(getPlayerAccount(source), "matou", getElementData(source, "matou"))
	setAccountData(getPlayerAccount(source), "morreu", getElementData(source, "morreu"))
	setAccountData(getPlayerAccount(source), "level", getElementData(source, "level"))
	setAccountData(getPlayerAccount(source), "exp", getElementData(source, "exp"))
	setAccountData(getPlayerAccount(source), "faltam", getElementData(source, "faltam"))
	setElementData(source, "matou", 0)
	setElementData(source, "morreu", 0)
	setElementData(source, "level", 0)
	setElementData(source, "exp", 0)
	setElementData(source, "faltam", 100)
end
addEventHandler("onPlayerQuit", getRootElement(), sistemaLevelSalvarSair)

function sistemaLevelSalvarLogout(acc)
	setAccountData(acc, "matou", getElementData(source, "matou"))
	setAccountData(acc, "morreu", getElementData(source, "morreu"))
	setAccountData(acc, "level", getElementData(source, "level"))
	setAccountData(acc, "exp", getElementData(source, "exp"))
	setAccountData(acc, "faltam", getElementData(source, "faltam"))
	setElementData(source, "matou", 0)
	setElementData(source, "morreu", 0)
	setElementData(source, "level", 0)
	setElementData(source, "exp", 0)
	setElementData(source, "faltam", 100)
end
addEventHandler("onPlayerLogout", getRootElement(), sistemaLevelSalvarLogout)

function sistemaLevelEntrar()
	setElementData(source, "matou", 0)
	setElementData(source, "morreu", 0)
	setElementData(source, "level", 0)
	setElementData(source, "exp", 0)
	setElementData(source, "faltam", 100)
end
addEventHandler("onPlayerJoin", getRootElement(), sistemaLevelEntrar)

function sistemaLevelSalvarUp(source)
	local matou = getElementData(source, "matou")
	local morreu = getElementData(source, "morreu")
	local level = getElementData(source, "level")
	local exp = getElementData(source, "exp")
	local faltam = getElementData(source, "faltam")
	setAccountData(getPlayerAccount(source), "matou", matou)
	setAccountData(getPlayerAccount(source), "morreu", morreu)
	setAccountData(getPlayerAccount(source), "level", level)
	setAccountData(getPlayerAccount(source), "exp", exp)
	setAccountData(getPlayerAccount(source), "faltam", faltam)
end
addEvent("sistemaLevelSalvarUp", true)
addEventHandler("sistemaLevelSalvarUp", getRootElement(), sistemaLevelSalvarUp)