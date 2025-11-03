--[[
    CharacterSystem.lua
    Système de gestion des personnages, niveau et transformation
]]

local CharacterSystem = {}
CharacterSystem.__index = CharacterSystem

local CharacterDatabase = require(script.Parent.CharacterDatabase)

function CharacterSystem.new(characterName, player)
    local self = setmetatable({}, CharacterSystem)

    local characterData = CharacterDatabase:GetCharacter(characterName)
    if not characterData then
        warn("Character not found: " .. characterName)
        return nil
    end

    -- Copie des données de base
    self.Name = characterData.Name
    self.CharacterType = characterName
    self.Player = player

    -- Stats de base
    self.Level = 1
    self.Experience = 0
    self.ExperienceToNextLevel = 100

    -- Stats actuelles
    self.MaxHealth = characterData.BaseHealth
    self.CurrentHealth = characterData.BaseHealth
    self.Attack = characterData.BaseAttack
    self.Damage = characterData.BaseDamage
    self.Speed = characterData.BaseSpeed

    -- Caractéristiques et attaques
    self.PhysicalTraits = characterData.PhysicalTraits
    self.Attacks = characterData.Attacks
    self.MaxLevel = characterData.MaxLevel

    -- État de transformation
    self.IsTransformed = false
    self.TransformedForm = characterData.TransformedForm

    -- Cooldowns des attaques
    self.AttackCooldowns = {}
    for i, attack in ipairs(self.Attacks) do
        self.AttackCooldowns[attack.Name] = 0
    end

    return self
end

function CharacterSystem:GainExperience(amount)
    self.Experience = self.Experience + amount

    -- Vérifier si on peut monter de niveau
    while self.Experience >= self.ExperienceToNextLevel and self.Level < self.MaxLevel do
        self:LevelUp()
    end

    -- Si on atteint le niveau max, vérifier la transformation
    if self.Level >= self.MaxLevel and not self.IsTransformed then
        self:Transform()
    end
end

function CharacterSystem:LevelUp()
    self.Level = self.Level + 1
    self.Experience = self.Experience - self.ExperienceToNextLevel
    self.ExperienceToNextLevel = math.floor(self.ExperienceToNextLevel * 1.5)

    -- Amélioration des stats à chaque niveau
    local statsIncrease = 1.1 -- 10% d'augmentation par niveau
    self.MaxHealth = math.floor(self.MaxHealth * statsIncrease)
    self.CurrentHealth = self.MaxHealth
    self.Attack = math.floor(self.Attack * statsIncrease)
    self.Damage = math.floor(self.Damage * statsIncrease)
    self.Speed = math.floor(self.Speed * statsIncrease)

    print(string.format("%s est maintenant niveau %d!", self.Name, self.Level))
end

function CharacterSystem:Transform()
    if self.IsTransformed then
        return false, "Déjà transformé"
    end

    if self.Level < self.MaxLevel then
        return false, "Niveau insuffisant pour la transformation"
    end

    self.IsTransformed = true

    -- Appliquer les multiplicateurs de transformation
    local form = self.TransformedForm
    self.Name = form.Name
    self.MaxHealth = math.floor(self.MaxHealth * form.HealthMultiplier)
    self.CurrentHealth = self.MaxHealth
    self.Attack = math.floor(self.Attack * form.AttackMultiplier)
    self.Damage = math.floor(self.Damage * form.DamageMultiplier)
    self.Speed = math.floor(self.Speed * form.SpeedMultiplier)

    -- Ajouter l'attaque ultime
    table.insert(self.Attacks, form.NewAttack)
    self.AttackCooldowns[form.NewAttack.Name] = 0

    print(string.format("%s s'est transformé en %s!", self.CharacterType, form.Name))

    return true, "Transformation réussie!"
end

function CharacterSystem:CanUseAttack(attackName)
    local currentTime = tick()
    local lastUsed = self.AttackCooldowns[attackName]

    if not lastUsed then
        return false, "Attaque inconnue"
    end

    if currentTime - lastUsed < self:GetAttackCooldown(attackName) then
        return false, "Attaque en cooldown"
    end

    return true, "OK"
end

function CharacterSystem:GetAttackCooldown(attackName)
    for _, attack in ipairs(self.Attacks) do
        if attack.Name == attackName then
            return attack.Cooldown
        end
    end
    return 0
end

function CharacterSystem:UseAttack(attackName, target)
    local canUse, reason = self:CanUseAttack(attackName)
    if not canUse then
        return false, reason
    end

    -- Trouver l'attaque
    local attackData = nil
    for _, attack in ipairs(self.Attacks) do
        if attack.Name == attackName then
            attackData = attack
            break
        end
    end

    if not attackData then
        return false, "Attaque non trouvée"
    end

    -- Calculer les dégâts
    local baseDamage = attackData.Damage
    local totalDamage = baseDamage + self.Damage

    -- Appliquer les dégâts à la cible
    if target and target.TakeDamage then
        target:TakeDamage(totalDamage)
    end

    -- Mettre à jour le cooldown
    self.AttackCooldowns[attackName] = tick()

    print(string.format("%s utilise %s et inflige %d dégâts!", self.Name, attackName, totalDamage))

    return true, totalDamage
end

function CharacterSystem:TakeDamage(damage)
    self.CurrentHealth = math.max(0, self.CurrentHealth - damage)

    if self.CurrentHealth <= 0 then
        print(string.format("%s a été vaincu!", self.Name))
        return true -- Est mort
    end

    return false
end

function CharacterSystem:Heal(amount)
    self.CurrentHealth = math.min(self.MaxHealth, self.CurrentHealth + amount)
end

function CharacterSystem:GetStats()
    return {
        Name = self.Name,
        CharacterType = self.CharacterType,
        Level = self.Level,
        Experience = self.Experience,
        ExperienceToNextLevel = self.ExperienceToNextLevel,
        CurrentHealth = self.CurrentHealth,
        MaxHealth = self.MaxHealth,
        Attack = self.Attack,
        Damage = self.Damage,
        Speed = self.Speed,
        IsTransformed = self.IsTransformed,
        Attacks = self.Attacks
    }
end

return CharacterSystem
