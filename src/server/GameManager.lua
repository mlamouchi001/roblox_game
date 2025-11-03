--[[
    GameManager.lua (Server)
    Gestion principale du jeu côté serveur
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local CharacterSystem = require(ReplicatedStorage.CharacterSystem)
local CombatSystem = require(ReplicatedStorage.CombatSystem)
local CharacterDatabase = require(ReplicatedStorage.CharacterDatabase)

local GameManager = {}

-- Stockage des personnages des joueurs
GameManager.PlayerCharacters = {}

-- Matches actifs
GameManager.ActiveMatches = {}

-- Remote Events pour la communication client-serveur
local RemoteFolder = Instance.new("Folder")
RemoteFolder.Name = "GameRemotes"
RemoteFolder.Parent = ReplicatedStorage

local SelectCharacterEvent = Instance.new("RemoteEvent")
SelectCharacterEvent.Name = "SelectCharacter"
SelectCharacterEvent.Parent = RemoteFolder

local UseAttackEvent = Instance.new("RemoteEvent")
UseAttackEvent.Name = "UseAttack"
UseAttackEvent.Parent = RemoteFolder

local RequestMatchEvent = Instance.new("RemoteEvent")
RequestMatchEvent.Name = "RequestMatch"
RequestMatchEvent.Parent = RemoteFolder

local GetStatsEvent = Instance.new("RemoteFunction")
GetStatsEvent.Name = "GetStats"
GetStatsEvent.Parent = RemoteFolder

local GetCharacterListEvent = Instance.new("RemoteFunction")
GetCharacterListEvent.Name = "GetCharacterList"
GetCharacterListEvent.Parent = RemoteFolder

-- Fonction pour sélectionner un personnage
function GameManager.SelectCharacter(player, characterName)
    local character = CharacterSystem.new(characterName, player)
    if character then
        GameManager.PlayerCharacters[player.UserId] = character
        print(string.format("Player %s selected %s", player.Name, characterName))
        return true
    end
    return false
end

-- Fonction pour obtenir les stats d'un joueur
function GameManager.GetPlayerStats(player)
    local character = GameManager.PlayerCharacters[player.UserId]
    if character then
        return character:GetStats()
    end
    return nil
end

-- Fonction pour créer un match
function GameManager.CreateMatch(player1, player2)
    local char1 = GameManager.PlayerCharacters[player1.UserId]
    local char2 = GameManager.PlayerCharacters[player2.UserId]

    if not char1 or not char2 then
        return nil, "Un ou plusieurs joueurs n'ont pas de personnage"
    end

    local matchId = player1.UserId .. "_vs_" .. player2.UserId .. "_" .. tick()
    local match = CombatSystem.CreateMatch(char1, char2)
    match.Player1User = player1
    match.Player2User = player2
    match.MatchId = matchId

    GameManager.ActiveMatches[matchId] = match

    print(string.format("Match créé: %s vs %s", char1.Name, char2.Name))

    return matchId
end

-- Fonction pour utiliser une attaque
function GameManager.UseAttack(player, matchId, attackName)
    local match = GameManager.ActiveMatches[matchId]
    if not match then
        return {Success = false, Reason = "Match non trouvé"}
    end

    -- Déterminer quel joueur attaque
    local attackingPlayer
    if match.Player1User == player then
        attackingPlayer = 1
    elseif match.Player2User == player then
        attackingPlayer = 2
    else
        return {Success = false, Reason = "Vous n'êtes pas dans ce match"}
    end

    -- Traiter l'attaque
    local result = CombatSystem.ProcessTurn(match, attackingPlayer, attackName)

    -- Notifier les deux joueurs
    if result.Success then
        SelectCharacterEvent:FireClient(match.Player1User, "AttackResult", result)
        SelectCharacterEvent:FireClient(match.Player2User, "AttackResult", result)
    end

    return result
end

-- Configuration des remote events
SelectCharacterEvent.OnServerEvent:Connect(function(player, characterName)
    local success = GameManager.SelectCharacter(player, characterName)
    SelectCharacterEvent:FireClient(player, "CharacterSelected", {
        Success = success,
        Character = characterName,
        Stats = GameManager.GetPlayerStats(player)
    })
end)

UseAttackEvent.OnServerEvent:Connect(function(player, matchId, attackName)
    local result = GameManager.UseAttack(player, matchId, attackName)
    UseAttackEvent:FireClient(player, result)
end)

RequestMatchEvent.OnServerEvent:Connect(function(player, opponentUserId)
    local opponent = Players:GetPlayerByUserId(opponentUserId)
    if opponent then
        local matchId = GameManager.CreateMatch(player, opponent)
        if matchId then
            RequestMatchEvent:FireClient(player, "MatchCreated", matchId)
            RequestMatchEvent:FireClient(opponent, "MatchCreated", matchId)
        end
    end
end)

GetStatsEvent.OnServerInvoke = function(player)
    return GameManager.GetPlayerStats(player)
end

GetCharacterListEvent.OnServerInvoke = function(player)
    return CharacterDatabase:GetAllCharacters()
end

-- Donner de l'expérience aux joueurs pour test
function GameManager.GiveExperience(player, amount)
    local character = GameManager.PlayerCharacters[player.UserId]
    if character then
        character:GainExperience(amount)
        SelectCharacterEvent:FireClient(player, "StatsUpdated", character:GetStats())
    end
end

print("GameManager initialized")

return GameManager
