# MODERNIZATION ROADMAP — SCODA Wholesale Grocery Distribution System

---

## 1. Executive Summary

The SCODA system is a mission-critical legacy application built in FoxPro 2.x (circa 1987-2018) for Tunisian wholesale grocery distribution. It manages the complete business cycle: purchasing, inventory, sales invoicing, delivery notes, credit notes, payments, client statements, and tax reporting.

**Current State**: The system is fully functional but runs only on MS-DOS / legacy Windows. It depends on FoxPro runtime (MFOXPLUS.EXE) and/or Clipper-compiled EXEs. It has ~2,056 products, 451 clients, 3 suppliers, and an unknown number of historical transactions.

**Risk Level**: HIGH — The system contains irreplaceable business logic, no known documentation exists, and the original author (GUETTARI MOULDI) is unavailable.

---

## 2. Risk Assessment

| Risk | Level | Explanation |
|------|-------|-------------|
| **Technology Obsolescence** | 🔴 CRITICAL | FoxPro is discontinued; MS-DOS no longer supported |
| **Single Point of Failure** | 🔴 CRITICAL | FICHPFT.DBF counter file can corrupt and halt numbering |
| **Data Integrity** | 🟠 HIGH | No transactional rollback; multi-file updates can get out of sync |
| **Security** | 🟠 HIGH | No user authentication, encryption, or audit trail |
| **Knowledge Loss** | 🔴 CRITICAL | Only source code remains; author unavailable |
| **Hardware Dependency** | 🟠 HIGH | Requires legacy hardware or DOS emulation |
| **Business Continuity** | 🔴 CRITICAL | If system fails, all operations stop |

---

## 3. Component Risk Analysis

### 3.1 Highest-Risk Components

| Component | Risk | Reason |
|-----------|------|--------|
| **FICHPFT.DBF** | 🔴 CRITICAL | Single record controls all document numbering; corruption = no new documents |
| **PROCBL.PRG** (60 KB) | 🔴 CRITICAL | Largest, most complex module; core invoice logic; multi-file updates |
| **BONLI.PRG** (21 KB) | 🔴 CRITICAL | Main revenue-generating transaction; stock + accounting impact |
| **MODFACT.PRG** (30 KB) | 🔴 CRITICAL | Invoice modification; stock reversal/re-application complex |
| **GLG.DBF** (2.85 MB) | 🟠 HIGH | 28,538 records; possible data loss if format not preserved |
| **MSFART.DBF** (262 KB) | 🔴 CRITICAL | 2,056 product records; core inventory |
| **MSFCLI.DBF** (117 KB) | 🔴 CRITICAL | 451 client records with balances |
| **All .IDX/.NTX files** | 🟠 HIGH | Index corruption requires ETLNTX reindex |
| **MFOXPLUS.OVL** | 🔴 CRITICAL | Required for FoxPro runtime; no replacement available |

### 3.2 Most Critical Business Logic

| Logic | Location | Why Critical |
|-------|----------|-------------|
| Invoice posting (stock decrease + balance update) | PROCBL.PRG / MAJF | Revenue + inventory integrity |
| Credit note reversal (stock increase + balance reversal) | PROCA.PRG / MAJFA | Returns processing |
| Payment application (balance reduction) | PAYEM.PRG | AR management |
| Sequence number generation | FICHPFT.DBF | Document numbering |
| Client balance calculation | MSFCLI.DBF | CHAFEP - AVREP - PAYEP |
| VAT calculation by rate bracket | PROCBL.PRG | Tax compliance |
| Number-to-words conversion | PROCS.PRG / RDCDCLJ | Check/ invoice printing (legal requirement in Tunisia) |

---

## 4. Quick Modernization Wins

| # | Task | Effort | Impact | Approach |
|---|------|--------|--------|----------|
| 1 | **Backup all DBF files** | Low | 🔴 Critical | Copy all DBF, IDX, NTX files to safe storage |
| 2 | **Export all data to CSV** | Low | 🔴 Critical | Use FoxPro COPY TO DELIMITED to create portable data |
| 3 | **Document current data** | Low | 🟠 High | Print all reports as PDFs for reference |
| 4 | **Extract GLG data** | Low | 🟠 High | Export GLG.DBF to accounting system format |
| 5 | **Create FSOS documentation** | Low | 🟠 Important | Document company configuration values |
| 6 | **Migrate DCDCL.DBF** | Low | 🟠 Important | Convert number-to-words table to modern format |
| 7 | **Extract VENTES.TXT data** | Low | 🟠 Important | 3.5 MB of sales history — currently in fixed-width text |
| 8 | **Run ETLNTX to verify indices** | Low | 🟠 High | Validate all index files are intact |

---

## 5. Recommended Migration Strategy

### Phase 1: Preservation (1-2 weeks)
**Goal**: Stop the bleeding, secure all data

1. **Full system backup** — Copy entire D:\SCODA directory to multiple locations
2. **Data export** — Extract all DBF tables to CSV/SQL using FoxPro COPY TO commands
3. **Documentation capture** — Print screen shots of all menus, reports, configurations
4. **GLG extraction** — Export general ledger data for accounting continuity
5. **Environmental documentation** — Document the exact setup required to run the system

### Phase 2: Analysis (2-4 weeks)
**Goal**: Deep understanding before migration

1. **Complete business rules validation** — Verify all rules extracted in BUSINESS_RULES.md
2. **User interviews** — Interview current operators about workflows, pain points, hidden features
3. **Transaction volume analysis** — Determine daily/monthly transaction counts
4. **Report inventory** — Catalog every report with sample outputs
5. **Data quality audit** — Check for orphaned records, inconsistent data

### Phase 3: Parallel System (2-3 months)
**Goal**: Run legacy and modern system side by side

**Recommended approach**: Wrap FoxPro with a web API rather than rewriting from scratch.

1. **Database migration** — Migrate from DBF to PostgreSQL or MySQL:
   - Convert schema faithfully (same field names, types)
   - Create matching indexes
   - Import all data

2. **API layer** — Build a REST API using Python/Flask or Node.js that:
   - Reads/writes the new database
   - Implements all business rules (stock updates, balance calculations, VAT)
   - Exposes endpoints for all transactions

3. **Screen scraper bridge** — Create a FoxPro-to-API bridge:
   - FoxPro continues to run for data entry
   - API captures transactions in real-time (or daily batch)
   - New system starts accumulating its own transaction history

### Phase 4: Modern Front-end (3-6 months)
**Goal**: Replace FoxPro screens with web UI

1. **Build web application** — React/Vue.js frontend that:
   - Replicates exact FoxPro workflows
   - Supports French/Arabic bilingual interface
   - Works on modern browsers (mobile-friendly for delivery drivers)
   - Adds modern features (search, autocomplete, reporting)

2. **Replace modules in priority order**:
   - Phase 4A: BONLI.PRG (sales invoicing — revenue-critical)
   - Phase 4B: PAYEM.PRG (payment collection — cash flow)
   - Phase 4C: MSMVTS.PRG (purchasing — supply chain)
   - Phase 4D: AVOIR.PRG (returns — customer service)
   - Phase 4E: Reports and consultations
   - Phase 4F: Article/client/supplier management

3. **Add modern features**:
   - User authentication and roles
   - Audit trail (who did what, when)
   - Real-time stock visibility
   - Dashboard with KPIs
   - Integration with Tunisian tax authority (e-invoicing)

### Phase 5: Decommission Legacy (after 6-month parallel run)
**Goal**: Shut down FoxPro once new system is validated

1. **Data reconciliation** — Verify balance matches between old and new
2. **User training** — Ensure all operators comfortable with new system
3. **Legacy freeze** — Make FoxPro read-only
4. **Historical data archive** — Store original DBF files as reference
5. **Decommission** — Remove FoxPro from production

---

## 6. Migration Sequence (Detailed)

```
Phase 1: PRESERVATION
  Week 1-2: Backup, Export, Document
  +----------------------------------------+
  | BACKUP ALL FILES → Archive DBF + PRG   |
  | EXPORT DBF TO CSV → Preserve structure |
  | DOCUMENT FSOS → Company configuration  |
  | RUN ETLNTX → Validate indices          |
  +----------------------------------------+

Phase 2: ANALYSIS
  Week 3-6: Understand, Validate
  +----------------------------------------+
  | INTERVIEW USERS → Document workflows   |
  | AUDIT DATA QUALITY → Clean if needed   |
  | MAP ALL REPORTS → Create sample set    |
  | VALIDATE BUSINESS RULES → Confirm      |
  +----------------------------------------+

Phase 3: PARALLEL SYSTEM
  Month 2-4: API + Database
  +----------------------------------------+
  | MIGRATE DBF → PostgreSQL               |
  | BUILD REST API → All business rules    |
  | BRIDGE → FoxPro + API data sync        |
  | VALIDATE → Same output as legacy       |
  +----------------------------------------+

Phase 4: MODERN FRONTEND
  Month 3-8: Web UI
  +----------------------------------------+
  | BUILD INVOICING → BONLI replacement    |
  | BUILD PAYMENTS → PAYEM replacement     |
  | BUILD PURCHASING → MSMVTS replacement  |
  | BUILD RETURNS → AVOIR replacement      |
  | BUILD REPORTS → Dashboard + analytics  |
  +----------------------------------------+

Phase 5: DECOMMISSION
  Month 8-9: Cutover
  +----------------------------------------+
  | RECONCILE DATA → Old vs New            |
  | TRAIN USERS → Final handholding        |
  | FREEZE LEGACY → Read-only              |
  | ARCHIVE → Preserve for reference       |
  +----------------------------------------+
```

---

## 7. Technology Recommendations

| Layer | Recommended | Rationale |
|-------|-------------|-----------|
| **Database** | PostgreSQL | Best DBF compatibility, good JSON support, Tunisian encoding support |
| **Backend API** | Python (FastAPI) | Excellent for legacy migration, strong data validation |
| **Frontend** | React + TypeScript | Widely available developers, component libraries |
| **Containerization** | Docker | Consistent environment, easy deployment |
| **Hosting** | On-premise → Cloud (AWS/GCP) | Start local, migrate to cloud |
| **Mobile** | Progressive Web App | No app store deployment needed for delivery drivers |

---

## 8. Data Conversion Map (DBF → SQL)

| DBF Table | SQL Table | Rows | Criticality | Notes |
|-----------|-----------|------|-------------|-------|
| MSFART | articles | 2,056 | 🔴 Critical | Main product catalog |
| MSFCLI | clients | 451 | 🔴 Critical | Customer master with balances |
| MSFFRN | suppliers | 3 | 🟠 Important | Supplier master |
| FFACT | invoices | 0* | 🔴 Critical | Invoice headers (data in TXT exports) |
| FMACT | invoice_lines | 0* | 🔴 Critical | Invoice line items |
| FAVR | credit_notes | 0* | 🟠 Important | Credit note records |
| FAVANCE | advances | 0* | 🟠 Important | Client prepayments |
| VERS | payments | 0* | 🟠 Important | Payment records |
| MSFMVT | stock_movements | 0* | 🟠 Important | Stock transaction log |
| FICHPFT | counters | 1 | 🔴 Critical | Auto-number sequence |
| FSOS | company_config | 1 | 🟠 Important | Company information |
| DCDCL | number_words | 102 | 🔵 Supporting | Number-to-words dictionary |
| GLG | general_ledger | 28,538 | 🟠 Important | Historical GL entries |
| RELCLI | client_statements | 11 | 🔵 Supporting | Aged client balances |

*Note: FFACT, FMACT, FAVR, VERS, MSFMVT show 0 records in current DBF but have data in .TXT export files (VENTES.TXT, FACTURES.TXT, DETAILV.TXT). The current .DBF files may be empty structures while data resides in text exports.

---

## 9. Preservation Strategy

### 9.1 What to Preserve

1. **All source code** (.PRG files) — Keep in version control (Git)
2. **All data files** (.DBF, .IDX, .NTX) — Archive in compressed format
3. **All data exports** (.TXT files) — Preserve as-is, convert to structured format
4. **FoxPro environment** — Keep FoxPro runtime installers
5. **Documentation** — Keep all .DOC, .ACT, .ERR files
6. **Business rules** — Maintain BUSINESS_RULES.md as living document
7. **System map** — Maintain SYSTEM_MAP.md

### 9.2 What NOT to Preserve

- Duplicate/backup files (*.BAK, *.OLD, *.$$$) — Can be pruned after verification
- FoxPro installer files (FOXINST.DBF, etc.) — Keep compressed but not active
- Third-party tools (PACMAN.EXE, DEVIRUS.COM) — Not business-related
- Clipper compile artifacts (*.OBJ, P900.CDE) — Can be regenerated from source

### 9.3 Preservation Format

```
/archive/
  /source/
    /prg/     — All .PRG files
    /cbl/     — COBOL files
    /dbf/     — Database files
    /idx/     — Index files
  /data/
    /txt/     — Data exports
    /csv/     — Converted data
    /sql/     — Database dumps
  /docs/
    /act/     — FoxDoc outputs
    /rules/   — BUSINESS_RULES.md
    /map/     — SYSTEM_MAP.md
    /inventory/ — FILE_INVENTORY.md
  /runtime/
    /foxpro/  — FoxPro installers
    /clipper/ — Clipper installers
```

---

## 10. Knowledge Gaps and Unknowns

| # | Gap | Impact | Recommended Action |
|---|-----|--------|-------------------|
| 1 | **Current user count** | Unknown | Interview operators |
| 2 | **Daily transaction volume** | Unknown | Check VENTES.TXT date range |
| 3 | **Printer setup** (LPT1/LPT2) | Unknown | Check pathi variable usage |
| 4 | **CLIENT.TXT (binary)** vs CLIENTS.TXT (text) | Low | Compare files |
| 5 | **AKBJBDEG file format** | Low | Determine if COBOL indexed file |
| 6 | **BQFICH.PRG purpose** | Low | Read banking compensation module |
| 7 | **GLG.DBF account coding** | Medium | Map to Tunisian accounting plan |
| 8 | **Year-end procedures** | HIGH | Find if year-end close exists |
| 9 | **Multi-user support** | HIGH | Check if file sharing/locking used |
| 10 | **TVA rate changes over time** | Medium | Historical VAT rates in code vs current |
| 11 | **Training materials** | Low | Ask users for undocumented procedures |
| 12 | **Backup procedures** (current) | Medium | Verify if automated backups exist |
| 13 | **SCODA.ARC contents** | Low | Extract and catalog |
| 14 | **PROG.LZH contents** | Low | Extract and catalog |
| 15 | **MODFACT.PRG interaction** | Medium | Trace invoice modification logic |
| 16 | **CMR module (MENU1) integration** | Low | Determine if actively used |
| 17 | **habib2/31/4/41 programs** | Low | Find these program files |
| 18 | **Nomst confusion** | Low | Verify which legal entity is active |

---

## 11. Conclusion and Immediate Action Items

### Do Now (Today)
1. [ ] Copy entire SCOS directory to external backup
2. [ ] Document current working state (what hardware, OS, FoxPro version)
3. [ ] Run ETLNTX.EXE to rebuild all index files
4. [ ] Export all DBF tables to CSV

### Do This Week
1. [ ] Interview current users about workflows
2. [ ] Print all available reports as PDF samples
3. [ ] Catalog all .TXT file formats
4. [ ] Verify GLG.DBF data integrity

### Do This Month
1. [ ] Set up FoxPro in a DOSBox/VirtualBox environment
2. [ ] Test all menu options for completeness
3. [ ] Extract and catalog SCODA.ARC and PROG.LZH
4. [ ] Begin database schema design for migration

### Do Not Do
- ❌ Do NOT delete any files (even .BAK) until verified
- ❌ Do NOT modify source code without version control
- ❌ Do NOT try to rewrite the entire system at once
- ❌ Do NOT abandon the legacy system until the new one is validated
