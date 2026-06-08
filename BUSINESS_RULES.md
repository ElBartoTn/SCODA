# BUSINESS RULES — SCODA Wholesale Grocery Distribution System

> This document captures every business rule detected in the source code.
> Rules are tagged with priority: [CRITICAL], [IMPORTANT], [INFO].

---

## 1. Customer Management Rules

### 1.1 Customer Identification
- **[CRITICAL]** Customers are identified by a 6-digit numeric reference code (`REFC` / `gcdcl`).
- **[INFO]** Special customer code `999999` is reserved for anonymous/cash customers (client inconnu / client de passage). When code 999999 is used, the operator enters name and address manually.
- **[CRITICAL]** Customer code 0 exits the transaction and closes all data files.
- **[INFO]** An older check digit system existed (MOD 21) but has been commented out.

### 1.2 Customer Payment Classification
- **[CRITICAL]** Customers are classified by payment type:
  - **COMPTANT** (Cash) — Immediate payment required
  - **CREDIT** — Credit terms allowed
  - **A TERME** — Term-based payment
  - Default is "CREDIT"
- **[CRITICAL]** The payment type is stored in the `MDP` field (C(30) in MSFCLI.DBF).
- **[INFO]** Customer balance is tracked per period:
  - `CHAFEP` = Total charged (current period)
  - `AVREP` = Total credited (returns, current period)
  - `PAYEP` = Total paid (current period)
  - Same fields with `C` suffix for "previous period"
- **[CRITICAL]** Customer balance = (CHAFEP - AVREP) - PAYEP

### 1.3 Customer Discounts
- **[IMPORTANT]** Customers can have two discount rates:
  - `REMISEBL` — Discount on Delivery Notes (Bon de Livraison)
  - `REMISEFA` — Discount on Invoices (Facture)
  - Both are percentages stored with 2 decimal places (e.g., 5.00 = 5%)
- **[INFO]** Discount can be percentage (%) or fixed amount, validated against total.

### 1.4 Customer File Structure
- **[INFO]** Fields per customer: REFC (code), CLIE (name), CPO (postal code), ADRE (address), NTEL (phone), VILL (city), PERA (contact person), TVA (VAT rate code), MDP (payment terms), CHAFEP/AVREP/PAYEP (balance period 1), CHAFEC/AVREC/PAYEC (balance period 2), NATCLI (client nature), REMISEBL/REMISEFA (discounts)
- **[CRITICAL]** `TVA` field (1 digit) is the VAT rate code applied to this client

---

## 2. Supplier Management Rules

### 2.1 Supplier Identification
- **[INFO]** Suppliers identified by 4-character reference code (`REFF` / C(4) in MSFFRN.DBF).
- **[INFO]** Only 3 suppliers exist in the database.
- **[INFO]** Fields per supplier: REFF (code), FOUR (name), ADRF (address), NTEF (phone), VILF (city), PERF (contact), NCPF (bank account), CHFF (balance), CPOF (postal code), NATFOU (nature)
- **[IMPORTANT]** Each supplier has a bank account number (`NCPF`) stored as C(11).

---

## 3. Article/Inventory Rules

### 3.1 Article Identification
- **[CRITICAL]** Articles identified by 16-character alphanumeric code (`NUMART` in MSFART.DBF).
- **[INFO]** ~2,056 articles in the database.

### 3.2 Stock Management
- **[CRITICAL]** Stock quantity is tracked in `QTESTK` field (N(6)) — maximum 999,999 units.
- **[CRITICAL]** When a sale is recorded (BONLI/AVOIR), stock is updated immediately:
  - **Sale (Invoice)**: Stock decreases by quantity sold
  - **Return (Credit Note/Avoir)**: Stock increases by quantity returned
- **[IMPORTANT]** Minimum stock level tracked in `STOCMIN` field (N(4)).
- **[IMPORTANT]** Stock alerts are generated when `QTESTK < STOCMIN`.
- **[INFO]** Stock can be valued at:
  - Sale price (`PRVEN` — Prix de Vente)
  - Cost price (`PRREV` — Prix de Revient)
- **[INFO]** Stock value = QTESTK × PRVEN (at sale price)
- **[IMPORTANT]** Stock is tracked per article; the system supports:
  - `NUMART` (article code), `DESIG` (description), `EMPL` (location), `PRVEN` (sale price), `STOCMIN` (min stock), `CODEF1` (supplier code), `PRREV` (cost price), `QTESTK` (quantity), `VAL` (stock value), `NUMA` (alternative code), `CTVA` (VAT rate code for article), `SOLDQ` (sold quantity), `PVDET` (retail price)
- **[INFO]** Two price fields exist: `PRVEN` (wholesale) and `PVDET` (retail/detail)

### 3.3 Item Entry Validation
- **[IMPORTANT]** During sales entry (BONLI.PRG):
  - Item reference is validated against MSFART.DBF
  - If item not found: error message "article inconnu", re-prompt
  - Quantity delivered (`QTEVF`) cannot exceed quantity ordered
  - Items can have partial deliveries (qte livree ≠ qte commandee)

### 3.4 VAT Rates
- **[CRITICAL]** VAT rates are coded as 1-digit numeric field:
  - `ctvt = 0` → 0% (Exempt)
  - `ctvt = 1` → 17% (PROCF) / 19% (PROCA)
  - `ctvt = 2` → 29% (PROCF) / 30% (PROCA)
  - `ctvt = 3` → 7%
  - `ctvt = 4` → 13% (PROCA only)
- **[CRITICAL]** The VAT rate codes differ between invoice (PROCF) and credit note (PROCA) modules — THIS IS A BUSINESS RULE DIFFERENCE, not a bug. Different VAT rates may apply to sales vs returns.
- **[INFO]** An optional 25% surcharge on total VAT exists (`faugtva` → AUGTVA field in FFACT)
- **[CRITICAL]** Invoice records track VAT amounts by bracket:
  - `MTF17` / `MTF29` / `MTF06` / `MTF00` / `MTF10` — VAT amounts per rate
  - `FRTV1` / `FRTV2` / `FRTV3` / `FRTV0` / `FRTV4` — Base amounts per rate
  - `AUGTVA` — VAT surcharge amount (25% on total VAT)

---

## 4. Sales/Invoicing Rules

### 4.1 Invoice Structure
- **[CRITICAL]** Each invoice has:
  - Header (FFACT.DBF): 31 fields, 312 bytes per record
  - Lines (FMACT.DBF): 6 fields, 43 bytes per line item
  - One-to-many relationship: 1 header → N lines
- **[CRITICAL]** Invoice number = `STR(counter,6) + SUBSTR(year,1,3)`
  - Counter auto-increments from FICHPFT.DBF (`NFTPFT`)
  - Year suffix = first 3 characters of `ANNPFT`

### 4.2 Invoice Header Fields
- **[INFO]** `NUMBF` (invoice number), `DATEF` (date), `CDCLF` (client code), `CLCLF` (check digit), `NMBCF` (order number), `DATCF` (order date), `NMCLF` (client name), `NMBLF` (line count), `FRTV1-4` (tax base per rate), `FREMF` (discount rate), `MTRMF` (discount amount), `MTTFF` (total excl. tax), `MTNTF` (total incl. tax), `MPAYF` (payment mode), `MPPAR` (payment partner), `MTDPF` (paid amount), `MTAVR` (credit note amount), `MTAVC` (advance applied), `BREMF` (discount on BL), `MTF17/29/06/00/10` (VAT by rate), `FRTIMBRE` (stamp duty), `AUGTVA` (VAT surcharge), `DECLARE` (declaration flag)

### 4.3 Invoice Line Items
- **[INFO]** `NUMBF` (invoice number), `NATDF` (nature), `REFRF` (article reference), `QTEVF` (quantity), `PRVEF` (unit price), `CTVAF` (VAT rate code)

### 4.4 Payment and Balance
- **[IMPORTANT]** Client balance is tracked in MSFCLI.DBF:
  - `CHAFEP` — Total invoiced (current period)
  - `AVREP` — Total credited (returns, current period)
  - `PAYEP` — Total paid (current period)
  - Balance due = CHAFEP - AVREP - PAYEP (if positive, client owes)
- **[IMPORTANT]** After each invoice posting (MAJF procedure in PROCBL.PRG):
  - MSFCLI → CHAFEP increases by invoice total (MTNTF)
  - MSFART → QTESTK decreases by quantity sold
  - FICHPFT → NFTPFT increments
- **[IMPORTANT]** After each payment (PAYEM.PRG):
  - MSFCLI → PAYEP increases by payment amount
  - VERS.DBF → New record added
  - FFACT → MTDPF increases by amount paid
- **[IMPORTANT]** After each credit note (MAJFA in PROCA.PRG):
  - MSFCLI → AVREP increases by credit note amount
  - MSFART → QTESTK increases by returned quantity
  - FFACT → MTAVR increases by credit amount

### 4.5 Invoice Modification
- **[CRITICAL]** MODFACT.PRG handles invoice modification with the following rules:
  - Original invoice data is loaded from FFACT
  - Lines are loaded from FMACT
  - Changes can be made to quantities, prices, discounts
  - Stock is re-adjusted on save
  - Old values are reversed, new values applied
- **[INFO]** The modification module is large (29,767 bytes) and complex.

### 4.6 Date Validation
- **[IMPORTANT]** Order date (`dtcom`) cannot be in the future: `dtcom <= date()`
- **[IMPORTANT]** If date > today: error message "date > aujourd'hui", re-prompt

### 4.7 Transaction Types
- **[CRITICAL]** System supports multiple transaction types:
  1. Purchase Orders (Bons d'approvisionnement) — MSMVTS
  2. Delivery Notes (Bons de Livraison) — BONLIP
  3. Invoices (Factures) — BONLI
  4. Credit Notes (Avoirs) — AVOIR
  5. Payments (Paiements) — PAYEM
  6. Client Advances (Avances) — AVANCE
  7. Returns (Avoirs/Returns) — AVOIR

---

## 5. Credit Note Rules (Avoir)

### 5.1 Credit Note Generation
- **[CRITICAL]** Credit notes (avoirs) can only be created against existing invoices.
- **[CRITICAL]** A credit note references the original invoice number (`NUMBF` in FAVR.)
- **[CRITICAL]** Credit note number = same format as invoice numbers (6 digits + 3-char year)
- **[IMPORTANT]** Credit notes can be partial (against specific invoice lines) or total.
- **[CRITICAL]** Credit note creation reverses the original transaction:
  - Stock increases by returned quantity
  - Client balance decreases (AVREP increases)

### 5.2 Credit Note Fields
- **[INFO]** FAVR.DBF has 21 fields including: NUMBA (credit note number), NUMBF (original invoice), DATEA (date), MTTAV (credit total excl. tax), MTNTA (credit total incl. tax), FREMA (discount rate), MTRMA (discount amount), line counts, tax breakdown

---

## 6. Payment Rules

### 6.1 Payment Entry
- **[IMPORTANT]** Payments can be recorded against specific invoices.
- **[IMPORTANT]** Payment methods include:
  - Cheque (Chèque) — tracked with NUMCH (cheque number) and BANQUE (bank)
  - Cash — not specifically tracked
- **[IMPORTANT]** For cheque payments: cheque number (`NUMCH`, N(11)) and issuing bank (`BANQUE`, C(15)) and cheque date (`DATECH`) are recorded.
- **[INFO]** Payment nature codes (`NATPAYE`, N(2)) indicate payment type.

### 6.2 Advance Payments
- **[INFO]** Client advances (AVANCE.PRG) allow clients to prepay for future purchases.
- **[INFO]** Advances are stored in FAVANCE.DBF with: REFC (client), DATV (date), MNTV (amount), NATPAY (type), NMCH (cheque/ref number), BANQ (bank)
- **[IMPORTANT]** Advances can be applied against invoices during invoice entry (field `MTAVC` in FFACT)

---

## 7. Reporting Rules

### 7.1 Stock Reports
- **[IMPORTANT]** Stock valuation report (MSEDST.PRG) can show:
  - Stock valued at sale price (PRVEN)
  - Stock valued at cost price (PRREV)
  - Per article or total
- **[IMPORTANT]** Stock alert report (MSEDSTM.PRG) shows articles where QTESTK < STOCMIN
- **[IMPORTANT]** Movement reports filter by:
  - Article (MSMVA.PRG)
  - Date period (MSMVJ.PRG)

### 7.2 Turnover Reports
- **[IMPORTANT]** Chiffre d'Affaires (CA) reports:
  - TOTVA.PRG / MSCHIFA.PRG — Total CA
  - TOTVAP.PRG / MSCHIFAP.PRG — CA from delivery notes
  - EDTOTVA.PRG — TVA cumulative report
- **[IMPORTANT]** Turnover reports can be displayed on screen or printed.

### 7.3 Client Reports
- **[INFO]** CONRELE.PRG — Client statement (screen)
- **[INFO]** RELEVE.PRG — Client statement (printed)
- **[IMPORTANT]** Client statements show: date, nature, reference, debit, credit, balance
- **[IMPORTANT]** Unpaid invoice reports:
  - CTFIMP.PRG — Total unpaid (all periods)
  - CONFIMP.PRG — Partial unpaid (specific period/selection)
  - EDIFIMP.PRG — Complete unpaid invoices list
- **[IMPORTANT]** EDBLCL.PRG — Client balance report (summarizes debits and credits per client)

### 7.4 Supplier Reports
- **[INFO]** MSEDFN.PRG — Supplier file listing

---

## 8. Period/Batch Rules

### 8.1 Period Management
- **[IMPORTANT]** Client balances are tracked in two periods:
  - Current period: CHAFEP, AVREP, PAYEP
  - Previous period: CHAFEC, AVREC, PAYEC
- **[IMPORTANT]** This allows the system to show both current and aged balances.
- **[CRITICAL]** The `DECLARE` field in FFACT (N(1)) tracks whether an invoice has been declared for tax purposes (0=undeclared, 1=declared).
- **[INFO]** `RELCLI.DBF` stores client statement records with date, nature, reference, debit, credit, and amounts.

### 8.2 Year Management
- **[IMPORTANT]** `ANNPFT` in FICHPFT.DBF stores a 3-character year suffix used in invoice numbers.
- **[IMPORTANT]** At year-end, `ANNPFT` is updated and counters are (presumably) reset.

---

## 9. General Ledger / Accounting

### 9.1 GLG.DBF (Grand Livre Général)
- **[INFO]** GLG.DBF at 2.85 MB with 28,538 records is the general ledger export.
- **[INFO]** Fields include: account number (C(14) field named "1010000000"), date (N2/D), reference (RAN/C(11)), debit (N4), credit (various fields).
- **[CRITICAL]** This appears to be an export/import file from/to an external accounting system — it has atypical field names suggesting external accounting software integration.

### 9.2 Invoice Tax Declaration
- **[IMPORTANT]** `DECLARE` flag in FFACT (N(1)):
  - `0` = Not yet declared for tax
  - `1` = Declared
- **[IMPORTANT]** This enables tax compliance reporting.

---

## 10. Number-to-Words Conversion

### 10.1 Check Writing
- **[IMPORTANT]** The system has a number-to-words conversion function (`RDCDCLJ` in PROCS.PRG) for Tunisian Dinars and Millimes.
- **[INFO]** It uses DCDCL.DBF as a lookup table with 102 entries (numbers 1-100+ in French).
- **[IMPORTANT]** The format is: `[CENTS] MILLE [CENTS] DINARS [CENTS] MILLIMES`
  - Example: "CENT MILLE DINARS" = 100,000 TND

---

## 11. Data Integrity Rules

### 11.1 Sequence Number Integrity
- **[CRITICAL]** All document numbering relies on the single-record FICHPFT.DBF counter file.
- **[CRITICAL]** If FICHPFT.DBF is corrupted, the system cannot generate new document numbers.
- **[IMPORTANT]** The reindexing program (ETLNTX.PRG) rebuilds all index files from DBF data.

### 11.2 Transaction Integrity
- **[CRITICAL]** Each transaction updates multiple files:
  - Invoice: Updates FFACT, FMACT, MSFART (stock ↓), MSFCLI (balance ↑), FICHPFT (counter ↑)
  - Payment: Updates VERS, FFACT (paid amount ↑), MSFCLI (payments ↑)
  - Credit Note: Updates FAVR, FFACT (avoir amount ↑), MSFART (stock ↑), MSFCLI (returns ↑)
- **[WARNING]** If any update fails mid-sequence, the system can become inconsistent.

### 11.3 Index File Dependencies
- **[CRITICAL]** All .DBF files have corresponding .IDX and/or .NTX index files.
- **[CRITICAL]** The ETLNTX.PRG program exists specifically to rebuild these indices.
- **[IMPORTANT]** Index files exist in both .IDX (FoxPro single-tag) and .NTX (Clipper) formats.

---

## 12. Security and Operational Rules

### 12.1 Backup
- **[IMPORTANT]** The main menu has a backup option (option D) that copies `*.*` to floppy disk A:
- **[IMPORTANT]** BACKDBF.BAT was created for backing up .DBF files only.
- **[IMPORTANT]** BACKPRG.BAT was created for backing up .PRG source files.
- **[INFO]** Backups appear to be manual, operator-initiated.

### 12.2 Screen/Print Mode
- **[IMPORTANT]** All reports offer two output modes:
  - Screen (E) — Display on screen
  - Printer (I) — Send to printer
- **[IMPORTANT]** Printer selection: LPT1 (local) or LPT2 (network/server)

### 12.3 Color System
- **[INFO]** The COLOR procedure in PROCS.PRG manages screen appearance with color codes for different user interface elements:
  - "N" = Neutral, "F" = Standard, "Z" = Special, "C" = Color
  - "I" = Information, "J" = Highlight, "B" = Border, "M" = Menu
  - "R" = Error/Red, "X" = Background, "Y" = Movement

---

## 13. COBOL Module Rules

### 13.1 Serial Number Entry (PS.CBL)
- **[INFO]** PS.CBL is a standalone COBOL program for serial number entry.
- **[INFO]** It presents an 8-column, 14-row grid for entering serial numbers.
- **[INFO]** Fields: NUM-SER (serial number), ORD-SER (order ref), LIG-SER (line ref), DET-SER (detail ref)
- **[INFO]** Data is stored in an indexed file with key `AKBJBDEG`.
- **[INFO]** This module appears to be a separate, optional subsystem independent of the main FoxPro application.

---

## 14. Menu System Rules

### 14.1 Main Menu (AUTOR.PRG)
- **[INFO]** Main menu offers choices A-J (plus X for exit).
- **[INFO]** Only uppercase/lowercase of valid letters are accepted in input.
- **[INFO]** Menu titles reference "2002" and "2018" — likely version/update years.

### 14.2 Sub-Menus
- **[INFO]** STC01.PRG — Record management (Articles, Clients, Suppliers) — choices A-L
- **[INFO]** STC02.PRG — Reports and consultations — choices A-K
- **[INFO]** STC03.PRG — Transaction processing — choices A-P, T
- **[INFO]** STC04.PRG — Delivery notes (separate sub-menu) — choices A-D
