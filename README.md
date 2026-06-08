# STE SCODA — Gestion Commerciale / Gestion de Stock

Application de gestion commerciale pour grossistes en alimentation (Tunisie).
Système de facturation, stock, comptabilité clients et reporting.

---

## Description

SCODA est un système de gestion complet pour la distribution de gros. Il couvre
l'intégralité du cycle commercial :

- **Achats** : Bons d'approvisionnement fournisseurs
- **Stock** : Articles, inventaire, valorisation, alertes de seuil minimum
- **Ventes** : Facturation, bons de livraison, avoirs, avances clients
- **Comptabilité clients** : Échéancier, balance, relevés, impayés
- **Paiements** : Encaissements par chèque ou espèces
- **TVA** : Calcul multi-taux (7%, 13%, 17%/19%, 29%/30%)
- **Reporting** : Chiffre d'affaires, état stock, mouvements, TVA

---

## Auteur et historique

| Attribut | Valeur |
|----------|--------|
| **Auteur** | GUETTARI MOULDI |
| **Copyright** | 1993, MOULDI |
| **Première version** | 1987 (fichier DCDCL.DBF) |
| **Dernière mise à jour** | 2018 |
| **Société** | SCODA SARL — Société de Commerce de Gros |
| **Adresse** | Route du Kef KM5, Rue 4267 No 25, Tunis |
| **Tél** | 610.054 |
| **Fax** | 610.686 |
| **Matricule Fiscal** | 046790/Q |
| **Technologie** | FoxPro 2.x / FoxBase+, Clipper Summer '87 |
| **Runtime** | Computer Logic serti (TM) V1.2000 — Tél : 845.249 - 781.300 |

---

## Installation

### Prérequis

- MS-DOS 5.0+ ou Windows 95/98/XP (mode commande)
- FoxPro 2.x runtime (**MFOXPLUS.EXE**, **MFOXPLUS.OVL**, **MFOXPLUS.RSC**)
  — ou Clipper Summer '87 pour recompilation
- Lecteur LPT1 pour impression locale, LPT2 pour impression réseau
- Environ 30 Mo d'espace disque

### Procédure

1. **Copier les fichiers** dans un répertoire, ex. `D:\SCODA` :

   ```
   C:\> copy *.* D:\SCODA
   ```

2. **Vérifier l'environnement FoxPro** : le répertoire doit contenir :

   ```
   MFOXPLUS.EXE      (runtime)
   MFOXPLUS.OVL      (overlay)
   MFOXPLUS.RSC      (ressources)
   ```

3. **Reconstruire les index** (optionnel, recommandé après copie) :

   ```
   D:\SCODA> MFOXPLUS ETLNTX
   ```
   — ou directement :
   ```
   D:\SCODA> ETLNTX.EXE
   ```

### Démarrage

**Mode interprété (FoxPro)** :
```
D:\SCODA> MFOXPLUS AUTOR
```

**Mode compilé (Clipper, autonome)** :
```
D:\SCODA> AUTOR.EXE
```

**Autres modules compilés disponibles** :
- `A2003.EXE` à `A2018.EXE` — Copies autonomes du menu principal
- `AVOIR.EXE` — Avoirs
- `CONRELE.EXE` — Relevés clients
- `ETLNTX.EXE` — Réindexation
- `FICHIER.EXE` — Reconstruction
- `STOCK.EXE` — Menu stock
- `MENUDC.EXE` — Menu dédié
- `RELEVE.EXE` — Édition relevés
- `SCOMODFA.EXE` — Modification factures
- `ZAPPER.EXE` — Utilitaire FoxPro

---

## Utilisation — Guide pas à pas

### Menu principal (AUTOR.PRG)

```
                    STE SCODA
        2002  GESTION COMMERCIALE  2002

    ┌─────────────────┐    ┌──────────────────┐
    │    TENUE        │    │   MOUVEMENTS     │
    │ [A] Articles    │    │ [B] Bons appros  │
    │     Clients     │    │     BL / Factures│
    │     Fournisseurs│    │     Avoirs       │
    │ [I] Demande prix│    │                  │
    └─────────────────┘    └──────────────────┘

    ┌─────────────────┐    ┌──────────────────┐
    │    DIVERS       │    │  INFORMATION     │
    │ [C] Éditions    │    │ [D] Sauvegarde   │
    │     Consult.    │    │ [F] Indexation   │
    │ [G] Modif. No   │    │ [J] Chiffre Aff. │
    └─────────────────┘    └──────────────────┘
```

### 1. Gestion des articles (menu A → A)

1. Appuyer sur **A** au menu principal
2. Appuyer sur **A** pour "Tenue des articles" (création)
3. Saisir le code article (16 caractères max)
4. Saisir désignation, emplacement, prix vente, prix revient
5. Saisir stock minimum pour les alertes
6. Saisir le **code TVA** :
   - `0` = Exonéré
   - `1` = 17%
   - `2` = 29%
   - `3` = 7%

### 2. Gestion des clients (menu A → D)

1. Appuyer sur **A** puis **D** pour "Tenue des Clients"
2. Saisir le code client (6 chiffres)
3. Remplir : nom, adresse, téléphone, ville
4. Définir le mode de paiement (`MDP`) :
   - `COMPTANT` = Paiement comptant
   - `CREDIT` = Paiement à crédit
5. Les remises en % :
   - `REMISEBL` = Remise sur bon de livraison
   - `REMISEFA` = Remise sur facture

### 3. Saisie d'une facture/vente (menu B → D)

1. Appuyer sur **B** au menu principal
2. Appuyer sur **D** pour "Gestion des Ventes"
3. Saisir le **code client** (6 chiffres, ou `999999` pour client de passage)
4. Saisir le **numéro de commande** et sa **date**
5. Saisir les articles ligne par ligne :
   - Référence article → quantité → prix unitaire
   - La validation est automatique après chaque ligne
6. Corriger si besoin (touche **C**)
7. Valider (touche **V**) — la facture est enregistrée :
   - Le stock diminue
   - Le compte client est débité
   - Le compteur de facture s'incrémente

### 4. Encaissement (menu B → F)

1. Appuyer sur **B** puis **F** pour "Paiement Des Factures"
2. Sélectionner le client
3. Saisir le montant payé et le mode de règlement (chèque/espace)
4. Pour un chèque : saisir numéro de chèque, banque, date d'échéance
5. Le compte client est crédité du montant

### 5. Avoir / Retour marchandise (menu B → G)

1. Appuyer sur **B** puis **G** pour "Facture Avoir"
2. Sélectionner la facture d'origine
3. Saisir les articles retournés et quantités
4. Validation :
   - Le stock augmente
   - Le client est crédité
   - Un avoir est créé référencé à la facture d'origine

### 6. Édition d'un état de stock (menu C → A)

1. Appuyer sur **C** puis **A** pour "État du stock actuel"
2. Choisir la valorisation : prix de vente ou prix de revient
3. Choisir la sortie : **E** = écran, **I** = imprimante
4. L'état liste tous les articles avec quantités et valorisation

### 7. Relevé client (menu B → I)

1. Appuyer sur **B** puis **I** pour "Relevé Client"
2. Choisir **E** (écran) ou **I** (imprimante)
3. Le relevé affiche toutes les transactions du client :
   - Factures, avoirs, encaissements
   - Solde débiteur/créditeur

### 8. Chiffre d'affaires (menu J)

1. Appuyer sur **J** au menu principal
2. Choisir **E** (écran) ou **I** (imprimante)
3. Le CA est calculé à partir des factures enregistrées

### 9. Sauvegarde (menu D)

1. Appuyer sur **D** au menu principal
2. Insérer une disquette dans le lecteur A:
3. Confirmer par **O** — tous les fichiers sont copiés

### 10. Réindexation (menu F)

1. Appuyer sur **F** au menu principal
2. Tous les fichiers d'index (.IDX, .NTX) sont reconstruits
3. À faire régulièrement ou après une panne

---

## Structure des fichiers

| Répertoire | Contenu |
|------------|---------|
| `*.PRG` | Code source FoxPro |
| `*.CBL`, `*.WKS`, `*.SS` | Module COBOL (saisie numéros de série) |
| `*.DBF` | Bases de données |
| `*.IDX`, `*.NTX` | Fichiers d'index |
| `*.EXE` | Exécutables compilés (Clipper) |
| `*.BAT` | Scripts de compilation et déploiement |
| `*.TXT` | Exportations de données |
| `VENTES.TXT` | Historique des ventes (~3.5 Mo) |
| `FACTURES.TXT` | En-têtes de factures (~1.1 Mo) |
| `DETAILV.TXT` | Lignes de factures (~1.7 Mo) |
| `CLIENTS.TXT` | Fichier clients (~117 Ko) |

---

## Dépannage

### "Fichier non trouvé" / "Programme non trouvé"

Voir `ERROR.DOC` pour la liste des fichiers manquants. Solutions :

- Vérifier que `PROCS.PRG` est présent (procédures partagées)
- Lancer `ETLNTX` pour reconstruire les index
- Vérifier `D:\SCODA\FXPWORDS.FXD` (fichier de configuration)

### Les index sont corrompus

```
D:\SCODA> ETLNTX.EXE
```

### La sauvegarde ne fonctionne pas

Le menu D copie vers le lecteur A:. Modifier `AUTOR.PRG` ligne 183
pour changer le chemin de sauvegarde :
```
run backup *.* a:
```

### Le numéro de facture est incorrect

Le compteur est dans `FICHPFT.DBF`. Le modifier avec un éditeur DBF
ou via FoxPro :
```
USE FICHPFT
EDIT
```

---

## Compilation (pour les développeurs)

**FoxPro** :
```
FOXPCOMP AUTOR.PRG
```

**Clipper** :
```
CLIPPER AUTOR
PLINK86 FI AUTOR LIB \CLIPPER\CLIPPER,\CLIPPER\EXTEND
```

---

## Maintenance et migration

Voir les documents suivants dans le dépôt :

| Document | Description |
|----------|-------------|
| `SYSTEM_MAP.md` | Architecture, modules, dépendances, flux |
| `BUSINESS_RULES.md` | Règles métier complètes |
| `FILE_INVENTORY.md` | Inventaire de tous les fichiers |
| `MODERNIZATION_ROADMAP.md` | Plan de migration et modernisation |
| `COMPREHENSIVE_ANALYSIS.md` | Analyse complète du système |
