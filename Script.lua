--// FPS BOOST UI OP

local player = game.Players.LocalPlayer

-- 🔊 Sound
local function clickSound()
    local s = Instance.new("Sound", game.CoreGui)
    s.SoundId = "rbxassetid://12221967"
    s.Volume = 2
    s:Play()
    game.Debris:AddItem(s,1)
end

-- 🎬 Loading Screen
local load = Instance.new("ScreenGui", game.CoreGui)
local frame = Instance.new("Frame", load)
frame.Size = UDim2.new(1,0,1,0)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local text = Instance.new("TextLabel", frame)
text.Size = UDim2.new(1,0,1,0)
text.Text = "Loading FPS BOOST..."
text.TextColor3 = Color3.new(1,1,1)
text.BackgroundTransparency = 1
text.TextScaled = true

task.wait(2)
load:Destroy()

-- 🔘 Circle Button
local circle = Instance.new("TextButton", game.CoreGui)
circle.Size = UDim2.new(0,60,0,60)
circle.Position = UDim2.new(0,20,0.5,0)
circle.Text = "FPS"
circle.BackgroundColor3 = Color3.fromRGB(0,170,255)
circle.TextColor3 = Color3.new(1,1,1)
circle.AutoButtonColor = true
circle.Draggable = true

-- 📱 Main UI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Enabled = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,250,0,150)
main.Position = UDim2.new(0.5,-125,0.5,-75)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,30)
title.Text = "FPS BOOST"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1

-- ❌ Close
local close = Instance.new("TextButton", main)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-30,0,0)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(255,50,50)

-- 📊 FPS Counter
local fpsLabel = Instance.new("TextLabel", main)
fpsLabel.Size = UDim2.new(1,0,0,30)
fpsLabel.Position = UDim2.new(0,0,0.3,0)
fpsLabel.TextColor3 = Color3.fromRGB(0,255,0)
fpsLabel.BackgroundTransparency = 1

-- ⚡ Boost Button
local btn = Instance.new("TextButton", main)
btn.Size = UDim2.new(1,-20,0,40)
btn.Position = UDim2.new(0,10,0.6,0)
btn.Text = "Reduce"
btn.BackgroundColor3 = Color3.fromRGB(0,170,255)

-- 🔁 Toggle
circle.MouseButton1Click:Connect(function()
    clickSound()
    circle.Visible = false
    gui.Enabled = true
end)

close.MouseButton1Click:Connect(function()
    clickSound()
    gui.Enabled = false
    circle.Visible = true
end)

-- 📊 FPS Update
game:GetService("RunService").RenderStepped:Connect(function()
    local fps = math.floor(1 / game:GetService("RunService").RenderStepped:Wait())
    fpsLabel.Text = "FPS: "..fps
end)

-- 🚀 Boost Function
btn.MouseButton1Click:Connect(function()
    clickSound()
    
    -- 🌇 Time
    game.Lighting.ClockTime = 17.5
    
    -- ✨ Bright Player
    game.Lighting.Brightness = 2
    game.Lighting.GlobalShadows = false
    
    -- 🌍 Remove Effects
    for i,v in pairs(game:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") then
            v:Destroy()
        end
        
        if v:IsA("Decal") then
            v.Transparency = 1
        end
        
        if v:IsA("Texture") then
            v:Destroy()
        end
        
        -- 🌳 Remove Decoration (ไม่ลบกำแพง)
        if v:IsA("BasePart") then
            if not v.Name:lower():find("wall") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            end
        end
    end
    
    btn.Text = "Success!"
    btn.BackgroundColor3 = Color3.fromRGB(0,255,0)
end)
