# 🚀 Guide Rapide - Trouver vos Identifiants Roblox

Ce guide vous montre comment trouver facilement vos 3 identifiants nécessaires pour le déploiement automatique.

---

## 📝 Étape 1 : Créer votre Jeu sur Roblox

### Si vous n'avez pas encore de jeu :

1. **Ouvrez Roblox Studio**
   - Téléchargez depuis : https://www.roblox.com/create

2. **Créez un nouveau jeu**
   - Fichier → Nouveau (File → New)
   - Choisissez un template (par exemple "Baseplate")

3. **Publiez votre jeu**
   - Fichier → Publier sur Roblox (File → Publish to Roblox)
   - Donnez-lui un nom : "Brain Rot Battles"
   - Cliquez sur "Créer" ou "Create"

---

## 🆔 Étape 2 : Trouver le PLACE_ID

### Méthode 1 : Via l'URL du jeu (LA PLUS SIMPLE)

1. **Ouvrez votre navigateur** et allez sur https://www.roblox.com
2. **Cliquez sur "Créer" (Create)** en haut de la page
3. **Trouvez votre jeu** dans la liste
4. **Cliquez sur votre jeu** pour l'ouvrir
5. **Regardez l'URL** dans la barre d'adresse :

```
https://www.roblox.com/games/123456789/Brain-Rot-Battles
                              ^^^^^^^^^
                              C'EST VOTRE PLACE_ID !
```

**Exemple** : Si l'URL est `https://www.roblox.com/games/987654321/mon-jeu`
- Votre PLACE_ID est : `987654321`

### Méthode 2 : Via Roblox Studio

1. **Ouvrez votre jeu** dans Roblox Studio
2. **Allez dans** : Fichier → Paramètres du jeu (File → Game Settings)
3. **Onglet "Basic Info"**
4. Le **Place ID** est affiché en haut à gauche

---

## 🌍 Étape 3 : Trouver l'UNIVERSE_ID

### Méthode 1 : Via Creator Dashboard (LA PLUS SIMPLE)

1. **Allez sur** https://create.roblox.com/dashboard/creations
2. **Cliquez sur votre jeu** "Brain Rot Battles"
3. **Regardez l'URL** qui change :

```
https://create.roblox.com/dashboard/creations/experiences/111222333/overview
                                                          ^^^^^^^^^
                                                          C'EST VOTRE UNIVERSE_ID !
```

**Exemple** : Si l'URL est `https://create.roblox.com/dashboard/creations/experiences/555666777/overview`
- Votre UNIVERSE_ID est : `555666777`

### Méthode 2 : Via l'API Roblox

1. **Prenez votre PLACE_ID** de l'étape 2
2. **Ouvrez cette URL** dans votre navigateur (remplacez 123456789 par votre PLACE_ID) :

```
https://apis.roblox.com/universes/v1/places/123456789/universe
```

3. Vous verrez une réponse comme :
```json
{"universeId": 111222333}
```

4. Le nombre après `universeId` est votre **UNIVERSE_ID**

### Méthode 3 : Via Roblox Studio (Console)

1. **Ouvrez votre jeu** dans Roblox Studio
2. **Appuyez sur F9** pour ouvrir la console
3. **Collez et exécutez** ce code :
```lua
print("Universe ID:", game.GameId)
```
4. Le nombre affiché est votre **UNIVERSE_ID**

---

## 🔑 Étape 4 : Créer la ROBLOX_API_KEY

### Créer une Clé API

1. **Allez sur** https://create.roblox.com/credentials
   - Vous devez être connecté à votre compte Roblox

2. **Cliquez sur "Create API Key"** (Créer une clé API)

3. **Remplissez le formulaire** :
   - **Nom** : `GitHub Actions Deployment`
   - **Description** (optionnel) : `Clé pour déployer automatiquement mon jeu`

4. **Sélectionnez les permissions** :
   - Cochez : `Write` (Écriture) pour les **Assets**
   - OU cherchez : `universe-place-cloudbuild:write`
   - C'est la permission nécessaire pour publier le jeu

5. **Expiration** (optionnel) :
   - Vous pouvez définir une date d'expiration (recommandé : 1 an)
   - Ou laisser "No expiration" (pas d'expiration)

6. **Restrictions IP** (optionnel) :
   - Laissez vide pour GitHub Actions
   - Ou ajoutez les IPs de GitHub si vous voulez plus de sécurité

7. **Cliquez sur "Save and Generate Key"**

8. **IMPORTANT** : La clé s'affiche **UNE SEULE FOIS** !
   ```
   Exemple de clé :
   rbx-cloud-12345678-abcd-efgh-ijkl-mnopqrstuvwx_987654321
   ```

9. **Copiez immédiatement** cette clé et sauvegardez-la temporairement dans un fichier texte

⚠️ **ATTENTION** :
- Ne partagez JAMAIS cette clé
- Si vous la perdez, créez-en une nouvelle
- Elle commence généralement par `rbx-cloud-`

---

## 🔒 Étape 5 : Ajouter les Secrets dans GitHub

Maintenant que vous avez vos 3 identifiants, ajoutez-les à GitHub :

### 1. Allez sur votre Repository GitHub

1. **Ouvrez** votre repository : https://github.com/VOTRE_NOM/roblox_game
2. **Cliquez sur "Settings"** (Paramètres)
3. **Dans le menu de gauche** → "Secrets and variables" → "Actions"
4. **Cliquez sur "New repository secret"**

### 2. Ajoutez les 3 Secrets

#### Secret 1 : ROBLOX_API_KEY

1. **Name** : `ROBLOX_API_KEY` (exactement comme ça)
2. **Secret** : Collez votre clé API complète
   ```
   rbx-cloud-12345678-abcd-efgh-ijkl-mnopqrstuvwx_987654321
   ```
3. Cliquez sur **"Add secret"**

#### Secret 2 : ROBLOX_PLACE_ID

1. **Name** : `ROBLOX_PLACE_ID`
2. **Secret** : Collez votre Place ID (juste le nombre)
   ```
   987654321
   ```
3. Cliquez sur **"Add secret"**

#### Secret 3 : ROBLOX_UNIVERSE_ID

1. **Name** : `ROBLOX_UNIVERSE_ID`
2. **Secret** : Collez votre Universe ID (juste le nombre)
   ```
   555666777
   ```
3. Cliquez sur **"Add secret"**

### 3. Vérifiez

Vous devriez maintenant voir 3 secrets :
- ✅ ROBLOX_API_KEY (Updated X seconds ago)
- ✅ ROBLOX_PLACE_ID (Updated X seconds ago)
- ✅ ROBLOX_UNIVERSE_ID (Updated X seconds ago)

---

## ✅ Étape 6 : Tester le Déploiement

### Test Automatique

Le déploiement se fera automatiquement au prochain push ! Mais testons tout de suite :

1. **Allez dans l'onglet "Actions"** de votre repository
2. **Cliquez sur "Deploy to Roblox"** dans la liste de gauche
3. **Cliquez sur "Run workflow"** en haut à droite
4. **Sélectionnez votre branche** (claude/game-dev-expertise-011CUmZ4VJXVsZ9Gw3gAujT9)
5. **Cliquez sur "Run workflow"** (le bouton vert)

### Voir les Résultats

1. Un workflow va apparaître en cours d'exécution (cercle jaune 🟡)
2. Cliquez dessus pour voir les détails
3. Vous verrez les étapes :
   - ✅ Checkout code
   - ✅ Setup Aftman
   - ✅ Install Rojo
   - ✅ Build Roblox Place
   - ✅ Upload build artifact
   - ✅ Deploy to Roblox

4. Si tout est vert ✅, **c'est réussi !**

### Vérifier dans Roblox Studio

1. **Ouvrez Roblox Studio**
2. **Fichier → Recent** (ou Fichier → Ouvrir depuis Roblox)
3. **Ouvrez votre jeu** "Brain Rot Battles"
4. **Les changements du code devraient être là !**

---

## 📋 Récapitulatif des 3 Identifiants

| Identifiant | Où le trouver | Exemple |
|-------------|---------------|---------|
| **PLACE_ID** | URL du jeu : `roblox.com/games/123456/...` | `987654321` |
| **UNIVERSE_ID** | Creator Dashboard URL ou API | `555666777` |
| **API_KEY** | Creator Credentials (créer nouvelle clé) | `rbx-cloud-abc...xyz` |

---

## 🆘 Aide Rapide

### Je ne trouve pas mon jeu

1. Allez sur https://create.roblox.com/dashboard/creations
2. Si votre jeu n'apparaît pas, créez-en un nouveau dans Roblox Studio
3. Publiez-le avec Fichier → Publish to Roblox

### Ma clé API ne fonctionne pas

1. Vérifiez que vous avez copié la clé ENTIÈRE (elle est longue !)
2. Vérifiez que vous avez donné les permissions "Write" ou "universe-place-cloudbuild:write"
3. Créez une nouvelle clé si nécessaire

### Le déploiement échoue

1. Allez dans Actions → Cliquez sur le workflow échoué
2. Lisez l'erreur affichée
3. Les erreurs courantes :
   - "Invalid API Key" → Recréez une clé API
   - "Permission denied" → Ajoutez les bonnes permissions à la clé
   - "Place not found" → Vérifiez vos Place ID et Universe ID

### Besoin d'aide visuelle ?

Vidéo officielle Roblox sur les API Keys :
https://create.roblox.com/docs/cloud/open-cloud/usage-api-keys

Documentation Open Cloud :
https://create.roblox.com/docs/cloud/open-cloud

---

## 🎉 C'est Tout !

Une fois ces 3 secrets configurés, votre jeu se déploiera automatiquement à chaque push !

**Prochaine étape** : Testez le jeu dans Roblox Studio avec `rojo serve` 🚀
