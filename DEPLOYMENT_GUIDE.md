# 🚀 Guide de Déploiement Automatique - Brain Rot Battles

Ce guide vous explique comment configurer le déploiement automatique de votre jeu Roblox via GitHub Actions.

## 📋 Prérequis

1. Un compte Roblox
2. Un jeu/place Roblox créé
3. Un repository GitHub (ce projet)
4. Accès aux Creator Credentials de Roblox

## 🔑 Étape 1 : Créer une Clé API Roblox

### 1.1 Accéder aux Creator Credentials

1. Connectez-vous sur https://create.roblox.com
2. Allez dans **Creator Dashboard**
3. Dans le menu de gauche, cliquez sur **Credentials** (ou Identifiants)
4. L'URL sera : https://create.roblox.com/credentials

### 1.2 Créer une Nouvelle Clé API

1. Cliquez sur **"Create API Key"**
2. Donnez un nom descriptif : `GitHub Actions Deploy`
3. **Permissions requises** :
   - Cochez `universe-place-cloudbuild:write` ou `Write` pour les places
   - Vous pouvez aussi donner accès à `Read` si nécessaire

4. **Sécurité** :
   - Ajoutez une restriction IP si possible (optionnel mais recommandé)
   - Définissez une date d'expiration (recommandé : 1 an)

5. Cliquez sur **"Save and Generate Key"**
6. **IMPORTANT** : Copiez la clé immédiatement, elle ne sera plus affichée !

## 🆔 Étape 2 : Trouver vos IDs Roblox

### 2.1 Trouver le Place ID

1. Ouvrez votre jeu sur Roblox.com
2. L'URL ressemble à : `https://www.roblox.com/games/1234567890/nom-du-jeu`
3. Le nombre `1234567890` est votre **PLACE_ID**

**Alternative** :
1. Ouvrez Roblox Studio
2. Ouvrez votre jeu
3. File → Game Settings → Basic Info
4. Le **Place ID** est affiché en haut

### 2.2 Trouver l'Universe ID

**Méthode 1 : Via Creator Dashboard**
1. Allez sur https://create.roblox.com/dashboard/creations
2. Cliquez sur votre jeu
3. L'URL change pour : `https://create.roblox.com/dashboard/creations/experiences/9876543210/...`
4. Le nombre `9876543210` est votre **UNIVERSE_ID**

**Méthode 2 : Via l'API Roblox**
1. Utilisez cette URL : `https://apis.roblox.com/universes/v1/places/PLACE_ID/universe`
2. Remplacez `PLACE_ID` par votre Place ID
3. La réponse JSON contient l'`universeId`

**Méthode 3 : Via Roblox Studio**
1. Ouvrez votre jeu dans Roblox Studio
2. View → Output
3. Exécutez ce code dans la console :
   ```lua
   print(game.GameId)
   ```

## 🔒 Étape 3 : Configurer les Secrets GitHub

### 3.1 Accéder aux Secrets

1. Allez sur votre repository GitHub
2. Cliquez sur **Settings** (Paramètres)
3. Dans le menu de gauche, allez dans **Secrets and variables** → **Actions**
4. Cliquez sur **New repository secret**

### 3.2 Ajouter les Secrets

Créez **3 secrets** avec ces noms exacts :

#### Secret 1 : ROBLOX_API_KEY
- **Name** : `ROBLOX_API_KEY`
- **Secret** : Collez la clé API que vous avez créée à l'étape 1
- Cliquez sur **Add secret**

#### Secret 2 : ROBLOX_PLACE_ID
- **Name** : `ROBLOX_PLACE_ID`
- **Secret** : Entrez votre Place ID (trouvé à l'étape 2.1)
- Cliquez sur **Add secret**

#### Secret 3 : ROBLOX_UNIVERSE_ID
- **Name** : `ROBLOX_UNIVERSE_ID`
- **Secret** : Entrez votre Universe ID (trouvé à l'étape 2.2)
- Cliquez sur **Add secret**

### 3.3 Vérifier les Secrets

Vous devriez voir 3 secrets dans la liste :
- ✅ ROBLOX_API_KEY
- ✅ ROBLOX_PLACE_ID
- ✅ ROBLOX_UNIVERSE_ID

## 🎯 Étape 4 : Tester le Déploiement

### 4.1 Déploiement Automatique

Le workflow se déclenche automatiquement sur :
- Push vers `main` ou `master`
- Push vers les branches `claude/**`
- Pull requests vers `main` ou `master`

Pour tester :
```bash
git add .
git commit -m "Test automatic deployment"
git push
```

### 4.2 Déploiement Manuel

1. Allez dans l'onglet **Actions** de votre repository
2. Sélectionnez le workflow **"Deploy to Roblox"**
3. Cliquez sur **"Run workflow"**
4. Sélectionnez la branche
5. Cliquez sur **"Run workflow"**

### 4.3 Vérifier le Déploiement

1. Dans l'onglet **Actions**, cliquez sur le workflow en cours
2. Vous verrez les étapes :
   - ✅ Checkout code
   - ✅ Setup Aftman
   - ✅ Install Rojo
   - ✅ Build Roblox Place
   - ✅ Upload build artifact
   - ✅ Deploy to Roblox

3. Si tout est vert ✅, le déploiement a réussi !

4. Vérifiez sur Roblox :
   - Ouvrez Roblox Studio
   - File → Recent → Votre jeu
   - Les changements devraient être présents

## 🔧 Dépannage

### Erreur : "Invalid API Key"

**Problème** : La clé API n'est pas valide ou a expiré.

**Solution** :
1. Vérifiez que vous avez copié la clé complète
2. Recréez une nouvelle clé API sur Creator Dashboard
3. Mettez à jour le secret `ROBLOX_API_KEY` dans GitHub

### Erreur : "Permission denied"

**Problème** : La clé API n'a pas les bonnes permissions.

**Solution** :
1. Allez sur Creator Credentials
2. Éditez votre clé API
3. Assurez-vous que `universe-place-cloudbuild:write` est coché
4. Sauvegardez les changements

### Erreur : "Place not found"

**Problème** : Le PLACE_ID ou UNIVERSE_ID est incorrect.

**Solution** :
1. Vérifiez vos IDs avec les méthodes de l'étape 2
2. Mettez à jour les secrets dans GitHub
3. Relancez le workflow

### Erreur : "Build failed"

**Problème** : Erreur dans le code Lua ou configuration Rojo.

**Solution** :
1. Consultez les logs détaillés dans l'onglet Actions
2. Testez le build localement : `rojo build -o game.rbxl`
3. Corrigez les erreurs de syntaxe
4. Recommitez et push

### Le workflow ne se déclenche pas

**Problème** : Le workflow n'est pas activé ou la branche n'est pas surveillée.

**Solution** :
1. Vérifiez que le fichier `.github/workflows/deploy.yml` existe
2. Vérifiez que vous pushez sur `main`, `master` ou `claude/**`
3. Allez dans Actions → Enable workflows si nécessaire

## 📊 Monitoring du Déploiement

### Voir l'Historique

1. Onglet **Actions**
2. Cliquez sur un workflow
3. Consultez les logs de chaque étape

### Notifications

Configurez les notifications GitHub :
1. Settings → Notifications
2. Activez les notifications pour les workflows

### Badges

Ajoutez un badge de build dans votre README :

```markdown
![Deploy to Roblox](https://github.com/USERNAME/REPO/actions/workflows/deploy.yml/badge.svg)
```

## 🎨 Personnalisation du Workflow

### Changer les Branches de Déploiement

Éditez `.github/workflows/deploy.yml` :

```yaml
on:
  push:
    branches:
      - main
      - develop  # Ajoutez vos branches
      - feature/*
```

### Ajouter des Tests

Ajoutez un job de test avant le déploiement :

```yaml
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Run tests
        run: rojo test

  build:
    needs: test  # Attend que les tests passent
    # ... reste du build
```

### Déploiement Conditionnel

Déployer seulement si le commit contient un mot-clé :

```yaml
- name: Deploy to Roblox
  if: contains(github.event.head_commit.message, '[deploy]')
  run: ...
```

## ✅ Checklist de Configuration

Utilisez cette checklist pour vérifier votre configuration :

- [ ] Compte Roblox créé
- [ ] Jeu/place Roblox créé et publié
- [ ] Clé API Roblox créée avec bonnes permissions
- [ ] Place ID trouvé
- [ ] Universe ID trouvé
- [ ] Secret ROBLOX_API_KEY ajouté dans GitHub
- [ ] Secret ROBLOX_PLACE_ID ajouté dans GitHub
- [ ] Secret ROBLOX_UNIVERSE_ID ajouté dans GitHub
- [ ] Fichier `.github/workflows/deploy.yml` présent
- [ ] Premier push effectué
- [ ] Workflow exécuté avec succès
- [ ] Changements visibles dans Roblox Studio

## 🎓 Ressources Supplémentaires

- [Documentation Rojo](https://rojo.space/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Roblox Open Cloud](https://create.roblox.com/docs/cloud/open-cloud)
- [rbxcloud CLI](https://github.com/roblox/cloud-cli)

## 💡 Conseils Pro

1. **Sécurité** : Ne partagez JAMAIS votre clé API
2. **Backups** : Gardez des sauvegardes locales de votre jeu
3. **Branches** : Utilisez des branches pour développer, `main` pour production
4. **Tests** : Testez toujours localement avec `rojo build` avant de push
5. **Versions** : Utilisez des tags Git pour marquer les versions : `git tag v1.0.0`

---

**Besoin d'aide ?** Ouvrez une issue sur GitHub !
