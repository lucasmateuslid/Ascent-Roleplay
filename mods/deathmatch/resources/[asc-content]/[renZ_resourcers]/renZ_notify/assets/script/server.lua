function addNotification(playerSource, msg, type)
	if getElementType(playerSource) == "player" then
		triggerClientEvent(playerSource, "serverNotifys2", resourceRoot, msg, type)
	end
end

function Anuncio(playerSource, commandName, ...)
	if isObjectInACLGroup ( "user." ..getAccountName(getPlayerAccount(playerSource)), aclGetGroup ("STAFF")) then
		for i, v in pairs(getElementsByType("player")) do
			local msg = table.concat ( { ... }, " " )
			local id = getElementData(playerSource, "ID") or "N/A"
			msg = string.gsub(msg, "#%x%x%x%x%x%x", "")
			msg = getPlayerName(playerSource).." ["..id.."]: "..msg
			triggerClientEvent(v, "serverNotifys2", resourceRoot, msg, "warning")
		end
	end
end
addCommandHandler("anunciar", Anuncio)