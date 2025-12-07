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
local hrp = chr:WaitForChild("HumanoidRootPart")

-- Kavo UI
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
local SectionCombat = TabCombat:NewSection("PvP System")
local SectionRaid = TabRaid:NewSection("Raids & Chips")
local SectionFruit = TabFruit:NewSection("Fruit System")
local SectionMisc = TabMisc:NewSection("Extra Tools")
local SectionSettings = TabSettings:NewSection("Config / Loader")

-- ========================================================
-- AUTO FARM INTELIGENTE + AUTO CLICK + HITBOX EXPAND
-- ========================================================
getgenv().AutoFarm = false
getgenv().AutoMastery = false

local function getCurrentQuest()
    local questGui = plr.PlayerGui:FindFirstChild("QuestGui")
    if questGui and questGui:FindFirstChild("QuestTitle") then
        return questGui.QuestTitle.Text
    end
    return nil
end

local function getMaxQuest()
    local currentSea = plr.Data.Sea.Value
    local quests = {
        [1] = {"Pirate","Bandit","Marine"},
        [2] = {"Desert Bandit","Desert Pirate","Desert Marine"},
        [3] = {"Snow Bandit","Snow Pirate","Snow Marine"},
        [4] = {"Dragon","Revolutionary","Marine Admiral"}
    }
    return quests[currentSea] or {"Pirate"}
end

local function attackQuest(targets)
    for _,v in pairs(workspace.Enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and table.find(targets, v.Name) then
            if v.Humanoid.Health > 0 then
                if v:FindFirstChild("HumanoidRootPart") then
                    v.HumanoidRootPart.Size = Vector3.new(15,15,15)
                    v.HumanoidRootPart.CanCollide = false
                end
                hrp.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,6,3)
                for i=1,3 do
                    game:GetService("VirtualUser"):CaptureController()
                    game:GetService("VirtualUser"):Button1Down(Vector2.new(0,0))
                end
            end
        end
    end
end

spawn(function()
    while task.wait(0.05) do
        if getgenv().AutoFarm or getgenv().AutoMastery then
            pcall(function()
                local questName = getCurrentQuest()
                local targets = {}
                if questName then
                    targets = {questName}
                else
                    targets = getMaxQuest()
                end
                attackQuest(targets)
            end)
        end
    end
end)

-- Toggles
SectionFarm:NewToggle("Auto Farm Level", "Farm missão atual ou maior do Sea (com Auto Click + Hitbox)", function(v)
    getgenv().AutoFarm = v
    getgenv().AutoMastery = v
end)

SectionFarm:NewToggle("Auto Mastery", "Treina espada / fruta automaticamente", function(v)
    getgenv().AutoMastery = v
end)

-- ========================================================
-- AUTO BOSS / HAKI
-- ========================================================
getgenv().AutoBoss = false
getgenv().AutoHaki = false

SectionFarm:NewToggle("Auto Boss", "Farm bosses automaticamente", function(v)
    getgenv().AutoBoss = v
    spawn(function()
        while getgenv().AutoBoss do
            task.wait()
            pcall(function()
                loadstring(game:HttpGet("https://pastebin.com/raw/jq7GdG1b"))()
            end)
        end
    end)
end)

SectionFarm:NewToggle("Auto Haki", "Ativa haki automaticamente", function(v)
    getgenv().AutoHaki = v
    spawn(function()
        while getgenv().AutoHaki do
            task.wait(3)
            pcall(function()
                local haki = chr:FindFirstChild("Buso Haki")
                if haki then haki:Activate() end
            end)
        end
    end)
end)

-- ========================================================
-- PvP
-- ========================================================
SectionCombat:NewToggle("Kill Aura", "Ataca inimigos próximos", function(v)
    getgenv().KillAura = v
    spawn(function()
        while getgenv().KillAura do task.wait(0.1)
            pcall(function()
                for _,v in pairs(workspace.Enemies:GetChildren()) do
                    if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                        hrp.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,6,3)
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

SectionCombat:NewButton("Hitbox Expander", "Aumenta hitbox para PvP", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/eGxb2XyT"))()
end)

-- ========================================================
-- RAIDS / GOD HUMAN
-- ========================================================
SectionRaid:NewToggle("Auto Raid", "Farm raid chips & completa", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/LAiEYAxt"))()
    end
end)

SectionRaid:NewButton("Auto God Human", "Desbloqueia totalmente", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MememasterXD/GH/main.lua"))()
end)

-- ========================================================
-- FRUITS
-- ========================================================
SectionFruit:NewToggle("Auto Fruit Sniper", "Compra frutas raras", function(v)
    if v then
        loadstring(game:HttpGet("https://pastebin.com/raw/HMLVeRsk"))()
    end
end)

-- ========================================================
-- EXTRA TOOLS
-- ========================================================
SectionMisc:NewButton("Fly", "Ativa Fly", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/00Y1zP9g"))()
end)

SectionMisc:NewSlider("Walk Speed", "Velocidade do personagem", 300, 16, function(value)
    chr.Humanoid.WalkSpeed = value
end)

SectionMisc:NewButton("Invisible Mode", "Semi Godmode", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/Yp2BRf3v"))()
end)

-- ========================================================
-- SETTINGS
-- ========================================================
SectionSettings:NewButton("Save Settings", "Salva todas configurações", function()
    local data = {
        AutoFarm = getgenv().AutoFarm,
        AutoMastery = getgenv().AutoMastery,
        AutoBoss = getgenv().AutoBoss,
        AutoHaki = getgenv().AutoHaki,
        KillAura = getgenv().KillAura
    }
    writefile("JGHubX_Settings.json", game:GetService("HttpService"):JSONEncode(data))
end)

SectionSettings:NewButton("Load Settings", "Carrega configurações salvas", function()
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

print("⭐ JG HUB X Atualizado com Auto Farm Inteligente + Auto Click + Hitbox carregado")
