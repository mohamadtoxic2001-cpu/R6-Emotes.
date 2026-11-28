-- EmoteServer
-- Place this Script in ServerScriptService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage:FindFirstChild("R6EmoteEvent")
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = "R6EmoteEvent"
    remote.Parent = ReplicatedStorage
end

-- These IDs are examples from the earlier conversation.
-- Verify each animation is available to your experience and compatible with R6.
local dances = {
    ["Take The L"] = "94899226966771",
    ["Garry's Dance"] = "83780103903828",
    ["California"] = "99984079298234",
    ["Boogie Down"] = "78377216693879",
    ["Hakari 1"] = "102908990958263",
    ["Hakari 2"] = "107449707929013",
    ["Unlock It"] = "14669274636",
}

local activeTracks = {}
local lastRequest = {}

local function stopDance(player)
    local track = activeTracks[player]
    activeTracks[player] = nil

    if track then
        pcall(function()
            track:Stop(0.2)
            track:Destroy()
        end)
    end
end

local function onCharacterAdded(player)
    stopDance(player)
end

local function setupPlayer(player)
    player.CharacterAdded:Connect(function()
        onCharacterAdded(player)
    end)
    if player.Character then
        onCharacterAdded(player)
    end
end

Players.PlayerAdded:Connect(setupPlayer)
for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

remote.OnServerEvent:Connect(function(player, action, danceName)
    if typeof(action) ~= "string" then
        return
    end

    local now = os.clock()
    if lastRequest[player] and now - lastRequest[player] < 0.3 then
        return
    end
    lastRequest[player] = now

    if action == "Stop" then
        stopDance(player)
        return
    end

    if action ~= "Play" or typeof(danceName) ~= "string" then
        return
    end

    local animationId = dances[danceName]
    if not animationId then
        return
    end

    local character = player.Character
    if not character then
        return
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.RigType ~= Enum.HumanoidRigType.R6 then
        return
    end

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    stopDance(player)

    local animation = Instance.new("Animation")
    animation.AnimationId = "rbxassetid://" .. animationId

    local ok, trackOrError = pcall(function()
        return animator:LoadAnimation(animation)
    end)
    animation:Destroy()

    if not ok then
        warn("Could not load emote:", danceName, trackOrError)
        return
    end

    local track = trackOrError
    track.Looped = true
    track.Priority = Enum.AnimationPriority.Action
    activeTracks[player] = track

    track.Stopped:Connect(function()
        if activeTracks[player] == track then
            activeTracks[player] = nil
        end
    end)

    local played, playError = pcall(function()
        track:Play(0.2)
    end)
    if not played then
        activeTracks[player] = nil
        warn("Could not play emote:", danceName, playError)
        track:Destroy()
    end
end)

Players.PlayerRemoving:Connect(function(player)
    stopDance(player)
    lastRequest[player] = nil
end)
