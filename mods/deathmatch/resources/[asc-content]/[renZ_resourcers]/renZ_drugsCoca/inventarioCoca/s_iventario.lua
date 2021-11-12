




addCommandHandler("enviarcoca",
function(thePlayer,commandName,id,quantidade)
    if getElementData(thePlayer, "cocaina") >= 1 then 
        if(id) then
            local playerID = tonumber(id)
            if(playerID) then
                local targetPlayer, targetPlayerName = getPlayerID(playerID)
                if targetPlayer then
                    setElementData(thePlayer, "cocaina",(getElementData(thePlayer, "cocaina")) - quantidade)
                    setElementData(targetPlayer, "cocaina",(getElementData(targetPlayer, "cocaina")) + quantidade)
                end
            end
        end
    else 
        outputChatBox("você não tem drogas")
    end
end
)


function getPlayerID(id)
    v = false
    for i, player in ipairs (getElementsByType("player")) do
        if getElementData(player, "char.ID") == id then
            v = player
            break
        end
    end
    return v
end