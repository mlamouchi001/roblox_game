# 🎮 Brain Rot Battles - Roblox Combat Game

Un jeu de combat sur Roblox mettant en scène des personnages Brain Rot avec des systèmes d'attaques personnalisées, d'évolution et de transformation !

## 🌟 Fonctionnalités

### 💪 Personnages Brain Rot
- **5 personnages uniques** : Skibidi Toilet, Sigma Male, Gyatt Master, Rizz King, Ohio Final Boss
- Chaque personnage possède des **caractéristiques physiques** uniques qui déterminent leurs attaques
- **Stats personnalisées** : Santé, Attaque, Dégâts, Vitesse

### ⚔️ Système de Combat
- **Attaques basées sur les caractéristiques** : Chaque personnage a des attaques liées à ses traits physiques
- **Système de cooldown** : Les attaques ont des temps de recharge
- **Calcul de dégâts dynamique** : Basé sur les stats de l'attaquant et du défenseur

### 📈 Système de Progression
- **Système d'expérience** : Gagnez de l'XP en combattant
- **Niveaux** : Montez jusqu'au niveau 10
- **Amélioration des stats** : +10% de toutes les stats par niveau

### 🔄 Transformations
- **Niveau maximum** : Au niveau 10, débloquez une transformation
- **Nouvelles formes** : Titan Skibidi, Gigachad Sigma, Gyatt God, etc.
- **Attaques ultimes** : Chaque forme transformée obtient une attaque spéciale surpuissante
- **Bonus de stats massifs** : 2x-3x les stats de base

### 🤖 IA Avancée
- **3 niveaux de difficulté** : Facile, Moyen, Difficile
- **Stratégies adaptatives** : L'IA s'adapte selon la situation du combat

## 🏗️ Structure du Projet

```
roblox_game/
├── src/
│   ├── shared/              # Code partagé client-serveur
│   │   ├── CharacterDatabase.lua    # Base de données des personnages
│   │   ├── CharacterSystem.lua      # Système de gestion des personnages
│   │   └── CombatSystem.lua         # Logique de combat
│   ├── server/              # Code serveur
│   │   ├── GameManager.lua          # Gestionnaire principal du jeu
│   │   └── AIOpponent.lua           # Système d'IA
│   └── client/              # Code client
│       └── UIController.lua         # Contrôleur d'interface
├── .github/
│   └── workflows/
│       └── deploy.yml       # Déploiement automatique
├── default.project.json     # Configuration Rojo
└── package.json            # Configuration npm
```

## 📦 Installation et Configuration

### Prérequis

1. **Rojo** - Outil de synchronisation Roblox
   ```bash
   # Installation via Aftman (recommandé)
   aftman add rojo-rbx/rojo

   # Ou téléchargez depuis https://github.com/rojo-rbx/rojo/releases
   ```

2. **Roblox Studio** - Éditeur de jeu Roblox
   - Téléchargez depuis https://www.roblox.com/create

3. **Node.js** (optionnel, pour le déploiement automatique)
   - Téléchargez depuis https://nodejs.org/

### 🚀 Démarrage Rapide

#### Option 1 : Développement Local avec Rojo

1. **Clonez le repository**
   ```bash
   git clone <repository-url>
   cd roblox_game
   ```

2. **Démarrez Rojo**
   ```bash
   rojo serve
   ```

3. **Connectez Roblox Studio**
   - Ouvrez Roblox Studio
   - Installez le plugin Rojo depuis https://roblox.github.io/rojo/
   - Cliquez sur "Connect" dans le plugin Rojo
   - Le serveur local (localhost:34872) devrait être détecté

4. **Testez le jeu**
   - Appuyez sur F5 dans Roblox Studio pour jouer

#### Option 2 : Build Direct

1. **Créez un fichier .rbxl**
   ```bash
   rojo build -o game.rbxl
   ```

2. **Ouvrez dans Roblox Studio**
   - Double-cliquez sur `game.rbxl`
   - Ou ouvrez-le depuis Roblox Studio

## 🤖 Déploiement Automatique

Le projet inclut une configuration GitHub Actions pour le déploiement automatique vers Roblox !

### Configuration du Déploiement Automatique

1. **Créez une clé API Roblox**
   - Allez sur https://create.roblox.com/credentials
   - Créez une nouvelle clé API avec les permissions "Write" pour les places

2. **Ajoutez les secrets GitHub**
   - Allez dans votre repository GitHub
   - Settings → Secrets and variables → Actions
   - Ajoutez ces secrets :
     - `ROBLOX_API_KEY` : Votre clé API Roblox
     - `ROBLOX_UNIVERSE_ID` : L'ID de votre univers de jeu
     - `ROBLOX_PLACE_ID` : L'ID de votre place

3. **Trouvez vos IDs Roblox**
   - Ouvrez votre jeu sur Roblox.com
   - L'URL ressemble à : `https://www.roblox.com/games/PLACE_ID/nom-du-jeu`
   - Pour l'Universe ID, allez dans Creator Dashboard → Game Settings

4. **Déploiement**
   - Chaque push sur `main`, `master` ou les branches `claude/**` déclenchera un déploiement
   - Vous pouvez aussi déclencher manuellement via l'onglet "Actions" de GitHub

### Workflow de Déploiement

Le workflow GitHub Actions :
1. ✅ Checkout du code
2. 🔧 Installation de Rojo
3. 🏗️ Build du jeu (.rbxl)
4. 📤 Upload de l'artefact
5. 🚀 Déploiement vers Roblox (si les secrets sont configurés)

## 🎮 Personnages Disponibles

### Skibidi Toilet
- **Type** : Équilibré
- **Transformation** : Titan Skibidi
- **Attaque ultime** : Titan Flush Beam (100 dégâts)
- **Spécialité** : Attaques à distance avec l'eau

### Sigma Male
- **Type** : Tank
- **Transformation** : Gigachad Sigma
- **Attaque ultime** : Omega Grindset Blast (120 dégâts)
- **Spécialité** : Haute résistance et puissance

### Gyatt Master
- **Type** : Rapide
- **Transformation** : Gyatt God
- **Attaque ultime** : Divine Gyatt Storm (110 dégâts)
- **Spécialité** : Vitesse et esquives

### Rizz King
- **Type** : Technique
- **Transformation** : Rizz Emperor
- **Attaque ultime** : Ultimate Rizz Wave (115 dégâts)
- **Spécialité** : Attaques de statut et contrôle

### Ohio Final Boss
- **Type** : Boss
- **Transformation** : True Ohio Form
- **Attaque ultime** : Ohio Apocalypse (150 dégâts)
- **Spécialité** : Dégâts massifs et chaos

## 🎯 Comment Jouer

1. **Sélection de personnage**
   - Au démarrage, choisissez votre personnage Brain Rot
   - Chaque personnage a des forces et faiblesses uniques

2. **Combat**
   - Utilisez les boutons d'attaque en bas de l'écran
   - Surveillez les cooldowns de vos attaques
   - Gérez vos points de vie

3. **Progression**
   - Gagnez de l'XP en combattant
   - Montez de niveau pour améliorer vos stats
   - Atteignez le niveau 10 pour débloquer la transformation

4. **Transformation**
   - Au niveau 10, transformez-vous automatiquement
   - Obtenez une nouvelle forme avec des stats boostées
   - Débloquez une attaque ultime dévastatrice

## 🔧 Développement

### Ajouter un Nouveau Personnage

Éditez `src/shared/CharacterDatabase.lua` :

```lua
["NouveauPerso"] = {
    Name = "Nom du Personnage",
    BaseHealth = 100,
    BaseAttack = 15,
    BaseDamage = 20,
    BaseSpeed = 18,

    PhysicalTraits = {
        Head = "Type de tête",
        Body = "Type de corps",
        Size = "Taille",
        Special = "Trait spécial"
    },

    Attacks = {
        {
            Name = "Nom de l'attaque",
            Damage = 20,
            Cooldown = 2,
            BasedOn = "Head", -- ou Body, Size, Special
            Description = "Description de l'attaque"
        }
    },

    MaxLevel = 10,
    TransformedForm = {
        Name = "Forme Transformée",
        HealthMultiplier = 2,
        AttackMultiplier = 1.8,
        DamageMultiplier = 2.2,
        SpeedMultiplier = 1.5,

        NewAttack = {
            Name = "Attaque Ultime",
            Damage = 100,
            Cooldown = 5,
            Description = "Description",
            IsUltimate = true
        }
    }
}
```

### Modifier les Stats de Base

Ajustez les multiplicateurs dans `src/shared/CharacterSystem.lua` :

```lua
-- Ligne ~60 - Augmentation des stats par niveau
local statsIncrease = 1.1 -- 10% par niveau

-- Ligne ~80 - XP requise pour le niveau suivant
self.ExperienceToNextLevel = math.floor(self.ExperienceToNextLevel * 1.5)
```

## 🐛 Dépannage

### Rojo ne se connecte pas
- Vérifiez que Rojo est en cours d'exécution (`rojo serve`)
- Vérifiez que le port 34872 n'est pas bloqué
- Redémarrez Roblox Studio

### Le déploiement GitHub Actions échoue
- Vérifiez que tous les secrets sont correctement configurés
- Vérifiez que votre clé API a les bonnes permissions
- Consultez les logs dans l'onglet Actions de GitHub

### Erreurs de script dans Roblox
- Ouvrez la fenêtre Output (View → Output)
- Vérifiez les erreurs Lua
- Assurez-vous que tous les modules sont correctement synchronisés

## 📝 License

Ce projet est sous licence MIT.

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à :
- Signaler des bugs
- Proposer de nouvelles fonctionnalités
- Soumettre des pull requests
- Ajouter de nouveaux personnages Brain Rot

## 📧 Contact

Pour toute question ou support, ouvrez une issue sur GitHub.

---

**Créé avec ❤️ pour la communauté Brain Rot de Roblox**
