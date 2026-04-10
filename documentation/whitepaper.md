# DoToken42 — Documentation technique

## Présentation

**DoToken42 (DO42)** est un token ERC-20 déployé sur Ethereum Sepolia Testnet dans le cadre du projet Tokenizer de l'école 42.

Il implémente manuellement le standard ERC-20 en Solidity, sans dépendance externe (pas d'import OpenZeppelin), afin de démontrer la compréhension complète du fonctionnement d'un smart contract de token, de sa sécurité et de son déploiement sur une blockchain publique.

---

## Spécifications

| Propriété | Valeur |
|---|---|
| Nom | DoToken42 |
| Ticker | DO42 |
| Standard | ERC-20 |
| Blockchain | Ethereum Sepolia Testnet (Chain ID : 11155111) |
| Compilateur | Solidity 0.8.20 |
| Supply initiale | 1 000 000 DO42 |
| Décimales | 18 |
| Licence | MIT |

---

## Fonctions disponibles

### Lecture (gratuites, ne modifient pas l'état)

| Fonction | Description |
|---|---|
| `balanceOf(address)` | Retourne le solde d'une adresse |
| `allowance(owner, spender)` | Retourne le montant autorisé pour un spender |
| `name()` | Retourne "DoToken42" |
| `symbol()` | Retourne "DO42" |
| `decimals()` | Retourne 18 |
| `totalSupply()` | Retourne l'offre totale en circulation |
| `owner()` | Retourne l'adresse du propriétaire |

### Écriture (nécessitent une transaction)

| Fonction | Accès | Description |
|---|---|---|
| `transfer(to, amount)` | Tout le monde | Envoie des tokens à une adresse |
| `approve(spender, amount)` | Tout le monde | Autorise un tiers à dépenser des tokens |
| `transferFrom(from, to, amount)` | Tout le monde (si allowance) | Transfère via une autorisation préalable |
| `mint(to, amount)` | **Owner uniquement** | Crée de nouveaux tokens |
| `burn(amount)` | Tout le monde | Détruit ses propres tokens |
| `transferOwnership(newOwner)` | **Owner uniquement** | Transfère la propriété du contrat |

---

## Sécurité et ownership

### Système d'ownership

- À la création, `owner` = adresse du déployeur
- Le modificateur `onlyOwner` protège `mint()` et `transferOwnership()`
- Tout appel non autorisé est rejeté avec le message `"DoToken42: caller is not the owner"`

### Protections intégrées

- Aucun transfert vers `address(0)` n'est possible
- Les balances et allowances insuffisantes sont vérifiées avant toute opération
- Solidity 0.8.x protège nativement contre les overflow/underflow arithmétiques

---

## Utiliser le token sur Etherscan

1. Aller sur **https://sepolia.etherscan.io**
2. Rechercher l'adresse du contrat (voir `contract_info.md`)
3. Onglet **Contract** → **"Write Contract"**
4. Cliquer **"Connect to Web3"** pour connecter MetaMask
5. Utiliser les fonctions directement depuis l'interface

### Démonstrations possibles lors de l'évaluation

| Action | Fonction |
|---|---|
| Voir son solde | `balanceOf(votre_adresse)` onglet Read |
| Envoyer des tokens | `transfer(adresse, montant)` |
| Créer plus de tokens | `mint(adresse, montant)` — owner seulement |
| Brûler des tokens | `burn(montant)` |
| Autoriser un tiers | `approve(adresse, montant)` |

> Les montants sont en unités avec 18 décimales. Pour 1 DO42 : entrer `1000000000000000000`

### Ajouter DO42 dans MetaMask

1. MetaMask → **"Import tokens"**
2. Coller l'adresse du contrat
3. Symbol (DO42) et Decimals (18) se remplissent automatiquement
4. Confirmer — le solde DO42 apparaît
