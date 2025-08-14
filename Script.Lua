-- Wait to ensure game is loaded
task.wait(1)

-- Check executor
local function getExecutor()
    if identifyexecutor then
        return string.lower(identifyexecutor())
    end
    return "unknown"
end

local executorName = getExecutor()

if executorName:find("delta") then
    -- Show "Executor Not Supported" GUI
    local plr = game:GetService("Players").LocalPlayer
    local gui = Instance.new("ScreenGui")
    gui.Name = "ExecutorNotice"
    gui.ResetOnSpawn = false
    gui.Parent = plr:WaitForChild("PlayerGui")

    -- Main Frame
    local f = Instance.new("Frame")
    f.Size = UDim2.new(0, 460, 0, 260)
    f.Position = UDim2.new(0.5, -230, 0.5, -130)
    f.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    f.Active = true
    f.Draggable = true
    f.Parent = gui

    -- Title
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -40, 0, 40)
    title.Position = UDim2.new(0, 10, 0, 0)
    title.Text = "⚠️ Executor Not Supported"
    title.TextColor3 = Color3.fromRGB(0, 255, 0)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 22
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = f

    -- Close Button
    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 30, 0, 30)
    close.Position = UDim2.new(1, -35, 0, 5)
    close.Text = "X"
    close.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    close.TextColor3 = Color3.new(1, 1, 1)
    close.Font = Enum.Font.SourceSansBold
    close.TextSize = 20
    close.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)
    close.Parent = f

    -- Body Text
    local body = Instance.new("TextLabel")
    body.Size = UDim2.new(1, -20, 0, 120)
    body.Position = UDim2.new(0, 10, 0, 50)
    body.Text = "You're using an unsupported executor (Delta).\n\nTo fix:\n- use old delta to fix\n- Or use Krnl or Codex executor."
    body.TextColor3 = Color3.fromRGB(220, 220, 220)
    body.BackgroundTransparency = 1
    body.Font = Enum.Font.SourceSans
    body.TextSize = 18
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    body.Parent = f

    -- Krnl Link Button
    local btn1 = Instance.new("TextButton")
    btn1.Size = UDim2.new(0.4, 0, 0, 50)
    btn1.Position = UDim2.new(0.05, 0, 1, -60)
    btn1.Text = "Copy Krnl Link"
    btn1.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    btn1.TextColor3 = Color3.new(1, 1, 1)
    btn1.Font = Enum.Font.SourceSansBold
    btn1.TextSize = 18
    btn1.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard("https://krnl.cat")
        end
    end)
    btn1.Parent = f

    -- Codex Link Button
    local btn2 = Instance.new("TextButton")
    btn2.Size = UDim2.new(0.4, 0, 0, 50)
    btn2.Position = UDim2.new(0.55, 0, 1, -60)
    btn2.Text = "Copy Codex Link"
    btn2.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    btn2.TextColor3 = Color3.new(1, 1, 1)
    btn2.Font = Enum.Font.SourceSansBold
    btn2.TextSize = 18
    btn2.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard("https://codex.lol")
        end
    end)
    btn2.Parent = f

else
    -- Only run if executor is Krnl or Codex
    if executorName:find("krnl") or executorName:find("codex") then
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Sai-Dev18/Egg-Randomizer/refs/heads/main/Script.lua"))()
    else
        warn("Unsupported executor: " .. executorName)
    end
end
