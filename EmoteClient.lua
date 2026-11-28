-- EmoteClient
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("R6EmoteEvent")

local dances = {
    "Take The L",
    "Garry's Dance",
    "California",
    "Boogie Down",
    "Hakari 1",
    "Hakari 2",
    "Unlock It",
}

local gui = Instance.new("ScreenGui")
gui.Name = "R6Emotes"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local open = Instance.new("TextButton")
open.Name = "OpenButton"
open.Size = UDim2.fromOffset(105, 43)
open.Position = UDim2.new(0, 15, 0.5, -22)
open.BackgroundColor3 = Color3.fromRGB(105, 65, 190)
open.Text = "EMOTES"
open.TextColor3 = Color3.new(1, 1, 1)
open.TextSize = 16
open.Font = Enum.Font.GothamBold
open.Parent = gui
Instance.new("UICorner", open).CornerRadius = UDim.new(0, 12)

local frame = Instance.new("Frame")
frame.Name = "EmotePanel"
frame.Size = UDim2.fromOffset(235, 350)
frame.Position = UDim2.new(0, 15, 0.5, -175)
frame.BackgroundColor3 = Color3.fromRGB(28, 28, 40)
frame.Visible = false
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 45)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "R6 EMOTES"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -37, 0, 7)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(160, 55, 65)
close.Font = Enum.Font.GothamBold
close.Parent = frame
Instance.new("UICorner", close)

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(10, 50)
list.Size = UDim2.new(1, -20, 1, -105)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 4
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = list

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    list.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 5)
end)

for _, name in ipairs(dances) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(75, 55, 125)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = list
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    button.Activated:Connect(function()
        remote:FireServer("Play", name)
    end)
end

local stop = Instance.new("TextButton")
stop.Size = UDim2.new(1, -20, 0, 38)
stop.Position = UDim2.new(0, 10, 1, -45)
stop.BackgroundColor3 = Color3.fromRGB(170, 55, 65)
stop.Text = "STOP DANCE"
stop.TextColor3 = Color3.new(1, 1, 1)
stop.Font = Enum.Font.GothamBold
stop.TextSize = 14
stop.Parent = frame
Instance.new("UICorner", stop).CornerRadius = UDim.new(0, 8)

stop.Activated:Connect(function()
    remote:FireServer("Stop")
end)

open.Activated:Connect(function()
    frame.Visible = not frame.Visible
    open.Visible = not frame.Visible
end)

close.Activated:Connect(function()
    frame.Visible = false
    open.Visible = true
end)
