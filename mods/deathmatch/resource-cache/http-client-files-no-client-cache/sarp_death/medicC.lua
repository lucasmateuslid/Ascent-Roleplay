
function registerEvent(event, element, xfunction)
    addEvent(event, true)
    addEventHandler(event, element, xfunction)
end

local targetedPlayer = nil

registerEvent("sarp_medicC:playerHeal", root, function(targetPlayer)
	targetedPlayer = nil
    if targetPlayer then
        if not isPedDead(targetPlayer) then
			targetedPlayer = targetPlayer
            exports.sarp_minigames:startMinigame("buttons", "healSuccess", "healFailed", 0.27, 0.75, 175, 40)
        else
            outputChatBox(exports.sarp_core:getServerTag("info") .. "A páciens halott.", 0, 0, 0, true)
        end
    end
end)

registerEvent("healSuccess", root, function(player)	
    triggerServerEvent("sarp_medicS:healPlayer", player, targetedPlayer, player)
    --triggerServerEvent("sarp_medicS", player)
end)

registerEvent("healFailed", root, function(player)
    exports.sarp_hud:showAlert("error", "Sikertelen ellátás!", "Nem sikerült az ellátást szakszerűen végrehajtanod")
end)