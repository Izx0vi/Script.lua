local Players = game:GetService("Players")
local Player = Players.LocalPlayer

-- Hapus GUI lama kalau ada
if Player.PlayerGui:FindFirstChild("JohnDoeControl") then
    Player.PlayerGui.JohnDoeControl:Destroy()
end

-- Variabel
local Character
local Head
local tecks

local isLaughing = false
local blavaActive = false

-- LIST TEXT
local models = {
    "hαhαhαhα",
    "𝖍𝖆𝖍𝖆𝖍𝖆𝖍𝖆",
    "𝕙𝕒𝕙𝕒𝕙𝕒𝕙𝕒",
    "𝐇𝐀𝐇𝐀𝐇𝐀𝐇𝐀",
    "HAHAHAHA!!!",
    "HAHA",
    "HEHEHE",
    "☠ HAHAHA ☠"
}

local fonts = {
    Enum.Font.SpecialElite,
    Enum.Font.Fantasy,
    Enum.Font.Arcade,
    Enum.Font.GothamBlack
}

-- ===== GUI ATAS KEPALA =====
local function CreateLaughGui()
    if not Head then return end

    if Head:FindFirstChild("LaughGui") then
        Head.LaughGui:Destroy()
    end

    local bgui = Instance.new("BillboardGui")
    bgui.Name = "LaughGui"
    bgui.Parent = Head
    bgui.Size = UDim2.new(0,170,0,70)
    bgui.AlwaysOnTop = true
    bgui.ExtentsOffset = Vector3.new(0,3,0)

    local tl = Instance.new("TextLabel")
    tl.Parent = bgui
    tl.BackgroundTransparency = 1
    tl.Size = UDim2.new(1,0,1,0)
    tl.TextScaled = true
    tl.TextStrokeTransparency = 0
    tl.Font = Enum.Font.SpecialElite
    tl.TextColor3 = Color3.new(0,0,0)

    tecks = tl
end

-- ===== BLAVA =====
local function ApplyBlava()
    if not Character then return end

    for _, v in pairs(Character:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Color = Color3.new(0,0,0)
            v.Material = Enum.Material.SmoothPlastic
            v.Transparency = 0

        elseif v:IsA("Decal") and v.Name ~= "face" then
            v.Transparency = 1
        end
    end

    if Head and Head:FindFirstChild("face") then
        Head.face.Texture = "rbxassetid://893052425"
        Head.face.Transparency = 0
    end
end

-- ===== SETUP CHARACTER =====
local function SetupCharacter(char)
    Character = char
    Head = char:WaitForChild("Head")

    CreateLaughGui()

    if blavaActive then
        task.wait(0.2)
        ApplyBlava()
    end
end

-- Character awal
if Player.Character then
    SetupCharacter(Player.Character)
end

-- Detect respawn
Player.CharacterAdded:Connect(function(char)
    SetupCharacter(char)
end)

-- ===== SCREEN GUI =====
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = Player.PlayerGui
screenGui.Name = "JohnDoeControl"
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Parent = screenGui
mainFrame.Size = UDim2.new(0,130,0,100)
mainFrame.Position = UDim2.new(0.5,-65,0.7,0)
mainFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
mainFrame.BackgroundTransparency = 0.2
mainFrame.Active = true
mainFrame.Draggable = true

local btnLaugh = Instance.new("TextButton")
btnLaugh.Parent = mainFrame
btnLaugh.Size = UDim2.new(1,0,0,40)
btnLaugh.Text = "START LAUGH"
btnLaugh.BackgroundColor3 = Color3.fromRGB(30,30,30)
btnLaugh.TextColor3 = Color3.new(1,1,1)

local btnBlava = Instance.new("TextButton")
btnBlava.Parent = mainFrame
btnBlava.Size = UDim2.new(1,0,0,40)
btnBlava.Position = UDim2.new(0,0,0,50)
btnBlava.Text = "BLAVA: OFF"
btnBlava.BackgroundColor3 = Color3.fromRGB(30,30,30)
btnBlava.TextColor3 = Color3.new(1,1,1)

-- ===== BUTTON LAUGH =====
btnLaugh.MouseButton1Click:Connect(function()
    isLaughing = not isLaughing

    if isLaughing then
        btnLaugh.Text = "STOP LAUGH"
        btnLaugh.BackgroundColor3 = Color3.fromRGB(150,0,0)
    else
        btnLaugh.Text = "START LAUGH"
        btnLaugh.BackgroundColor3 = Color3.fromRGB(30,30,30)

        if tecks then
            tecks.Text = ""
        end
    end
end)

-- ===== BUTTON BLAVA =====
btnBlava.MouseButton1Click:Connect(function()
    blavaActive = not blavaActive

    if blavaActive then
        btnBlava.Text = "BLAVA: ON"
        btnBlava.BackgroundColor3 = Color3.fromRGB(150,0,0)

        ApplyBlava()
    else
        btnBlava.Text = "BLAVA: OFF"
        btnBlava.BackgroundColor3 = Color3.fromRGB(30,30,30)

        if Character then
            Character:BreakJoints()
        end
    end
end)

-- ===== LOOP TEXT =====
task.spawn(function()
    while true do
        if isLaughing and tecks then
            tecks.Text = models[math.random(1,#models)]
            tecks.Font = fonts[math.random(1,#fonts)]
            tecks.TextColor3 = Color3.new(0,0,0)
        end

        task.wait(0.02)
    end
end)# Script.lua
