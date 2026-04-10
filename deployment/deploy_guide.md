# Guide de déploiement — DoToken42 sur Ethereum Sepolia Testnet

> ⚠️ Ce projet utilise exclusivement le testnet Sepolia. Aucune vraie monnaie n'est utilisée.

---

## Prérequis

- Navigateur Chrome ou Firefox
- Extension MetaMask installée avec le réseau **Sepolia Testnet** configuré
- Des **SepoliaETH** gratuits obtenus via faucet

| Champ MetaMask | Valeur |
|---|---|
| Nom du réseau | Sepolia |
| Chain ID | 11155111 |
| Symbole | SepoliaETH |
| Explorateur | https://sepolia.etherscan.io |

---

## Étape 1 — Obtenir des SepoliaETH (faucet)

1. Aller sur **https://cloud.google.com/application/web3/faucet/ethereum/sepolia**
2. Se connecter avec un compte Google
3. Coller son adresse MetaMask (commence par `0x`)
4. Cliquer sur **"Send"** — on reçoit 0.05 SepoliaETH, largement suffisant

---

## Étape 2 — Ouvrir Remix IDE

Aller sur **https://remix.ethereum.org**

Dans le panneau gauche (explorateur de fichiers) :
1. Cliquer sur l'icône "Nouveau fichier"
2. Nommer le fichier `DoToken42.sol`
3. Coller le contenu complet du fichier `code/DoToken42.sol` de ce dépôt

---

## Étape 3 — Compiler le contrat

1. Cliquer sur l'onglet **"Solidity Compiler"** (icône en forme de S)
2. Sélectionner la version **0.8.20**
3. Cliquer sur **"Compile DoToken42.sol"**
4. Un tick vert confirme la réussite de la compilation

---

## Étape 4 — Déployer sur Sepolia

1. Cliquer sur l'onglet **"Deploy & Run Transactions"** (icône flèche)
2. Dans **Environment**, sélectionner **"Injected Provider - MetaMask"**
3. MetaMask s'ouvre — vérifier que le réseau est bien **Sepolia** (Chain ID 11155111)
4. Dans le champ **`initialSupply`**, entrer `1000000`
5. Cliquer sur **"Deploy"**
6. Confirmer la transaction dans MetaMask
7. Attendre ~15 secondes — la transaction est confirmée

---

## Étape 5 — Récupérer l'adresse du contrat

Après déploiement, dans le panneau **"Deployed Contracts"** de Remix (en bas à gauche), copier l'adresse du contrat. Elle ressemble à :

```
0xABCDEF1234567890ABCDEF1234567890ABCDEF12
```

Renseigner cette adresse dans `documentation/contract_info.md`.

---

## Étape 6 — Vérifier sur Etherscan Sepolia

1. Aller sur **https://sepolia.etherscan.io**
2. Rechercher l'adresse du contrat
3. Onglet **Contract** → **"Verify and Publish"**
4. Remplir :
   - Compiler Type : **Solidity (Single file)**
   - Compiler Version : **v0.8.20**
   - License : **MIT**
5. Coller le code source complet de `DoToken42.sol`
6. Cliquer **"Verify and Publish"**

Le ticker **DO42** est alors visible publiquement sur Etherscan.

---

## Sécurité — aucune clé en clair

Ce projet ne contient **aucune clé privée, aucun mot de passe, aucune clé API** dans les fichiers du dépôt. Le déploiement se fait entièrement via l'interface graphique de Remix et MetaMask.
