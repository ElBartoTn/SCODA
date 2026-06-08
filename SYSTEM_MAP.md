# SYSTEM MAP — SCODA Wholesale Grocery Distribution System

## 1. System Identity

| Attribute | Value |
|-----------|-------|
| **System Name** | STE SCODA — GESTION COMMERCIALE / GESTION DU STOCK |
| **Legal Name** | SCODA SARL — SOCIETE DE COMMERCE DE GROS |
| **Other Branding** | S.T.P.C.M. (Sfax), CBS s.a.r.l - Confection Bonneterie Sport |
| **Author** | GUETTARI MOULDI |
| **Technology** | FoxPro 2.x / FoxBase+, Clipper Summer '87, Micro Focus COBOL |
| **Earliest Code Date** | 1987-05-13 (DCDCL.DBF) |
| **Latest Code Date** | 2018 (STC03.PRG references "2018" in title) |
| **Location** | Tunisia (Route du Kef KM5, Rue 4267 No 25, Tunis) |
| **Contact** | Tel: 610.054, Fax: 610.686 |
| **MF (Matricule Fiscal)** | 046790/Q |
| **Runtime** | Computer Logic serti (TM) V1.2000 — Tel: 845.249 - 781.300 |

---

## 2. Deployment Architecture

```
                    +-----------------------+
                    |   MS-DOS / Windows    |
                    |   Command Line        |
                    +-----------+-----------+
                                |
                    +-----------v-----------+
                    |    FOXPRO Runtime     |
                    |   MFOXPLUS.EXE        |
                    |   FOXPCOMP.EXE        |
                    +-----------+-----------+
                                |
            +-------------------+-------------------+
            |                                       |
    +-------v--------+                     +--------v--------+
    | AUTOR.PRG      |                     | MENU1.PRG       |
    | (Main Menu)    |                     | (CMR Module)    |
    | STE SCODA      |                     | C.M.R.          |
    +-------+--------+                     +--------+--------+
            |                                       |
    +-------+--------+                     +--------v--------+
    | MENUSTC.PRG    |                     | GESCOM.PJX      |
    | S.T.P.C.M.     |                     | (FoxPro Project)|
    +-------+--------+                     +-----------------+
            |
    +-------+--------+
    | STOCK.PRG      |
    | CBS s.a.r.l    |
    +----------------+
```

---

## 3. Call Hierarchy

### 3.1 Main Menu (AUTOR.PRG → STE SCODA)

```
AUTOR.PRG 
  |
  +--[A]--> STC01.PRG (Tenue/Mise à Jour — Record Management)
  |            |
  |            +--[A]--> MSCRAS.PRG  — Article creation
  |            +--[B]--> MSSUAS.PRG  — Article deletion
  |            +--[C]--> MSCOAS.PRG  — Article consultation
  |            +--[D]--> MSCRCL.PRG  — Client creation
  |            +--[E]--> MSSUCL.PRG  — Client deletion
  |            +--[F]--> MSCOCL.PRG  — Client consultation
  |            +--[G]--> MSCRFR.PRG  — Supplier creation
  |            +--[H]--> MSMOFR.PRG  — Supplier modification
  |            +--[I]--> MSSUFR.PRG  — Supplier deletion
  |            +--[J]--> MSCOFR.PRG  — Supplier consultation
  |            +--[L]--> MSCOAT.PRG  — Article total consultation
  |
  +--[B]--> STC03.PRG (Mouvements — Transaction Processing)
  |            |
  |            +--[A]--> MSMVTS.PRG  — Purchase order entry (Bons d'Appro)
  |            +--[B]--> MSMVTM.PRG  — Order modification
  |            +--[C]--> MSMVTC.PRG  — Order consultation
  |            +--[D]--> BONLI.PRG   — Sales/invoice entry (calls PROCBL.PRG)
  |            |              |
  |            |              +-- PROCS.PRG (shared procedures)
  |            |              +-- PROCBL.PRG (FINBL, CORBL, MAJF, ENTETE, DCDCL)
  |            |              Uses: FFACT.DBF, MSFCLI.DBF, MSFART.DBF, FMACT.DBF, FTRAV.DBF, FICHPFT.DBF, DCDCL.DBF
  |            |
  |            +--[E]--> REEDFJ.PRG — Invoice printing
  |            +--[F]--> PAYEM.PRG  — Payment entry
  |            |            Uses: VERS.DBF, FFACT.DBF, MSFCLI.DBF
  |            +--[G]--> AVOIR.PRG  — Credit note entry (calls PROCA.PRG)
  |            |            Uses: FAVR.DBF, FFACT.DBF, MSFCLI.DBF, MSFART.DBF
  |            +--[H]--> EDIFIMP.PRG — Unpaid invoices report
  |            +--[I]--> CONRELE.PRG / RELEVE.PRG — Client statement
  |            +--[J]--> EDBLCL.PRG  — Client balance
  |            +--[K]--> CTFIMP.PRG / CONFIMP.PRG — Unpaid consultation
  |            +--[L]--> REEDAV.PRG  — Credit note reprint
  |            +--[M]--> EDMVTT.PRG / MSMVTT.PRG — Order totals by supplier
  |            +--[N]--> REEDF.PRG   — Invoice reprint
  |            +--[O]--> AVANCE.PRG  — Client advance payments
  |            +--[P]--> STC04.PRG   — Delivery notes (Bons de Livraison)
  |            |            |
  |            |            +--[A]--> BONLIP.PRG (BL entry, calls PROCBLP.PRG)
  |            |            +--[B]--> MSCHIFAP.PRG / TOTVAP.PRG (BL turnover)
  |            |            +--[C]--> CONRELEG.PRG (BL client statements)
  |            |            +--[D]--> REEDBL.PRG (BL reprint)
  |            +--[T]--> MODFACT.PRG — Invoice modification
  |
  +--[C]--> STC02.PRG (Consultations & Editions — Reports)
  |            |
  |            +--[A]--> MSEDST.PRG   — Stock valuation report
  |            +--[B]--> MSEDSTM.PRG  — Minimum stock alert
  |            +--[C]--> MSMVA.PRG    — Movements by article
  |            +--[D]--> MSMVJ.PRG    — Movements by date period
  |            +--[E]--> MSEDCL.PRG   — Client file list
  |            +--[F]--> MSEDFN.PRG   — Supplier file list
  |            +--[G]--> MSCON1.PRG   — Daily movements
  |            +--[H]--> MSCON3.PRG   — Movements by article
  |            +--[I]--> GCEDF.PRG / GCCONF.PRG — Invoice consultation
  |            +--[J]--> HELP2.PRG    — Help
  |            +--[K]--> GCEDBA.PRG   — Purchase order status
  |
  +--[D]--> BACKUP (run BACKUP.EXE or COPY *.DBF A:)
  +--[F]--> ETLNTX.PRG — File reindexing
  +--[G]--> FICHIER.PRG — File reconstruction
  +--[I]--> MSW.PRG — Price inquiry (Demande de prix)
  +--[J]--> TOTVA.PRG / MSCHIFA.PRG — Turnover (CA) report
```

### 3.2 Secondary Menu (MENU1.PRG → C.M.R.)

```
MENU1.PRG (C.M.R. — Commission, Marketing, Relations)
  |
  +--[A]--> habib2 (CONST) — Consultation MAJ
  +--[B]--> habib31 (REPFOU) — Supplier report MAJ
  +--[C]--> CONSULTP — Periodic consultation
  +--[D]--> consultd — By-file consultation
  +--[E]--> habib41 — Offer per client supplier
  +--[F]--> habib4 — Offer CMR client
  +--[G]--> (CONOFF) — Periodic consultation offer
  +--[H]--> (CONOFFDO) — By-file consultation offer
  +--[I]--> GESCOM — Client order entry
  +--[J]--> majcom — Order MAJ
  +--[K]--> conscom — Order consultation
  +--[L]--> FACTURATION — Invoicing
  +--[M]--> Commission payment
  +--[N]--> Invoice payment
  +--[O]--> Statistics
  +--[P]--> Validations
       +--[1]--> valcon — Validate consultation
       +--[2]--> valof — Validate offer
       +--[3]--> valcom — Validate order
```

### 3.3 Clipper-compiled Standalone EXEs (A2xxx Series)

```
A2003.EXE through A2018.EXE
  These are copies of AUTOR.PRG compiled as standalone EXEs via Clipper.
  Each has the same menu structure as AUTOR.PRG.
  Likely assigned to different users or departments.
```

---

## 4. Data Flow Diagram

```
  SUPPLIER                CLIENT
     |                      |
     v                      v
+-----------+         +-----------+
| MSMVTS    |         | BONLI     |
| (Purchase |         | (Sales/   |
|  Orders)  |         | Invoices) |
+-----+-----+         +-----+-----+
      |                     |
      v                     v
+-----------+         +-----------+
| MSFART    |<------->| FMACT     |
| (Articles |         | (Mvt/Line)|
|  Stock)   |         +--------+--+
+-----------+                  |
      ^                        v
      |                  +-----------+
      |                  | FFACT     |
      |                  | (Invoices)|
      |                  +-----+-----+
      |                        |
      |  +------------+        |
      |  | PAYEM      |<-------+
      |  | (Payments) |
      |  +-----+------+
      |        |
      |        v
      |  +------------+
      |  | VERS       |
      |  | (Payments) |
      |  +-----+------+
      |
      |  +------------+
      |  | AVOIR      |<--- Returns/Credit Notes
      |  +-----+------+
      |        |
      |        v
      |  +------------+
      |  | FAVR       |
      |  | (Avoirs)   |
      |  +------------+
      |
      v
+-----------+         +-----------+
| MSFMVT    |<------->| REPORTS   |
| (Stock    |         | (MSEDST,  |
|  Mvts)    |         | MSMVA,    |
+-----------+         | MSMVJ)    |
                      +-----------+
```

---

## 5. File Dependency Matrix

| Module | Reads | Writes | Calls |
|--------|-------|--------|-------|
| AUTOR.PRG | — | — | STC01, STC02, STC03, ETLNTX, FICHIER, MSW, MSCHIFA, TOTVA, PROCS |
| BONLI.PRG | FFACT, MSFCLI, MSFART, FMACT, FTRAV, FICHPFT, DCDCL | FFACT, FMACT, MSFART, FICHPFT, FTRAV | PROCBL, PROCS |
| PAYEM.PRG | FFACT, MSFCLI, VERS | FFACT, MSFCLI, VERS | PROCS |
| AVOIR.PRG | FAVR, FFACT, MSFCLI, MSFART | FAVR, FFACT, MSFART | PROCA, PROCS |
| MSEDST.PRG | MSFART | — | PROCS |
| MSEDSTM.PRG | MSFART | — | PROCS |
| MSMVA.PRG | MSFMVT | — | PROCS |
| MSMVJ.PRG | MSFMVT | — | PROCS |
| MSCRAS.PRG | MSFART | MSFART | — |
| MSSUAS.PRG | MSFART | MSFART | — |
| MSCOAS.PRG | MSFART | — | — |
| MSCRCL.PRG | MSFCLI | MSFCLI | — |
| MSSUCL.PRG | MSFCLI | MSFCLI | — |
| MSCOCL.PRG | MSFCLI | — | — |
| MSCRFR.PRG | MSFFRN | MSFFRN | — |
| MSMOFR.PRG | MSFFRN | MSFFRN | — |
| MSSUFR.PRG | MSFFRN | MSFFRN | — |
| MSCOFR.PRG | MSFFRN | — | — |
| MSMVTS.PRG | MSFART, MSFMVT | MSFMVT | — |
| ETLNTX.PRG | ALL .DBF | ALL .IDX/.NTX | — |

---

## 6. Sequence Number Flow (FICHPFT.DBF)

```
FICHPFT.DBF (single record, auto-increment counters)
  |
  +-- NBCPFT  → Purchase order numbers
  +-- NBLPFT  → Delivery note numbers (BL)
  +-- NFTPFT  → Invoice numbers (Factures)
  +-- ANNPFT  → Year suffix (appended to invoice numbers)
  +-- NBAPFT  → Purchase order (Appro.) numbers
  +-- NBLPFTP → Delivery note alternate counter
  +-- ANNPFTP → Year suffix alternate
```

Invoice number format: `STR(NBLPFT,6) + SUBSTR(ANNPFT,1,3)`
Example: `"000001201"` = Invoice #1, year 2020 (suffix "201")

---

## 7. Company Configuration (FSOS.DBF)

```
FSOS.DBF (single record)
  +-- NOMSOS  : SCODA SARL
  +-- RAISOS  : SOCIETE DE COMMERCE DE GROS
  +-- RCOSOS  : (Registre de Commerce)
  +-- MFISOS  : 046790/Q (Matricule Fiscal)
  +-- ADRSOS  : Route du Kef KM5-Rue 4267 No 25
  +-- TELSOS  : 610.054
  +-- GERSOS  : (Manager name)
  +-- TV1SOS  : TVA rate 1 (e.g., 17.00)
  +-- TV2SOS  : TVA rate 2 (e.g., 29.00)
  +-- TV3SOS  : TVA rate 3 (e.g., 7.00)
```

---

## 8. Accounting Module Structure (A2xxx Series)

Files A2003.PRG through A2018.PRG are all copies of AUTOR.PRG compiled as standalone Clipper EXEs. They represent individual compiled workstations or deployments. The EXE files include:

| File | Type | Notes |
|------|------|-------|
| A2003.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2004.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2005.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2006.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2007.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2008.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2009.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2010.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2011.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2012.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2013.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2017.EXE | Clipper EXE | Copy of AUTOR compiled |
| A2018.EXE | Clipper EXE | Copy of AUTOR compiled |

---

## 9. Print Architecture

```
Printer paths (from PROCS.PRG):
  +-- pathi = "LPT1" → Local printer (SET DEVICE TO PRINT)
  +-- pathi = "LPT2" → Network/server printer

Print modes:
  +-- Screen (E) → Display to screen
  +-- Printer (I) → Send to printer
```

---

## 10. COBOL Module

```
PS.CBL (COBOL - Serial Number Entry)
  +-- COPY "PS.wks" → WORKING-STORAGE: NUM-SER, ORD-SER, LIG-SER, DET-SER (8 columns)
  +-- COPY "PS.ss"  → SCREEN SECTION: 14-row × 8-column grid
  +-- DISPLAY G-PS → Shows serial number entry screen
  +-- ACCEPT G-PS  → Captures serial number input
  This is a standalone data entry screen for serial/lot number tracking,
  likely for inventory items requiring serial number traceability.

  Indices used: AKBJBDEG (could be an indexed file for serial numbers)
```

---

## 11. External Dependencies

| Dependency | Type | Purpose |
|------------|------|---------|
| MFOXPLUS.EXE | FoxPro Runtime | Runs .PRG and .FXP programs |
| FOXPCOMP.EXE | FoxPro Compiler | Compiles .PRG → .FXP |
| FOXBIND.EXE | FoxPro Binder | Binds procedures into .PRG |
| CLIPPER.EXE | Clipper Summer '87 | Compiles .PRG → .OBJ |
| PLINK86.EXE | Linker | Links .OBJ → .EXE (overlay linker) |
| EXTEND.LIB | Clipper Library | Extended library support |
| CLIPPER.LIB | Clipper Library | Core Clipper library |
| OVERLAY.LIB | Runtime | FoxPro overlay file |
| MFOXPLUS.OVL | Overlay | FoxPro overlay file |
| DBU.HLP | FoxPro Utility | Database utility help file |
| FOXDOC.EXE | Documentation | FoxPro documentation generator |
| FOXCODE.COM | Code Generator | FoxPro code generation |
| FOXGEN.COM | Generator | FoxPro application generator |
