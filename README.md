




# DoToken42 — Tokenizer Project (42 × Ethereum Sepolia)

## Choix de la plateforme

J'ai choisi **Ethereum Sepolia Testnet** pour les raisons suivantes :

- **Standard ERC-20** : le standard le plus documenté, le plus utilisé et le plus reconnu pour la création de tokens fongibles.
- **Compatibilité EVM** : Ethereum est la blockchain de référence pour les smart contracts, avec un écosystème d'outils mature (Remix, MetaMask, Etherscan).
- **Testnet accessible** : Sepolia est le testnet officiel d'Ethereum, avec des faucets gratuits et sans condition de solde mainnet.
- **Explorateur Etherscan** : outil de référence pour visualiser et interagir avec les smart contracts déployés.

## Choix du langage

Le smart contract est écrit en **Solidity (version 0.8.20)**, le langage natif des blockchains compatibles EVM. Ce choix s'impose naturellement par le standard ERC-20 qui est défini pour Solidity.

## Description du projet

Ce dépôt contient l'ensemble des ressources nécessaires à la création, au déploiement et à la documentation du token **DoToken42 (DO42)** sur Ethereum Sepolia Testnet.

### Structure du dépôt

```
.
├── README.md              ← Ce fichier
├── code/
│   └── DoToken42.sol      ← Smart contract Solidity du token
├── deployment/
│   └── deploy_guide.md    ← Guide de déploiement pas à pas
└── documentation/
    ├── whitepaper.md      ← Description complète du token
    └── contract_info.md   ← Adresse du contrat et réseau utilisé
```

## Informations du token

| Champ | Valeur |
|---|---|
| Nom | DoToken42 |
| Ticker | DO42 |
| Réseau | Ethereum Sepolia Testnet (Chain ID : 11155111) |
| Standard | ERC-20 |
| Supply initiale | 1 000 000 DO42 |
| Décimales | 18 |










































