
-- Hail Husky Finder
-- Experimental Fisch tracker

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "HailHuskyFinder"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 145)
frame.Position = UDim2.new(0.5, -135, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, -10, 0, 85)
label.Position = UDim2.fromOffset(5, 5)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.fromRGB(120, 210, 255)
label.TextSize = 16
label.Text = "HAIL HUSKY\nSearching..."
label.Parent = frame

local stop = Instance.new("TextButton")
stop.Size = UDim2.new(0.8, 0, 0, 35)
stop.Position = UDim2.new(0.1, 0, 0, 100)
stop.Text = "STOP SEARCH"
stop.Parent = frame

gui.Parent = player:WaitForChild("PlayerGui")

local running = true

stop.MouseButton1Click:Connect(function()
    running = false
    gui:Destroy()
end)

while running and gui.Parent do
    local target

    for _, obj in ipairs(workspace:GetDescendants()) do
        if string.find(string.lower(obj.Name), "husky") then
            if obj:IsA("BasePart") then
                target = obj
                break
            elseif obj:IsA("Model") then
                target = obj.PrimaryPart or
                    obj:FindFirstChildWhichIsA("BasePart", true)
                if target then break end
            end
        end
    end

    if target then
        local root = player.Character
            and player.Character:FindFirstChild("HumanoidRootPart")

        if root then
            local pos = target.Position
            local distance = (root.Position - pos).Magnitude

            label.Text = string.format(
                "HAIL HUSKY: SPAWNED\nDistance: %.1f\nX: %.1f Y: %.1f Z: %.1f",
                distance, pos.X, pos.Y, pos.Z
            )
        else
            label.Text = "HAIL HUSKY: SPAWNED"
        end
    else
        label.Text = "HAIL HUSKY\nNOT FOUND"
    end

    task.wait(3)
end
