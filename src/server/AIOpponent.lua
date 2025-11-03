--[[
    AIOpponent.lua (Server)
    Système d'adversaire IA pour mode solo
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CharacterSystem = require(ReplicatedStorage.CharacterSystem)
local CombatSystem = require(ReplicatedStorage.CombatSystem)

local AIOpponent = {}

-- Niveau de difficulté de l'IA
AIOpponent.Difficulty = {
    Easy = 1,
    Medium = 2,
    Hard = 3
}

function AIOpponent.CreateAI(characterName, difficulty)
    local aiCharacter = CharacterSystem.new(characterName, nil)
    if not aiCharacter then
        return nil
    end

    -- Ajuster les stats selon la difficulté
    if difficulty == AIOpponent.Difficulty.Medium then
        aiCharacter.MaxHealth = math.floor(aiCharacter.MaxHealth * 1.2)
        aiCharacter.CurrentHealth = aiCharacter.MaxHealth
        aiCharacter.Attack = math.floor(aiCharacter.Attack * 1.2)
        aiCharacter.Damage = math.floor(aiCharacter.Damage * 1.2)
    elseif difficulty == AIOpponent.Difficulty.Hard then
        aiCharacter.MaxHealth = math.floor(aiCharacter.MaxHealth * 1.5)
        aiCharacter.CurrentHealth = aiCharacter.MaxHealth
        aiCharacter.Attack = math.floor(aiCharacter.Attack * 1.5)
        aiCharacter.Damage = math.floor(aiCharacter.Damage * 1.5)
        aiCharacter.Level = 5
    end

    aiCharacter.IsAI = true
    aiCharacter.Difficulty = difficulty

    return aiCharacter
end

function AIOpponent.ChooseAttack(aiCharacter, opponentCharacter)
    local availableAttacks = {}

    -- Trouver les attaques disponibles (pas en cooldown)
    for _, attack in ipairs(aiCharacter.Attacks) do
        local canUse, _ = aiCharacter:CanUseAttack(attack.Name)
        if canUse then
            table.insert(availableAttacks, attack)
        end
    end

    if #availableAttacks == 0 then
        -- Attendre si aucune attaque n'est disponible
        return nil
    end

    -- Stratégie selon la difficulté
    local difficulty = aiCharacter.Difficulty or AIOpponent.Difficulty.Easy

    if difficulty == AIOpponent.Difficulty.Easy then
        -- Facile: attaque aléatoire
        return availableAttacks[math.random(1, #availableAttacks)].Name

    elseif difficulty == AIOpponent.Difficulty.Medium then
        -- Moyen: préfère les attaques avec plus de dégâts
        table.sort(availableAttacks, function(a, b)
            return a.Damage > b.Damage
        end)

        -- 60% de chance d'utiliser la meilleure attaque
        if math.random() < 0.6 then
            return availableAttacks[1].Name
        else
            return availableAttacks[math.random(1, #availableAttacks)].Name
        end

    else -- Hard
        -- Difficile: stratégie avancée
        local healthPercent = aiCharacter.CurrentHealth / aiCharacter.MaxHealth
        local opponentHealthPercent = opponentCharacter.CurrentHealth / opponentCharacter.MaxHealth

        -- Si l'ennemi a peu de vie, utiliser l'attaque la plus puissante pour finir
        if opponentHealthPercent < 0.3 then
            table.sort(availableAttacks, function(a, b)
                return a.Damage > b.Damage
            end)
            return availableAttacks[1].Name
        end

        -- Si on a peu de vie, utiliser les attaques ultimes si disponibles
        if healthPercent < 0.4 then
            for _, attack in ipairs(availableAttacks) do
                if attack.IsUltimate then
                    return attack.Name
                end
            end
        end

        -- Sinon, préférer les attaques avec bon ratio dégâts/cooldown
        table.sort(availableAttacks, function(a, b)
            local ratioA = a.Damage / a.Cooldown
            local ratioB = b.Damage / b.Cooldown
            return ratioA > ratioB
        end)

        return availableAttacks[1].Name
    end
end

function AIOpponent.TakeTurn(match, aiPlayerNumber)
    local aiCharacter, opponentCharacter

    if aiPlayerNumber == 1 then
        aiCharacter = match.Player1
        opponentCharacter = match.Player2
    else
        aiCharacter = match.Player2
        opponentCharacter = match.Player1
    end

    -- Choisir une attaque
    local attackName = AIOpponent.ChooseAttack(aiCharacter, opponentCharacter)

    if not attackName then
        -- Passer le tour si aucune attaque disponible
        return {
            Success = false,
            Reason = "Aucune attaque disponible"
        }
    end

    -- Exécuter l'attaque
    local result = CombatSystem.ProcessTurn(match, aiPlayerNumber, attackName)

    return result
end

return AIOpponent
