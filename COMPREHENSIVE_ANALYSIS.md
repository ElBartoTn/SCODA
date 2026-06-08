# COMPREHENSIVE ANALYSIS — SCODA Wholesale Grocery Distribution System

---

## 1. Executive Summary

**SCODA** (Société de Commerce de Gros) is a legacy business management system built in **FoxPro 2.x / FoxBase+** with some **Clipper Summer '87** and **Micro Focus COBOL** modules. The system was developed by **GUETTARI MOULDI** starting in 1987 and maintained through at least 2018. It serves Tunisian wholesale grocery distributors, managing the complete business cycle: purchasing from suppliers, inventory management, sales invoicing, delivery notes, credit notes, payment collection, client accounting, and tax reporting.

**Key findings:**
- **Technology**: Primarily FoxPro, NOT Micro Focus COBOL (the PS.CBL file is the only COBOL component and is minor)
- **Data**: 26 DBF database files, ~47 index files, 2,056 products, 451 clients
- **Source**: ~94 FoxPro program files, 4 COBOL files
- **Business scope**: End-to-end wholesale distribution management
- **Risk**: HIGH — obsolete technology, single point of failure, no documentation until now
- **Original author**: GUETTARI MOULDI (likely related to the user given the surname Guetari)

---

## 2. System Architecture Diagram

```
+============================================================================+
|                        STE SCODA SYSTEM ARCHITECTURE                       |
+============================================================================+

                          +-------------------+
                          |   AUTOR.PRG       |
                          |   (Main Menu)     |
                          | STE SCODA         |
                          +--------+----------+
                                   |
           +-----------------------+------------------------+
           |                       |                        |
   +-------v-------+       +-------v-------+        +------v--------+
   | STC01.PRG     |       | STC03.PRG     |        | STC02.PRG     |
   | Record Mgmt   |       | Transactions  |        | Reports       |
   +-------+-------+       +-------+-------+        +-------+-------+
           |                       |                        |
   +-------+-------+       +-------+-------+        +-------v-------+
   | Articles      |       | Bons d'Appro  |        | Stock Reports |
   | Clients       |       | Factures      |        | Client Reports|
   | Suppliers     |       | Avoirs        |        | Mvt Reports   |
   +---------------+       | Paiements     |        | TVA Reports   |
                           | BL            |        +---------------+
                           +-------+-------+
                                   |
                          +--------v--------+
                          |  PROCBL.PRG     |
                          |  (60 KB - Core) |
                          |  FINBL, CORBL,  |
                          |  MAJF, ENTETE,  |
                          |  DCDCL          |
                          +-----------------+

   +================+    +================+    +================+
   ||    FoxPro     ||    ||   Clipper     ||    ||    COBOL      ||
   ||  Runtime      ||    ||  Compiled     ||    ||  Module       ||
   ||  MFOXPLUS     ||    ||  A2003-A2018  ||    ||  PS.CBL       ||
   ||  .PRG/.FXP    ||    ||  .EXE files   ||    ||  Serial Entry ||
   +================+    +================+    +================+

   +================+    +================+    +================+
   ||  Data Layer   ||    ||  Index Layer  ||    ||  Export Layer  ||
   ||  26 DBF files ||    ||  ~47 .IDX/NTX ||    ||  TXT exports   ||
   ||  2.8M GLG     ||    ||  FoxPro+Clip  ||    ||  VENTES, FACT  ||
   +================+    +================+    +================+
```

---

## 3. Dependency Graph

```
                               AUTOR.PRG
                                  |
                    +-------------+--------------+
                    |                            |
              PROCS.PRG                      STC01-03
           (COLOR, MESSAGE,                    |
            IMPRESSION, CADRE,          +-------+--------+
            CENTRE, RDCDCLJ)            |       |        |
                    |                ARTICLES CLIENTS SUPPLIERS
                    |                   |       |        |
                    |              MSFART  MSFCLI   MSFFRN
                    |               .DBF    .DBF     .DBF
                    |
          +---------+---------+
          |         |         |
      PROCBL.PRG  PROCA.PRG PROCBLP.PRG
      (Invoices)  (Credits)  (Del Notes)
          |         |         |
          +----+----+         |
               |              |
         FFACT.DBF      FFACTP.DBF
         FMACT.DBF      FTRAVP.DBF
         FTRAV.DBF      FICHPFT.DBF
         FICHPFT.DBF
         DCDCL.DBF
               |
          +----+----+
          |         |
      MSFCLI.DBF  MSFART.DBF
      (balance)   (stock)
          |
      PAYEM.PRG ---> VERS.DBF
      AVOIR.PRG ---> FAVR.DBF
      AVANCE.PRG --> FAVANCE.DBF

      REPORTS:
      MSEDST.PRG --> MSFART.DBF (stock valuation)
      MSMVA.PRG  --> MSFMVT.DBF (movements by article)
      MSMVJ.PRG  --> MSFMVT.DBF (movements by period)
      CONRELE.PRG-> FFACT, FAVR, VERS, MSFCLI (client statement)
      GCEDF.PRG  --> FFACT, FMACT (invoice consultation)
      TOTVA.PRG  --> FFACT (turnover)

      EXTERNAL:
      GLG.DBF  --> External accounting system (general ledger)
      FSOS.DBF --> Company configuration (read by many modules)
```

---

## 4. Inventory Workflow

```
  SUPPLIER delivers goods
       |
       v
  +----------+     +-----------+
  | MSMVTS   |---->| MSFART    |
  | Purchase |     | QTESTK ↑  |
  | Order    |     | (stock)   |
  +----------+     +-----------+
       |
       v
  +----------+
  | MSFMVT   |
  | Stock Mvt|
  +----------+

  INTERNAL STOCK ADJUSTMENTS:
  +----------+     +-----------+
  | MSW.PRG  |---->| MSFART    |
  | Price    |     | PRVEN     |
  | Inquiry  |     | PRREV     |
  +----------+     +-----------+
```

---

## 5. Sales Workflow

```
  CLIENT places order
       |
       v
  +----------+     +-----------+     +-----------+
  | BONLI    |---->| MSFCLI    |---->| FFACT     |
  | Invoice  |     | CHAFEP ↑  |     | Invoice   |
  | Entry    |     | (balance) |     | Header    |
  +----------+     +-----------+     +-----+-----+
       |                                   |
       v                                   v
  +----------+                      +-----------+
  | FTRAV    |                      | FMACT     |
  | Work     |                      | Lines     |
  | Lines    |                      | (items)   |
  +----------+                      +-----+-----+
       |                                   |
       v                                   v
  +----------+                      +-----------+
  | PROCBL   |                      | MSFART    |
  | FINBL    |                      | QTESTK ↓  |
  | MAJF     |                      | (stock)   |
  +----------+                      +-----------+
       |
       v
  +----------+
  | FICHPFT  |
  | Counter  |
  | NFTPFT++ |
  +----------+

  ALTERNATIVE: DELIVERY NOTE (BL)
  BONLIP.PRG --> FFACTP.DBF --> Follows same pattern
  
  ALTERNATIVE: CASH SALE (client code 999999)
  BONLI.PRG with gcdcl=999999, manual name/address entry
```

---

## 6. Payment Workflow

```
  CLIENT pays invoice
       |
       v
  +----------+     +-----------+     +-----------+
  | PAYEM    |---->| VERS      |---->| FFACT     |
  | Payment  |     | Payment   |     | MTDPF ↑   |
  | Entry    |     | Record    |     | (paid amt)|
  +----------+     +-----------+     +-----------+
       |
       v
  +----------+
  | MSFCLI   |
  | PAYEP ↑  |
  | (paid)   |
  +----------+

  CLIENT advance payment
       |
       v
  +----------+     +-----------+
  | AVANCE   |---->| FAVANCE   |
  | Advance  |     | Advance   |
  | Entry    |     | Record    |
  +----------+     +-----------+
       |
       v  (applied during invoice)
  FFACT.MTAVC = advance amount
```

---

## 7. Accounting Workflow

```
  REVENUE:
  BONLI.PRG (Invoice)
       |
       v
  MSFCLI.CHAFEP ↑ (Debit client)
  MSFART.QTESTK ↓ (Decrease stock)
  FFACT (Invoice record with VAT breakdown)
       |
       v
  GLG.DBF (Export to general ledger - 28K records)

  RETURNS:
  AVOIR.PRG (Credit Note)
       |
       v
  MSFCLI.AVREP ↑ (Credit client)
  MSFART.QTESTK ↑ (Increase stock)
  FAVR (Credit note record)
  FFACT.MTAVR ↑ (Tracks credits against invoice)

  PAYMENTS:
  PAYEM.PRG
       |
       v
  MSFCLI.PAYEP ↑ (Credit payment)
  VERS (Payment record)
  FFACT.MTDPF ↑ (Paid amount on invoice)

  BALANCE:
  Client due = CHAFEP - AVREP - PAYEP
  If positive: client owes money
  If zero/negative: client in credit

  TAX:
  VAT tracked by rate bracket in FFACT:
    MTF17 (17%), MTF29 (29%), MTF06 (7%), MTF00 (0%), MTF10 (13%)
    Plus AUGTVA (25% VAT surcharge)
    Plus FRTIMBRE (Stamp duty)
    DECLARE flag (0=undeclared, 1=declared)
```

---

## 8. Reporting Workflow

```
  USER selects report from STC02.PRG menu
       |
       v
  Chooses output mode:
  +----------+     +----------+
  | Screen   |     | Printer  |
  | (E)      |     | (I)      |
  +----------+     +----------+
       |                |
       v                v
  Display on        LPT1 or LPT2
  screen            (local/network)

  AVAILABLE REPORTS:
  +--------------------+-------------------+------------------------+
  | Report             | Program           | Data Source            |
  +--------------------+-------------------+------------------------+
  | Stock Valuation    | MSEDST.PRG        | MSFART (PRVEN/PRREV)  |
  | Stock Alert        | MSEDSTM.PRG       | MSFART (QTESTK<MIN)   |
  | Mvts by Article    | MSMVA.PRG         | MSFMVT                 |
  | Mvts by Period     | MSMVJ.PRG         | MSFMVT                 |
  | Client List        | MSEDCL.PRG        | MSFCLI                 |
  | Supplier List      | MSEDFN.PRG        | MSFFRN                 |
  | Daily Mvts         | MSCON1.PRG        | MSFMVT                 |
  | Invoice Consult    | GCEDF/GCCONF      | FFACT + FMACT          |
  | Turnover (CA)      | TOTVA/MSCHIFA     | FFACT                  |
  | TVA Cumulative     | EDTOTVA.PRG       | FFACT                  |
  | Unpaid Invoices    | CTFIMP/CONFIMP    | FFACT + MSFCLI         |
  | Client Statement   | CONRELE/RELEVE    | FFACT + FAVR + VERS    |
  | Client Balance     | EDBLCL.PRG        | MSFCLI                 |
  | Purchase Orders    | GCEDBA.PRG        | MSFMVT                 |
  +--------------------+-------------------+------------------------+
```

---

## 9. Printer Workflow

```
  PROCS.PRG / IMPRESSION()
       |
       v
  +-----------+     +-----------+
  | pathi =   |     | pathi =   |
  | "LPT1"    |     | "LPT2"    |
  | (Local)   |     | (Server)  |
  +-----+-----+     +-----+-----+
        |                 |
        v                 v
  SET DEVICE TO     Message:
  PRINT             "Impression
        |           sur le SERVEUR"
        v                 |
  @ PROW(),...  (if LPT2: printer disconnected)
        |
        v
  Reports use @ SAY to format
  - Invoice printing: ENTETE in PROCBL
  - Report headers: CENTRE in PROCS
  - Numbers-to-words: DCDCL in PROCS
```

---

## 10. Data Storage Analysis

### 10.1 Current Data Size

| Category | Size | Description |
|----------|------|-------------|
| DBF files | ~3.5 MB | All 26 database files |
| MSFART.DBF | 262 KB | 2,056 product records |
| MSFCLI.DBF | 117 KB | 451 client records |
| GLG.DBF | 2.85 MB | 28,538 general ledger records |
| Index files | ~200 KB | All .IDX and .NTX files |
| TXT exports | ~7.5 MB | VENTES, FACTURES, DETAILV, CLIENTS |
| **Total active data** | **~12 MB** | |

### 10.2 Storage Format

- **DBF**: dBase III/FoxBASE+ format (version 0x03), no memo fields
- **IDX**: FoxPro single-tag index files
- **NTX**: Clipper index files (compiled versions)
- **TXT**: Fixed-width text exports (not CSV)
- **COBOL**: Indexed file (unknown format, likely relative/organization indexed)

### 10.3 Critical Observations

1. **Invoice/transaction tables are empty** in current DBF files (FFACT, FMACT, FAVR, VERS show 0 records)
2. **Data exists in TXT exports**: VENTES.TXT (3.5 MB), FACTURES.TXT (1.1 MB), DETAILV.TXT (1.7 MB)
3. **GLG.DBF is populated**: 28,538 records of general ledger data up to 2003
4. **This suggests**: Data was purged from operational tables periodically, with TXT exports as archive copies. GLG was maintained separately for accounting.

---

## 11. Recommended Preservation Strategy

### Immediate (Do Today)
1. **Full file backup**: Copy all files to external storage + cloud
2. **Run ETLNTX.EXE**: Rebuild all index files from source data
3. **Test system startup**: Verify AUTOR.PRG loads correctly
4. **Document environment**: Save exact OS, FoxPro version, hardware specs

### Short-term (1-2 Weeks)
1. **Data extraction**: Convert all DBF to CSV/SQL using FoxPro COPY TO commands
2. **TXT parsing**: Document exact fixed-width formats of VENTES.TXT, FACTURES.TXT, DETAILV.TXT
3. **GLG export**: Preserve GLG.DBF in SQL format for accounting continuity
4. **Code version control**: Initialize Git repository with all source files
5. **User interviews**: Record workflows from current operators

### Long-term (1-3 Months)
1. **Parallel system**: Begin API development with PostgreSQL backend
2. **Module replacement**: Replace modules in priority order (Invoicing → Payments → Stock)
3. **Validation**: Ensure new system produces identical outputs for same inputs
4. **Gradual cutover**: Keep FoxPro running as reference until new system is validated

---

## 12. Recommended Cloud Migration Strategy

### Phase 1: Lift and Shift (Month 1-2)
- Run FoxPro in a Docker container with DOSBox
- Make data files accessible via network share
- Result: System works in cloud but still requires FoxPro runtime

### Phase 2: Database Separation (Month 2-4)
- Migrate DBF files to PostgreSQL running in cloud
- Create real-time sync between FoxPro (old) and PostgreSQL (new)
- FoxPro writes to both DBF and API simultaneously
- Result: Data is in modern database, application still FoxPro

### Phase 3: Application Replacement (Month 4-8)
- Build web application module by module
- Replace FoxPro screens with React/PWA interfaces
- Result: Full cloud-native application

### Phase 4: Decommission (Month 9)
- Verify data integrity between old and new
- Archive FoxPro system as read-only
- Cut over completely to cloud application

### Target Cloud Architecture

```
+----------------------------------------------------+
|                   CLOUD PLATFORM                    |
|              (AWS / GCP / Azure)                    |
+----------------------------------------------------+
|                                                      |
|  +-----------+    +-----------+    +--------------+  |
|  | React PWA |<-->| FastAPI   |<-->| PostgreSQL   |  |
|  | Frontend  |    | Backend   |    | Database     |  |
|  +-----------+    +-----------+    +--------------+  |
|                          |                            |
|                   +------v------+                    |
|                   | Redis Cache |                    |
|                   +------+------+                    |
|                          |                            |
|                   +------v------+                    |
|                   | PDF Reports |                    |
|                   +------+------+                    |
|                          |                            |
|                   +------v------+                    |
|                   | Docker      |                    |
|                   | + DOSBox    |                    |
|                   | (Legacy)    |                    |
|                   +-------------+                    |
+----------------------------------------------------+
```

---

## 13. Knowledge Gaps and Unknowns

| # | Gap | Impact | Resolution |
|---|-----|--------|------------|
| 1 | **Who currently operates the system?** | HIGH | Interview users |
| 2 | **Daily transaction volume?** | MEDIUM | Check VENTES.TXT date range |
| 3 | **How is year-end handled?** | HIGH | Search for period close routines |
| 4 | **Multi-user file locking?** | MEDIUM | Check if FLOCK/RLOCK used in code |
| 5 | **CMR module (MENU1) usage?** | LOW | Ask if habib2-41 programs exist |
| 6 | **BQFICH.PRG banking module?** | LOW | Read and document |
| 7 | **PROG.LZH / SCODA.ARC contents?** | LOW | Extract and catalog |
| 8 | **PS COBOL module usage?** | LOW | Determine if serial number tracking is used |
| 9 | **Invoice data location?** | HIGH | Determine why FFACT is empty but TXT exports exist |
| 10 | **Backup frequency?** | MEDIUM | Verify current backup practices |

---

## 14. Documentation Files Generated

The following documentation files have been created in the repository:

| File | Description |
|------|-------------|
| `SYSTEM_MAP.md` | Complete system architecture, module hierarchy, call graph, dependencies, data flow |
| `BUSINESS_RULES.md` | 100+ extracted business rules covering customers, suppliers, inventory, sales, payments, accounting, tax, reporting |
| `FILE_INVENTORY.md` | Complete file-by-file inventory with classification, relevance, dependencies for all ~635 files |
| `MODERNIZATION_ROADMAP.md` | Risk assessment, migration strategy, 5-phase plan, quick wins, preservation strategy, knowledge gaps |
| `COMPREHENSIVE_ANALYSIS.md` | This document — executive summary, all diagrams, workflows, recommendations |

---

## 15. Final Notes

1. **This is not a COBOL system** — It is FoxPro with a minor COBOL add-on. The user's framing as "Micro Focus COBOL" was incorrect but the analysis methodology still applied.

2. **The author is likely a family member** — GUETTARI MOULDI shares the surname with the user (Zied Guetari), suggesting this is either a family business or inherited responsibility.

3. **The system contains significant business value** — 28 years of code, 451 client relationships, 2,056 products, and business rules that represent decades of domain knowledge.

4. **Preservation first, modernization second** — The most important immediate action is to secure the data and document current operations before attempting any migration.

5. **The architecture is surprisingly modular** — Despite being a FoxPro application, the menu-driven design, procedure file separation, and consistent data access patterns make it relatively well-structured for a legacy system.

6. **Quickest path to modernization**: Extract data → Document rules → Build API → Build frontend → Validate → Decommission. Estimated timeline: 8-12 months for full migration.
