function showPanel(source)
	if isPlayerInACL(source, "Staff") then
		triggerClientEvent(source, "onClientOpenPanel", resourceRoot)
	end
end
addCommandHandler("banir", showPanel)

function onPanelManager(type, ID, reasonBan, timeBan)
	local theAccount = getAccountByID(ID)
	if not theAccount then
		return outputChatBox("Este ID é inexistente", client, 255, 0, 0)
	end
	if type == "buscar" then
		local thePlayer = getAccountPlayer(theAccount)
		if thePlayer then
			triggerClientEvent(client, "onClientSetInfo", resourceRoot, "info", "Online", removeHex(getPlayerName(thePlayer)), getAccountName(getPlayerAccount(thePlayer)), getPlayerSerial(thePlayer), getAccountData(theAccount, "ban") or 0)
		else
			triggerClientEvent(client, "onClientSetInfo", resourceRoot, "info", "Offline", "N/A", getAccountName(theAccount), getAccountSerial(theAccount) == "" and "N/A" or getAccountSerial(theAccount), getAccountData(theAccount, "ban") or 0)
		end
	elseif type == "banir" then
		local thePlayer = getAccountPlayer(theAccount)
		if thePlayer then
			local serial = getPlayerSerial(thePlayer)
			if addBan(nil, nil, serial, client, reasonBan, timeBan) then
				outputChatBox("O serial: "..serial.." foi banido com sucesso", client, 0, 255, 0)
				triggerClientEvent(client, "onClientSetInfo", resourceRoot, "clearEdit")
			end
		else
			local serial = getAccountSerial(theAccount)
			if addBan(nil, nil, serial, client, reasonBan, timeBan) then
				outputChatBox("O serial: "..serial.." foi banido com sucesso", client, 0, 255, 0)
				triggerClientEvent(client, "onClientSetInfo", resourceRoot, "clearEdit")
				local dataBan = getAccountData(theAccount, "ban") or 0
				setAccountData(theAccount, "ban", dataBan + 1)
			end
		end
	end
end
addEvent("onPanelManager", true)
addEventHandler("onPanelManager", resourceRoot, onPanelManager)

function fPlayerBan()
	local account = getPlayerAccount(source)
	if not isGuestAccount(account) then
		local dataBan = getAccountData(account, "ban") or 0
		setAccountData(account, "ban", dataBan + 1)
	end
end
addEventHandler("onPlayerBan", root, fPlayerBan)

function isPlayerInACL(player, acl)
	local accountName = getAccountName( getPlayerAccount(player) )
	if accountName ~= "guest" and type( aclGetGroup(acl) ) == "userdata" then
		return isObjectInACLGroup( "user."..accountName, aclGetGroup(acl) )
	end
	return false
end

function removeHex(s)
	if type(s) == "string" then
		while(s:find("#%x%x%x%x%x%x")) do
			s = s:gsub("#%x%x%x%x%x%x","")
		end
	end
	return s or false
end