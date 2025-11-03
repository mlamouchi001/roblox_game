--[[
    CharacterDatabase.lua
    Base de données des personnages Brain Rot avec leurs caractéristiques
]]

local CharacterDatabase = {}

CharacterDatabase.Characters = {
    ["Skibidi"] = {
        Name = "Skibidi Toilet",
        BaseHealth = 100,
        BaseAttack = 15,
        BaseDamage = 20,
        BaseSpeed = 18,

        -- Caractéristiques physiques qui déterminent les attaques
        PhysicalTraits = {
            Head = "Toilet",
            Body = "Porcelain",
            Size = "Medium",
            Special = "Flush"
        },

        -- Attaques basées sur les caractéristiques
        Attacks = {
            {
                Name = "Flush Attack",
                Damage = 20,
                Cooldown = 2,
                BasedOn = "Head",
                Description = "Projette de l'eau avec force"
            },
            {
                Name = "Porcelain Strike",
                Damage = 15,
                Cooldown = 1.5,
                BasedOn = "Body",
                Description = "Frappe solide avec le corps"
            },
            {
                Name = "Spin Assault",
                Damage = 25,
                Cooldown = 3,
                BasedOn = "Special",
                Description = "Rotation rapide pour attaquer"
            }
        },

        -- Niveau max et transformation
        MaxLevel = 10,
        TransformedForm = {
            Name = "Titan Skibidi",
            HealthMultiplier = 2,
            AttackMultiplier = 1.8,
            DamageMultiplier = 2.2,
            SpeedMultiplier = 1.5,

            NewAttack = {
                Name = "Titan Flush Beam",
                Damage = 100,
                Cooldown = 5,
                Description = "Rayon laser d'eau surpuissant",
                IsUltimate = true
            }
        }
    },

    ["Sigma"] = {
        Name = "Sigma Male",
        BaseHealth = 120,
        BaseAttack = 20,
        BaseDamage = 18,
        BaseSpeed = 15,

        PhysicalTraits = {
            Head = "Chad Face",
            Body = "Muscular",
            Size = "Large",
            Special = "Grindset"
        },

        Attacks = {
            {
                Name = "Chad Punch",
                Damage = 25,
                Cooldown = 2,
                BasedOn = "Body",
                Description = "Coup de poing puissant"
            },
            {
                Name = "Grindset Focus",
                Damage = 15,
                Cooldown = 1,
                BasedOn = "Special",
                Description = "Concentration mentale qui augmente les dégâts"
            },
            {
                Name = "Alpha Stance",
                Damage = 20,
                Cooldown = 2.5,
                BasedOn = "Head",
                Description = "Posture intimidante"
            }
        },

        MaxLevel = 10,
        TransformedForm = {
            Name = "Gigachad Sigma",
            HealthMultiplier = 2.5,
            AttackMultiplier = 2,
            DamageMultiplier = 2,
            SpeedMultiplier = 1.3,

            NewAttack = {
                Name = "Omega Grindset Blast",
                Damage = 120,
                Cooldown = 6,
                Description = "Libère toute la puissance du grindset",
                IsUltimate = true
            }
        }
    },

    ["Gyatt"] = {
        Name = "Gyatt Master",
        BaseHealth = 90,
        BaseAttack = 12,
        BaseDamage = 22,
        BaseSpeed = 22,

        PhysicalTraits = {
            Head = "Shocked Face",
            Body = "Flexible",
            Size = "Small",
            Special = "Reaction"
        },

        Attacks = {
            {
                Name = "Shock Wave",
                Damage = 18,
                Cooldown = 1.5,
                BasedOn = "Head",
                Description = "Onde de choc de surprise"
            },
            {
                Name = "Reaction Burst",
                Damage = 30,
                Cooldown = 3,
                BasedOn = "Special",
                Description = "Explosion de réaction"
            },
            {
                Name = "Flex Dodge",
                Damage = 10,
                Cooldown = 1,
                BasedOn = "Body",
                Description = "Esquive flexible avec contre-attaque"
            }
        },

        MaxLevel = 10,
        TransformedForm = {
            Name = "Gyatt God",
            HealthMultiplier = 1.8,
            AttackMultiplier = 1.5,
            DamageMultiplier = 2.5,
            SpeedMultiplier = 2,

            NewAttack = {
                Name = "Divine Gyatt Storm",
                Damage = 110,
                Cooldown = 5,
                Description = "Tempête de réactions surpuissantes",
                IsUltimate = true
            }
        }
    },

    ["Rizz"] = {
        Name = "Rizz King",
        BaseHealth = 110,
        BaseAttack = 18,
        BaseDamage = 16,
        BaseSpeed = 20,

        PhysicalTraits = {
            Head = "Charismatic",
            Body = "Stylish",
            Size = "Medium",
            Special = "Charm"
        },

        Attacks = {
            {
                Name = "Charm Blast",
                Damage = 20,
                Cooldown = 2,
                BasedOn = "Special",
                Description = "Attaque charismatique"
            },
            {
                Name = "Style Strike",
                Damage = 22,
                Cooldown = 2,
                BasedOn = "Body",
                Description = "Coup élégant"
            },
            {
                Name = "Charisma Aura",
                Damage = 12,
                Cooldown = 1,
                BasedOn = "Head",
                Description = "Aura qui déstabilise l'ennemi"
            }
        },

        MaxLevel = 10,
        TransformedForm = {
            Name = "Rizz Emperor",
            HealthMultiplier = 2.2,
            AttackMultiplier = 1.9,
            DamageMultiplier = 2.3,
            SpeedMultiplier = 1.7,

            NewAttack = {
                Name = "Ultimate Rizz Wave",
                Damage = 115,
                Cooldown = 5.5,
                Description = "Vague de charisme dévastateur",
                IsUltimate = true
            }
        }
    },

    ["Ohio"] = {
        Name = "Ohio Final Boss",
        BaseHealth = 150,
        BaseAttack = 14,
        BaseDamage = 24,
        BaseSpeed = 12,

        PhysicalTraits = {
            Head = "Mysterious",
            Body = "Heavy",
            Size = "XLarge",
            Special = "Chaos"
        },

        Attacks = {
            {
                Name = "Chaos Strike",
                Damage = 28,
                Cooldown = 3,
                BasedOn = "Special",
                Description = "Frappe chaotique imprévisible"
            },
            {
                Name = "Heavy Slam",
                Damage = 35,
                Cooldown = 4,
                BasedOn = "Body",
                Description = "Écrasement massif"
            },
            {
                Name = "Mystery Blast",
                Damage = 18,
                Cooldown = 2,
                BasedOn = "Head",
                Description = "Explosion mystérieuse"
            }
        },

        MaxLevel = 10,
        TransformedForm = {
            Name = "True Ohio Form",
            HealthMultiplier = 3,
            AttackMultiplier = 2.2,
            DamageMultiplier = 2.5,
            SpeedMultiplier = 1.4,

            NewAttack = {
                Name = "Ohio Apocalypse",
                Damage = 150,
                Cooldown = 7,
                Description = "Déchaîne le chaos absolu de l'Ohio",
                IsUltimate = true
            }
        }
    }
}

function CharacterDatabase:GetCharacter(characterName)
    return self.Characters[characterName]
end

function CharacterDatabase:GetAllCharacters()
    local characters = {}
    for name, _ in pairs(self.Characters) do
        table.insert(characters, name)
    end
    return characters
end

return CharacterDatabase
