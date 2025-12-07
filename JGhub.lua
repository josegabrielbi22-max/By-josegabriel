--[[  
======================================================
🌀 JG HUB X - MAIN ENGINE
Theme: HoHo Hub Style UI
Owner: JoseGabriel (@josegabrielbi22-max)
Executor: Delta, Hydrogen, Arceus X Neo
======================================================
]]

repeat task.wait() until game:IsLoaded()

local plr = game.Players.LocalPlayer
local chr = plr.Character or plr.CharacterAdded:Wait()
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("JG HUB X 🌙 | Blox Fruits", "Midnight")

-- Tabs
local TabMain = Window:NewTab("Main")
local TabCombat = Window:NewTab("PvP")
local TabRaid = Window:NewTab("Raids")
local TabFruit = Window:NewTab("Fruits")
local TabMisc = Window:NewTab("Misc")
local TabSettings = Window:NewTab("Settings")

-- Sections
local SectionFarm = TabMain:NewSection("Auto Farm")
local SectionCombat = TabCombat:NewSection("PvP")
local SectionRaid = TabRaid:NewSection("Raids & Chips")
local SectionFruit = TabFruit:NewSection("Fruits System")
local SectionMisc = TabMisc:NewSection("Extra Tools")
local SectionSettings = TabSettings:NewSection("Config / Loader")

-- ========================================================
-- AUTO FARM
-- ========================================================
getgenv().AutoFarm = false
getgenv().AutoBoss = false
getgenv().AutoMastery = false
getgenv().AutoHaki = false
getgenv().AutoCDK = false

SectionFarm:NewToggle("Auto Farm Level", "Farm XP fast", function(v)
    getgenv().AutoFarm = v
    spawn(function()
        while getgenv().AutoFarm do
            task.wait()
            pcall(function()
                local hrp = chr:WaitForChild("HumanoidRootPart")
                for _,enemy in pairs(workspace.Enemies:GetChildren()) do
                    if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                        hrp.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0,6,0)
                        game:GetService("VirtualUser"):CaptureController()
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(1000,1000))
                    end
                end
            end)
        end
    end)
end)

SectionFarm:NewToggle("Auto Boss", "Farm bosses automatically", function(v)
    getgenv().AutoBoss = v
    spawn(function()
        while getgenv().AutoBoss do
            task.wait()
            -- Exemplo: Auto Boss Farm Script
            loadstring(game:HttpGet("https://pastebin.com/raw/jq7GdG1b"))()
        end
    end)
end)

SectionFarm:NewToggle("Auto Mastery", "Farm sword mastery", function(v)
    getgenv().AutoMastery = v
    spawn(function()
        while getgenv().AutoMastery do
            task.wait()
            local hrp = chr:WaitForChild("HumanoidRootPart")
            for _,enemy in pairs(workspace.Enemies:GetChildren()) do
                if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                    hrp.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0,6,0)
                end
            end
        end
    end)
end)

SectionFarm:NewToggle("Auto Haki", "Keep haki activated", function(v)
    getgenv().AutoHaki = v
    spawn(function()
        while getgenv().AutoHaki do
            task.wait(3)
            pcall(function()
                local haki = chr:FindFirstChild("Buso Haki") or chr:FindFirstChild("Enhancement")
                if haki then haki:Activate() end
            end)
        end
    end)
end)

SectionFarm:NewToggle("Auto CDK/Yama/Tushita", "Farm rare bosses", function(v)
    getgenv().AutoCDK = v
    spawn(function()
        while getgenv().AutoCDK do
            task.wait()
            -- Adicionar scripts públicos de CDK/Yama/Tushita aqui
        end
    end)
end)

-- ========================================================
-- PvP SYSTEM
-- ========================================================
SectionCombat:NewToggle("Kill Aura", "Auto attack nearby enemies", function(v)
    getgenv().KillAura = v
    spawn(function()
        while getgenv().KillAura do task.wait(0.1)
            pcall(function()
                local hrp = chr.HumanoidRootPart
                for _,enemy in pairs(workspace.Enemies:GetChildren()) do
                    if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                        hrp.CFrame = enemy.HumanoidRootPart.CFrame * CFrame.new(0,6,3)
                        game:GetService("VirtualUser"):CaptureController()
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(1000,1000))
                    end
                end
            end)
        end
    end)
end)

SectionCombat:NewToggle("Aimlock PvP", "Auto Aimlock Target", function(v)
    if v then
        loadstring(game:HttpGet("https://raw.githubusercontent.com/robi-hack/AimLock/main/script.txt"))()
    end
end)

SectionCombat:NewButton("Hitbox Expander", "Increase size for PvP", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/eGxb2XyT"))()
end)

-- ========================================================
-- RAIDS / GOD HUMAN
-- ========================================================
SectionRaid:NewToggle("Auto Raid", "Farm raid chips & complete", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/LAiEYAxt"))()
    end
end)

SectionRaid:NewButton("Auto God Human", "Full unlock", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MememasterXD/GH/main.lua"))()
end)

-- ========================================================
-- FRUITS
-- ========================================================
SectionFruit:NewToggle("Auto Fruit Sniper", "Buy rare fruit when spawn", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/HMLVeRsk"))()
    end
end)

SectionFruit:NewToggle("Fruit ESP", "Show all fruits on map", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/ef9sZ6A2"))()
    end
end)

-- ========================================================
-- EXTRA TOOLS
-- ========================================================
SectionMisc:NewButton("Fly", "Enable flying", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/00Y1zP9g"))()
end)

SectionMisc:NewSlider("Walk Speed", "Movement speed", 300, 16, function(value)
    chr.Humanoid.WalkSpeed = value
end)

SectionMisc:NewButton("Invisible Mode", "Semi Godmode", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/Yp2BRf3v"))()
end)

SectionMisc:NewButton("ESP Players & Chests", "Enable ESP", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/ESPPlayersChests"))()
end)

SectionMisc:NewButton("Mirage/G4 Detector", "Detect nearby Mirage or G4", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/MirageDetector"))()
end)

SectionMisc:NewButton("Anti AFK", "Prevents AFK kick", function()
    local vu = game:GetService("VirtualUser")
    game.Players.LocalPlayer.Idled:Connect(function()
        vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        task.wait(1)
        vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    end)
end)

-- ========================================================
-- SETTINGS
-- ========================================================
SectionSettings:NewButton("Save Settings", "Save all toggles", function()
    local data = {
        AutoFarm = getgenv().AutoFarm,
        KillAura = getgenv().KillAura,
        AutoBoss = getgenv().AutoBoss,
        AutoMastery = getgenv().AutoMastery,
        AutoHaki = getgenv().AutoHaki
    }
    writefile("JGHubX_Settings.json", game:GetService("HttpService"):JSONEncode(data))
end)

SectionSettings:NewButton("Load Settings", "Load saved toggles", function()
    if isfile("JGHubX_Settings.json") then
        local json = readfile("JGHubX_Settings.json")
        local data = game:GetService("HttpService"):JSONDecode(json)
        for k,v in pairs(data) do
            getgenv()[k] = v
        end
    end
end)

SectionSettings:NewButton("Unload Hub", "Remove UI", function()
    for i,v in pairs(game.CoreGui:GetChildren()) do
        if v.Name == "JG HUB X 🌙 | Blox Fruits" then
            v:Destroy()
        end
    end
end)

print("⭐ JG HUB X Loaded Successfully")
