--[[
    UIController.lua (Client)
    Contrôle de l'interface utilisateur
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local UIController = {}
UIController.CurrentMatchId = nil
UIController.SelectedCharacter = nil

-- Attendre les RemoteEvents
local RemoteFolder = ReplicatedStorage:WaitForChild("GameRemotes")
local SelectCharacterEvent = RemoteFolder:WaitForChild("SelectCharacter")
local UseAttackEvent = RemoteFolder:WaitForChild("UseAttack")
local GetStatsEvent = RemoteFolder:WaitForChild("GetStats")
local GetCharacterListEvent = RemoteFolder:WaitForChild("GetCharacterList")

-- Créer l'interface de sélection de personnage
function UIController.CreateCharacterSelectionUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "CharacterSelection"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Name = "SelectionFrame"
    frame.Size = UDim2.new(0.8, 0, 0.8, 0)
    frame.Position = UDim2.new(0.1, 0, 0.1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
    frame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0.1, 0)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    title.Text = "BRAIN ROT BATTLES - Sélection de Personnage"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = frame

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Name = "CharacterList"
    scrollFrame.Size = UDim2.new(0.95, 0, 0.85, 0)
    scrollFrame.Position = UDim2.new(0.025, 0, 0.12, 0)
    scrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    scrollFrame.BorderSizePixel = 0
    scrollFrame.ScrollBarThickness = 10
    scrollFrame.Parent = frame

    local listLayout = Instance.new("UIGridLayout")
    listLayout.CellSize = UDim2.new(0.3, 0, 0.25, 0)
    listLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
    listLayout.Parent = scrollFrame

    -- Obtenir la liste des personnages
    local characters = GetCharacterListEvent:InvokeServer()

    for _, characterName in ipairs(characters) do
        UIController.CreateCharacterButton(scrollFrame, characterName)
    end

    return screenGui
end

function UIController.CreateCharacterButton(parent, characterName)
    local button = Instance.new("TextButton")
    button.Name = characterName
    button.BackgroundColor3 = Color3.fromRGB(70, 70, 200)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = characterName
    button.Font = Enum.Font.GothamBold
    button.TextScaled = true
    button.Parent = parent

    button.MouseButton1Click:Connect(function()
        SelectCharacterEvent:FireServer(characterName)
        UIController.SelectedCharacter = characterName
    end)

    return button
end

-- Créer l'interface de combat
function UIController.CreateCombatUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "CombatUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    -- Panneau de stats du joueur
    local playerStatsFrame = Instance.new("Frame")
    playerStatsFrame.Name = "PlayerStats"
    playerStatsFrame.Size = UDim2.new(0.25, 0, 0.3, 0)
    playerStatsFrame.Position = UDim2.new(0.02, 0, 0.02, 0)
    playerStatsFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    playerStatsFrame.BorderSizePixel = 2
    playerStatsFrame.BorderColor3 = Color3.fromRGB(0, 255, 0)
    playerStatsFrame.Parent = screenGui

    local playerStatsLabel = Instance.new("TextLabel")
    playerStatsLabel.Name = "StatsLabel"
    playerStatsLabel.Size = UDim2.new(1, 0, 1, 0)
    playerStatsLabel.BackgroundTransparency = 1
    playerStatsLabel.Text = "Chargement..."
    playerStatsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    playerStatsLabel.TextXAlignment = Enum.TextXAlignment.Left
    playerStatsLabel.TextYAlignment = Enum.TextYAlignment.Top
    playerStatsLabel.Font = Enum.Font.Code
    playerStatsLabel.TextSize = 14
    playerStatsLabel.Parent = playerStatsFrame

    -- Panneau d'attaques
    local attackFrame = Instance.new("Frame")
    attackFrame.Name = "AttackPanel"
    attackFrame.Size = UDim2.new(0.4, 0, 0.25, 0)
    attackFrame.Position = UDim2.new(0.3, 0, 0.73, 0)
    attackFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    attackFrame.BorderSizePixel = 2
    attackFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
    attackFrame.Parent = screenGui

    local attackListLayout = Instance.new("UIGridLayout")
    attackListLayout.CellSize = UDim2.new(0.48, 0, 0.45, 0)
    attackListLayout.CellPadding = UDim2.new(0.02, 0, 0.05, 0)
    attackListLayout.Parent = attackFrame

    -- Panneau de logs de combat
    local logFrame = Instance.new("Frame")
    logFrame.Name = "CombatLog"
    logFrame.Size = UDim2.new(0.25, 0, 0.4, 0)
    logFrame.Position = UDim2.new(0.73, 0, 0.02, 0)
    logFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    logFrame.BorderSizePixel = 2
    logFrame.BorderColor3 = Color3.fromRGB(255, 255, 0)
    logFrame.Parent = screenGui

    local logLabel = Instance.new("TextLabel")
    logLabel.Name = "LogText"
    logLabel.Size = UDim2.new(1, 0, 1, 0)
    logLabel.BackgroundTransparency = 1
    logLabel.Text = "=== COMBAT LOG ===\n"
    logLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    logLabel.TextXAlignment = Enum.TextXAlignment.Left
    logLabel.TextYAlignment = Enum.TextYAlignment.Top
    logLabel.Font = Enum.Font.Code
    logLabel.TextSize = 12
    logLabel.Parent = logFrame

    screenGui.Enabled = false
    return screenGui
end

function UIController.UpdatePlayerStats(stats)
    local statsUI = playerGui:FindFirstChild("CombatUI")
    if not statsUI then return end

    local statsLabel = statsUI.PlayerStats.StatsLabel
    local text = string.format(
        "=== %s ===\nNiveau: %d\nHP: %d/%d\nAttaque: %d\nDégâts: %d\nVitesse: %d\nXP: %d/%d\nTransformé: %s",
        stats.Name,
        stats.Level,
        stats.CurrentHealth,
        stats.MaxHealth,
        stats.Attack,
        stats.Damage,
        stats.Speed,
        stats.Experience,
        stats.ExperienceToNextLevel,
        stats.IsTransformed and "OUI" or "NON"
    )
    statsLabel.Text = text
end

function UIController.UpdateAttackButtons(attacks)
    local combatUI = playerGui:FindFirstChild("CombatUI")
    if not combatUI then return end

    local attackPanel = combatUI.AttackPanel

    -- Supprimer les anciens boutons
    for _, child in ipairs(attackPanel:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    -- Créer les nouveaux boutons
    for _, attack in ipairs(attacks) do
        local button = Instance.new("TextButton")
        button.Name = attack.Name
        button.BackgroundColor3 = attack.IsUltimate and Color3.fromRGB(255, 0, 255) or Color3.fromRGB(200, 50, 50)
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.Text = attack.Name .. "\n" .. attack.Damage .. " DMG"
        button.Font = Enum.Font.GothamBold
        button.TextScaled = true
        button.Parent = attackPanel

        button.MouseButton1Click:Connect(function()
            if UIController.CurrentMatchId then
                UseAttackEvent:FireServer(UIController.CurrentMatchId, attack.Name)
            end
        end)
    end
end

function UIController.AddCombatLog(message)
    local combatUI = playerGui:FindFirstChild("CombatUI")
    if not combatUI then return end

    local logLabel = combatUI.CombatLog.LogText
    logLabel.Text = logLabel.Text .. "\n" .. message
end

-- Gestion des événements du serveur
SelectCharacterEvent.OnClientEvent:Connect(function(eventType, data)
    if eventType == "CharacterSelected" then
        if data.Success then
            print("Personnage sélectionné: " .. data.Character)
            local selectionUI = playerGui:FindFirstChild("CharacterSelection")
            if selectionUI then
                selectionUI.Enabled = false
            end

            local combatUI = playerGui:FindFirstChild("CombatUI")
            if combatUI then
                combatUI.Enabled = true
                UIController.UpdatePlayerStats(data.Stats)
                UIController.UpdateAttackButtons(data.Stats.Attacks)
            end
        end
    elseif eventType == "AttackResult" then
        if data.Success then
            local message = string.format(
                "%s utilise %s sur %s pour %d dégâts!",
                data.AttackerName,
                data.AttackName,
                data.DefenderName,
                data.Damage
            )
            UIController.AddCombatLog(message)

            if data.DefenderDead then
                UIController.AddCombatLog(data.DefenderName .. " a été vaincu!")
            end

            -- Mettre à jour les stats
            local stats = GetStatsEvent:InvokeServer()
            if stats then
                UIController.UpdatePlayerStats(stats)
                UIController.UpdateAttackButtons(stats.Attacks)
            end
        end
    elseif eventType == "StatsUpdated" then
        UIController.UpdatePlayerStats(data)
        UIController.UpdateAttackButtons(data.Attacks)
    end
end)

-- Initialiser l'UI
UIController.CreateCharacterSelectionUI()
UIController.CreateCombatUI()

print("UIController initialized")

return UIController
