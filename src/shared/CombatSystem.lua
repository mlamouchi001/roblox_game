--[[
    CombatSystem.lua
    Système de combat entre personnages
]]

local CombatSystem = {}

function CombatSystem.CalculateDamage(attacker, defender, attackData)
    -- Dégâts de base de l'attaque
    local baseDamage = attackData.Damage

    -- Ajouter les stats de l'attaquant
    local totalDamage = baseDamage + attacker.Damage

    -- Facteur aléatoire (95% - 105% des dégâts)
    local randomFactor = 0.95 + (math.random() * 0.1)
    totalDamage = math.floor(totalDamage * randomFactor)

    -- Réduction basée sur l'attaque du défenseur (plus d'attaque = plus de résistance)
    local damageReduction = defender.Attack * 0.5
    totalDamage = math.max(1, totalDamage - damageReduction)

    return totalDamage
end

function CombatSystem.ExecuteAttack(attacker, defender, attackName)
    -- Vérifier si l'attaquant peut utiliser l'attaque
    local canUse, reason = attacker:CanUseAttack(attackName)
    if not canUse then
        return {
            Success = false,
            Reason = reason,
            Damage = 0
        }
    end

    -- Trouver les données de l'attaque
    local attackData = nil
    for _, attack in ipairs(attacker.Attacks) do
        if attack.Name == attackName then
            attackData = attack
            break
        end
    end

    if not attackData then
        return {
            Success = false,
            Reason = "Attaque non trouvée",
            Damage = 0
        }
    end

    -- Calculer les dégâts
    local damage = CombatSystem.CalculateDamage(attacker, defender, attackData)

    -- Appliquer les dégâts
    local isDead = defender:TakeDamage(damage)

    -- Mettre à jour le cooldown
    attacker.AttackCooldowns[attackName] = tick()

    -- Donner de l'expérience si l'attaque tue l'ennemi
    if isDead then
        local expGain = math.floor(defender.Level * 50)
        attacker:GainExperience(expGain)
    else
        -- Expérience partielle pour avoir fait des dégâts
        attacker:GainExperience(5)
    end

    return {
        Success = true,
        Damage = damage,
        AttackName = attackName,
        AttackDescription = attackData.Description,
        AttackerName = attacker.Name,
        DefenderName = defender.Name,
        DefenderDead = isDead,
        AttackerStats = attacker:GetStats(),
        DefenderStats = defender:GetStats()
    }
end

function CombatSystem.CreateMatch(player1Character, player2Character)
    return {
        Player1 = player1Character,
        Player2 = player2Character,
        Turn = 1,
        CurrentTurn = 1, -- 1 pour joueur 1, 2 pour joueur 2
        IsActive = true,
        StartTime = tick(),
        History = {}
    }
end

function CombatSystem.ProcessTurn(match, attackingPlayer, attackName)
    if not match.IsActive then
        return {
            Success = false,
            Reason = "Le match n'est pas actif"
        }
    end

    -- Vérifier que c'est le bon tour
    local attacker, defender
    if attackingPlayer == 1 then
        if match.CurrentTurn ~= 1 then
            return {
                Success = false,
                Reason = "Ce n'est pas votre tour"
            }
        end
        attacker = match.Player1
        defender = match.Player2
    else
        if match.CurrentTurn ~= 2 then
            return {
                Success = false,
                Reason = "Ce n'est pas votre tour"
            }
        end
        attacker = match.Player2
        defender = match.Player1
    end

    -- Exécuter l'attaque
    local result = CombatSystem.ExecuteAttack(attacker, defender, attackName)

    -- Ajouter à l'historique
    table.insert(match.History, {
        Turn = match.Turn,
        Attacker = attackingPlayer,
        Result = result,
        Time = tick()
    })

    -- Si le défenseur est mort, terminer le match
    if result.DefenderDead then
        match.IsActive = false
        match.Winner = attackingPlayer
        match.EndTime = tick()
    else
        -- Changer de tour
        match.CurrentTurn = (match.CurrentTurn == 1) and 2 or 1
        if match.CurrentTurn == 1 then
            match.Turn = match.Turn + 1
        end
    end

    return result
end

return CombatSystem
