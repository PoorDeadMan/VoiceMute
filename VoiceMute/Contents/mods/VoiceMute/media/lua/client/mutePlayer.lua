local function mutePlayersOnDifferentZLevels()
    local onlineUsers = getOnlinePlayers()
    local currentPlayer = getPlayer()
    local currentZ = math.floor(currentPlayer:getZ())
    for i = 0, onlineUsers:size() - 1 do
        local otherPlayer = onlineUsers:get(i)
        local otherUsername = otherPlayer:getUsername()
        local otherZ = math.floor(otherPlayer:getZ())
        local voipmuted = VoiceManager:playerGetMute(otherUsername)
        if currentZ ~= otherZ then
            if not voipmuted then
                VoiceManager:playerSetMute(otherUsername)
            end
        else
            if voipmuted then
                VoiceManager:playerSetMute(otherUsername)
            end
        end
    end
end

Events.OnTick.Add(mutePlayersOnDifferentZLevels)

