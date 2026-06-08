# FILE INVENTORY — SCODA Wholesale Grocery Distribution System

> Total files analyzed: ~635 entries
> Generated from repository at `/Users/ziedguetari/Documents/SCOS/`

---

## Classification Key

| Tag | Meaning |
|-----|---------|
| 🔴 **Critical** | Essential for system operation |
| 🟠 **Important** | Important functionality |
| 🔵 **Supporting** | Useful but not critical |
| ⚪ **Archive Only** | Historical/backup only |
| ❓ **Unknown** | Purpose unclear |

---

## A. Source Code Files (.PRG)

| # | File | Size | Classification | Relevance | Dependencies | Notes |
|---|------|------|----------------|-----------|--------------|-------|
| 1 | AUTOR.PRG | 8 KB | COBOL Source | 🔴**Critical** | PROCS, STC01-03, ETLNTX, FICHIER, MSW, MSCHIFA, TOTVA | Main menu entry point |
| 2 | MENU1.PRG | 8 KB | COBOL Source | 🟠**Important** | habib2/31/4/41, CONSULTP, GESCOM, valcon/of/com | CMR module menu |
| 3 | MENUSTC.PRG | 8 KB | COBOL Source | 🔵**Supporting** | PROCS | Alternate menu (S.T.P.C.M.) |
| 4 | STOCK.PRG | 4 KB | COBOL Source | ⚪**Archive Only** | PROCS | Older menu (CBS) |
| 5 | STC01.PRG | 7 KB | COBOL Source | 🔴**Critical** | MSCRAS, MSSUAS, MSCOAS, MSCRCL, MSSUCL, MSCOCL, MSCRFR, MSMOFR, MSSUFR, MSCOFR, MSCOAT | Record management menu |
| 6 | STC02.PRG | 8 KB | COBOL Source | 🔴**Critical** | MSEDST, MSEDSTM, MSMVA, MSMVJ, MSEDCL, MSEDFN, MSCON1, MSCON3, GCEDF, GCCONF, HELP2, GCEDBA | Reports menu |
| 7 | STC03.PRG | 12 KB | COBOL Source | 🔴**Critical** | MSMVTS/M/T/C, BONLI, REEDFJ, PAYEM, AVOIR, AVANCE, EDIFIMP, CONRELE, RELEVE, EDBLCL, CTFIMP, CONFIMP, HELP3, EDMVTT, MSMVTT, REEDAV, MODFACT | Transaction processing menu |
| 8 | STC04.PRG | 10 KB | COBOL Source | 🟠**Important** | BONLIP, MSCHIFAP, TOTVAP, CONRELEG, REEDBL | Delivery note menu |
| 9 | PROCS.PRG | 12 KB | COBOL Source | 🔴**Critical** | None (utility) | Shared procedures: COLOR, MESSAGE, CADRE, CENTRE, IMPRESSION, RDCDCLJ |
| 10 | PROCBL.PRG | 60 KB | COBOL Source | 🔴**Critical** | MSFCLI, MSFART, FFACT, FMACT, FTRAV, FICHPFT, DCDCL | Core invoice procedures: FINBL, CORBL, MAJF, ENTETE, DCDCL |
| 11 | PROCBLP.PRG | 24 KB | COBOL Source | 🟠**Important** | Same as PROCBL | Delivery note procedures variant |
| 12 | PROCBLPR.PRG | — | COBOL Source | 🔵**Supporting** | Same as PROCBL | Delivery note procedures variant |
| 13 | PROCA.PRG | 21 KB | COBOL Source | 🟠**Important** | FAVR, FFACT, MSFCLI, MSFART | Credit note procedures |
| 14 | PROCF.PRG | 21 KB | COBOL Source | 🔵**Supporting** | Same as PROCBL | Invoice procedures (older version) |
| 15 | PROCS.PRG | 8 KB | COBOL Source | 🔴**Critical** | None | Core utilities |
| 16 | BONLI.PRG | 21 KB | COBOL Source | 🔴**Critical** | FFACT, MSFCLI, MSFART, FMACT, FTRAV, FICHPFT, DCDCL, PROCBL, PROCS | Core sales/invoice entry |
| 17 | BONLIP.PRG | 21 KB | COBOL Source | 🟠**Important** | Same as BONLI | Delivery note entry |
| 18 | BONLIPRO.PRG | — | COBOL Source | 🔵**Supporting** | Same as BONLI | Delivery note entry variant |
| 19 | FACT.PRG | 20 KB | COBOL Source | ⚪**Archive Only** | FFACT, MSFCLI, MSFART, FMACT, FTRAV, FICHPFT | Older invoice entry (superseded by BONLI) |
| 20 | AVOIR.PRG | 17 KB | COBOL Source | 🟠**Important** | FAVR, FFACT, MSFCLI, MSFART, PROCA, PROCS | Credit note entry |
| 21 | PAYEM.PRG | 9 KB | COBOL Source | 🟠**Important** | VERS, FFACT, MSFCLI, PROCS | Payment entry |
| 22 | AVANCE.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FAVANCE, MSFCLI | Client advance management |
| 23 | REEDF.PRG | 13 KB | COBOL Source | 🟠**Important** | FFACT, FMACT, MSFCLI, MSFART | Invoice reprint |
| 24 | REEDF1.PRG | 12 KB | COBOL Source | 🔵**Supporting** | Same as REEDF | Invoice reprint variant |
| 25 | REEDFJ.PRG | 13 KB | COBOL Source | 🟠**Important** | Same as REEDF | Invoice edition/sequence |
| 26 | REEDAV.PRG | 10 KB | COBOL Source | 🔵**Supporting** | FAVR, FFACT | Credit note reprint |
| 27 | REEDAV1.PRG | 10 KB | COBOL Source | 🔵**Supporting** | Same as REEDAV | Credit note reprint variant |
| 28 | REDAVOIR.PRG | 17 KB | COBOL Source | 🔵**Supporting** | Same as AVOIR | Credit note reprint variant |
| 29 | REEDBL.PRG | 13 KB | COBOL Source | 🔵**Supporting** | FFACTP | Delivery note reprint |
| 30 | MODFACT.PRG | 30 KB | COBOL Source | 🟠**Important** | FFACT, FMACT, MSFCLI, MSFART | Invoice modification |
| 31 | MSCRAS.PRG | 8 KB | COBOL Source | 🟠**Important** | MSFART | Article creation |
| 32 | MSSUAS.PRG | 4 KB | COBOL Source | 🔵**Supporting** | MSFART | Article deletion |
| 33 | MSCOAS.PRG | 4 KB | COBOL Source | 🔵**Supporting** | MSFART | Article consultation |
| 34 | MSCOAT.PRG | 10 KB | COBOL Source | 🔵**Supporting** | MSFART | Article total consultation |
| 35 | MSCRCL.PRG | 10 KB | COBOL Source | 🟠**Important** | MSFCLI | Client creation |
| 36 | MSSUCL.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFCLI | Client deletion |
| 37 | MSCOCL.PRG | 4 KB | COBOL Source | 🔵**Supporting** | MSFCLI | Client consultation |
| 38 | MSEDCL.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFCLI, PROCS | Client list report |
| 39 | MSEDCLIC.PRG | 9 KB | COBOL Source | 🔵**Supporting** | MSFCLI | Detailed client listing |
| 40 | MSCRFR.PRG | 8 KB | COBOL Source | 🔵**Supporting** | MSFFRN | Supplier creation |
| 41 | MSMOFR.PRG | 4 KB | COBOL Source | 🔵**Supporting** | MSFFRN | Supplier modification |
| 42 | MSSUFR.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFFRN | Supplier deletion |
| 43 | MSCOFR.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFFRN | Supplier consultation |
| 44 | MSEDFN.PRG | 2 KB | COBOL Source | 🔵**Supporting** | MSFFRN, PROCS | Supplier list report |
| 45 | MSFACT.PRG | 3 KB | COBOL Source | 🔵**Supporting** | FFACT | Invoice file maintenance |
| 46 | MSMVTS.PRG | 8 KB | COBOL Source | 🟠**Important** | MSFART, MSFMVT | Purchase order entry |
| 47 | MSMVTM.PRG | 5 KB | COBOL Source | 🔵**Supporting** | MSFART, MSFMVT | Order modification |
| 48 | MSMVTC.PRG | 5 KB | COBOL Source | 🔵**Supporting** | MSFART, MSFMVT | Order consultation |
| 49 | MSMVTT.PRG | 5 KB | COBOL Source | 🔵**Supporting** | MSFMVT | Order totals by supplier |
| 50 | MSMVTF.PRG | 5 KB | COBOL Source | 🔵**Supporting** | MSFMVT | Movements by supplier |
| 51 | MSMVTR.PRG | 5 KB | COBOL Source | 🔵**Supporting** | MSFMVT | Movements by reference |
| 52 | MSMVT.PRG | 9 KB | COBOL Source | 🔵**Supporting** | MSFMVT, MSFART | General movement processing |
| 53 | MSCOSTM.PRG | 2 KB | COBOL Source | 🔵**Supporting** | MSFART | Stock min consultation |
| 54 | MSEDST.PRG | 5 KB | COBOL Source | 🟠**Important** | MSFART, PROCS | Stock valuation report |
| 55 | MSEDSTM.PRG | 3 KB | COBOL Source | 🟠**Important** | MSFART, PROCS | Stock alert report |
| 56 | MSMVA.PRG | 2 KB | COBOL Source | 🔵**Supporting** | MSFMVT, PROCS | Movements by article |
| 57 | MSMVJ.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFMVT, PROCS | Movements by period |
| 58 | TOTVA.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACT, PROCS | Turnover report (screen) |
| 59 | TOTVAP.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACTP, PROCS | Turnover report (BL) |
| 60 | MSCHIFA.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACT, PROCS | CA report (screen) |
| 61 | MSCHIFAP.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACTP | CA report (BL) |
| 62 | EDTOTVA.PRG | 3 KB | COBOL Source | 🔵**Supporting** | FFACT | TVA cumulative report |
| 63 | CTFIMP.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACT, MSFCLI, PROCS | Total unpaid invoices |
| 64 | CONFIMP.PRG | 7 KB | COBOL Source | 🔵**Supporting** | FFACT, MSFCLI, PROCS | Partial unpaid invoices |
| 65 | EDIFIMP.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACT, MSFCLI, PROCS | Unpaid invoices list |
| 66 | CONRELE.PRG | 10 KB | COBOL Source | 🔵**Supporting** | FFACT, FAVR, VERS, MSFCLI, PROCS | Client statement (screen) |
| 67 | RELEVE.PRG | 9 KB | COBOL Source | 🔵**Supporting** | FFACT, FAVR, VERS, MSFCLI, PROCS | Client statement (print) |
| 68 | CONRELEG.PRG | — | COBOL Source | 🔵**Supporting** | Same as CONRELE | BL client statement |
| 69 | CONRELE1.PRG | — | COBOL Source | 🔵**Supporting** | Same as CONRELE | Client statement variant |
| 70 | EDBLCL.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFCLI, PROCS | Client balance report |
| 71 | EDMVTT.PRG | 5 KB | COBOL Source | 🔵**Supporting** | MSFMVT, PROCS | Order totals edition |
| 72 | GCEDBA.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFMVT | Purchase order status |
| 73 | GCEDF.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACT, FMACT, PROCS | Invoice consultation (printer) |
| 74 | GCCONF.PRG | 5 KB | COBOL Source | 🔵**Supporting** | FFACT, FMACT | Invoice consultation (screen) |
| 75 | GCCONF.PRG | — | COBOL Source | 🔵**Supporting** | FFACT, FMACT | Invoice consultation config |
| 76 | MSCON1.PRG | 4 KB | COBOL Source | 🔵**Supporting** | MSFMVT | Daily movement consultation |
| 77 | MSCON3.PRG | 4 KB | COBOL Source | 🔵**Supporting** | MSFMVT | Movement by article consultation |
| 78 | ETLNTX.PRG | 4 KB | COBOL Source | 🟠**Important** | ALL DBF files | File reindexing utility |
| 79 | FICHIER.PRG | 4 KB | COBOL Source | 🔵**Supporting** | ALL DBF files | File reconstruction |
| 80 | MSW.PRG | 3 KB | COBOL Source | 🔵**Supporting** | MSFART | Price inquiry |
| 81 | HELP1.PRG | — | COBOL Source | 🔵**Supporting** | None | Help module 1 |
| 82 | HELP2.PRG | — | COBOL Source | 🔵**Supporting** | None | Help module 2 |
| 83 | HELP3.PRG | — | COBOL Source | 🔵**Supporting** | None | Help module 3 |
| 84 | HELP4.PRG | — | COBOL Source | 🔵**Supporting** | None | Help module 4 |
| 85 | BQFICH.PRG | 18 KB | COBOL Source | 🔵**Supporting** | — | Banking compensation module |
| 86 | ESAAI.PRG | — | COBOL Source | ⚪**Archive Only** | — | Test file |
| 87 | TEST.PRG | — | COBOL Source | ⚪**Archive Only** | — | Test file |
| 88 | HH.PRG | — | COBOL Source | ⚪**Archive Only** | — | Test file |
| 89 | MODBONLI.PRG | — | COBOL Source | ⚪**Archive Only** | — | Old modification (superseded) |
| 90 | MODIFAC.PRG | — | COBOL Source | ⚪**Archive Only** | — | Old modification (superseded) |
| 91 | MODFACART.PRG | — | COBOL Source | ⚪**Archive Only** | — | Old modification (superseded) |
| 92 | MODFACT.PRG | — | COBOL Source | ⚪**Archive Only** | — | Old modification (superseded) |
| 93 | MODFQ.PRG | — | COBOL Source | ⚪**Archive Only** | — | Old modification (superseded) |
| 94 | MODFUK.PRG | — | COBOL Source | ⚪**Archive Only** | — | Old modification (superseded) |

---

## B. Database Files (.DBF)

| # | File | Records | Fields | Size | Classification | Relevance | Notes |
|---|------|---------|--------|------|----------------|-----------|-------|
| 1 | MSFART.DBF | 2,056 | 13 | 262 KB | Data File | 🔴**Critical** | Master articles/products |
| 2 | MSFCLI.DBF | 451 | 18 | 117 KB | Data File | 🔴**Critical** | Master clients |
| 3 | MSFFRN.DBF | 3 | 10 | 762 B | Data File | 🟠**Important** | Master suppliers |
| 4 | FFACT.DBF | 0 | 31 | 1 KB | Data File | 🔴**Critical** | Invoice headers |
| 5 | FFACTP.DBF | 0 | 31 | 1 KB | Data File | 🟠**Important** | Delivery note headers |
| 6 | FFACT_PR.DBF | 0 | 31 | 1 KB | Data File | 🔵**Supporting** | Invoice print work file |
| 7 | FMACT.DBF | 0 | 6 | 226 B | Data File | 🔴**Critical** | Invoice line items |
| 8 | FMACT_PR.DBF | 0 | 6 | 227 B | Data File | 🔵**Supporting** | Invoice print line items |
| 9 | FAVR.DBF | 0 | 21 | 706 B | Data File | 🟠**Important** | Credit notes |
| 10 | FAVANCE.DBF | 0 | 6 | 226 B | Data File | 🔵**Supporting** | Client advances |
| 11 | VERS.DBF | 0 | 8 | 290 B | Data File | 🟠**Important** | Payments/cheques |
| 12 | FTRAV.DBF | 0 | 9 | 322 B | Data File | 🟠**Important** | Temporary work (invoice lines) |
| 13 | FTRAVP.DBF | 0 | 8 | 290 B | Data File | 🔵**Supporting** | Temp work (BL variant) |
| 14 | FICHPFT.DBF | 1 | 7 | 297 B | Data File | 🔴**Critical** | Sequence number counters |
| 15 | DCDCL.DBF | 102 | 1 | 3 KB | Data File | 🟠**Important** | Number-to-words lookup |
| 16 | MSFMVT.DBF | 0 | 14 | 482 B | Data File | 🟠**Important** | Stock movements |
| 17 | FSOS.DBF | 1 | 11 | 668 B | Data File | 🟠**Important** | Company configuration |
| 18 | GLG.DBF | 28,538 | 9 | 2.85 MB | Data File | 🟠**Important** | General ledger (export) |
| 19 | RELCLI.DBF | 11 | 7 | 1 KB | Data File | 🔵**Supporting** | Client statements |
| 20 | FMVTC.DBF | 0 | 10 | 353 B | Data File | 🔵**Supporting** | Client movement archive |
| 21 | FMVTA.DBF | 0 | 7 | 257 B | Data File | 🔵**Supporting** | Article movement archive |
| 22 | GCCLII.DBF | 0 | 15 | 1 KB | Data File | ⚪**Archive Only** | Old client structure |
| 23 | CLIENT.DBF | 2 | 18 | 1 KB | Data File | ⚪**Archive Only** | Old client data |
| 24 | F1.DBF | 0 | 15 | 514 B | Data File | ⚪**Archive Only** | Old client structure |
| 25 | FWORK.DBF | — | — | 418 B | Unknown | ❓**Unknown** | Contains FoxPro code |
| 26 | FOXINST.DBF | 8 | 10 | 2 KB | Configuration | ⚪**Archive Only** | FoxPro installer config |

---

## C. Index Files (.IDX / .NTX)

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | MSFART.IDX / MSFART.NTX | Indexed Data File | 🔴**Critical** | Articles by code |
| 2 | MSFCLI.IDX / MSFCLI.NTX | Indexed Data File | 🔴**Critical** | Clients by code |
| 3 | MSFFRN.IDX / MSFFRN.NTX | Indexed Data File | 🟠**Important** | Suppliers by code |
| 4 | FNFACT.IDX / FNFACT.NTX | Indexed Data File | 🟠**Important** | Invoices by number |
| 5 | FDFACT.IDX / FDFACT.NTX | Indexed Data File | 🟠**Important** | Invoices by date |
| 6 | FCFACT.IDX / FCFACT.NTX | Indexed Data File | 🟠**Important** | Invoices by client |
| 7 | FNFACTP.IDX / FNFACTP.NTX | Indexed Data File | 🔵**Supporting** | Delivery notes by number |
| 8 | FDFACTP.IDX / FDFACTP.NTX | Indexed Data File | 🔵**Supporting** | Delivery notes by date |
| 9 | FCFACTP.IDX / FCFACTP.NTX | Indexed Data File | 🔵**Supporting** | Delivery notes by client |
| 10 | FAVR1.IDX / FAVR1.NTX | Indexed Data File | 🔵**Supporting** | Credit notes idx 1 |
| 11 | FAVR2.IDX / FAVR2.NTX | Indexed Data File | 🔵**Supporting** | Credit notes idx 2 |
| 12 | FAVR3.IDX / FAVR3.NTX | Indexed Data File | 🔵**Supporting** | Credit notes idx 3 |
| 13 | FMACT1.IDX / FMACT1.NTX | Indexed Data File | 🔵**Supporting** | Movements idx 1 |
| 14 | FMACT2.IDX / FMACT2.NTX | Indexed Data File | 🔵**Supporting** | Movements idx 2 |
| 15 | FMACT22.NTX | Indexed Data File | 🔵**Supporting** | Movements idx 3 |
| 16 | VERS1.IDX / VERS1.NTX | Indexed Data File | 🔵**Supporting** | Payments idx 1 |
| 17 | VERS2.IDX / VERS2.NTX | Indexed Data File | 🔵**Supporting** | Payments idx 2 |
| 18 | VERS3.IDX / VERS3.NTX | Indexed Data File | 🔵**Supporting** | Payments idx 3 |
| 19 | RELCLIN.IDX / RELCLIN.NTX | Indexed Data File | 🔵**Supporting** | Statements by number |
| 20 | RELCLID.IDX / RELCLID.NTX | Indexed Data File | 🔵**Supporting** | Statements by date |
| 21 | MSFMVT.IDX / MSFMVT.NTX | Indexed Data File | 🟠**Important** | Movements idx |
| 22 | MSFMVT1.IDX / MSFMVT1.NTX | Indexed Data File | 🟠**Important** | Movements alt idx |
| 23 | FAVANCE1.IDX / FAVANCE1.NTX | Indexed Data File | 🔵**Supporting** | Advances idx |
| 24 | FAVANCE2.IDX / FAVANCE2.NTX | Indexed Data File | 🔵**Supporting** | Advances alt idx |
| 25 | FOXINST.IDX | Indexed Data File | ⚪**Archive Only** | FoxPro installer |

---

## D. Executables and Compiled Files (.EXE, .OBJ, .FXP)

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | MFOXPLUS.EXE | Executable | 🔴**Critical** | FoxPro runtime (runs all PRGs) |
| 2 | FOXPCOMP.EXE | Executable | 🟠**Important** | FoxPro compiler |
| 3 | FOXBIND.EXE | Executable | 🔵**Supporting** | FoxPro procedure binder |
| 4 | CLIPPER.EXE | Executable | 🔵**Supporting** | Clipper compiler |
| 5 | PLINK86.EXE | Executable | 🔵**Supporting** | Clipper overlay linker |
| 6 | A2003.EXE through A2018.EXE (13 files) | Executable | 🟠**Important** | Clipper-compiled standalone versions of AUTOR |
| 7 | AUTOR.EXE | Executable | 🔵**Supporting** | Clipper-compiled AUTOR |
| 8 | AVOIR.EXE | Executable | 🔵**Supporting** | Clipper-compiled AVOIR |
| 9 | BONLIPRO.EXE | Executable | 🔵**Supporting** | Clipper-compiled BONLIPRO |
| 10 | CONRELE.EXE | Executable | 🔵**Supporting** | Clipper-compiled CONRELE |
| 11 | ETLNTX.EXE, ETLNTX1.EXE | Executable | 🔵**Supporting** | Clipper-compiled ETLNTX |
| 12 | FICHIER.EXE | Executable | 🔵**Supporting** | Clipper-compiled FICHIER |
| 13 | IMPORT.EXE | Executable | 🔵**Supporting** | Data import utility |
| 14 | LINE.EXE | Executable | ❓**Unknown** | Unknown purpose |
| 15 | MENUDC.EXE | Executable | 🔵**Supporting** | Clipper-compiled menu |
| 16 | SCOMODFA.EXE | Executable | 🔵**Supporting** | Invoice modification |
| 17 | STOCK.EXE | Executable | 🔵**Supporting** | Clipper-compiled STOCK |
| 18 | BACKUP.EXE | Executable | 🔵**Supporting** | DOS backup utility |
| 19 | ARC.EXE, ARJ.EXE | Executable | 🔵**Supporting** | Archive/compression tools |
| 20 | ZAPPER.EXE | Executable | 🔵**Supporting** | FoxPro utility (zap records) |
| 21 | FOXDOC.EXE | Executable | 🔵**Supporting** | Documentation generator |
| 22 | FOXVIEW.EXE (.COM) | Executable | ⚪**Archive Only** | FoxPro screen builder |
| 23 | SWITCH.EXE | Executable | ❓**Unknown** | Unknown |
| 24 | FOXCODE.COM | Executable | ⚪**Archive Only** | Code generator |
| 25 | FOXGEN.COM | Executable | ⚪**Archive Only** | Application generator |
| 26 | PACMAN.EXE | Executable | ⚪**Archive Only** | Game (not related) |
| 27 | MAKE.EXE | Executable | ⚪**Archive Only** | DOS make utility |
| 28 | *.FXP (many files) | Compiled COBOL Artifact | 🟠**Important** | Compiled FoxPro programs |
| 29 | *.OBJ (many files) | Compiled COBOL Artifact | 🔵**Supporting** | Clipper object files |

---

## E. COBOL Files

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | PS.CBL | COBOL Source | 🔵**Supporting** | Serial number entry screen |
| 2 | PS.WKS | Copybook | 🔵**Supporting** | Working-storage copybook |
| 3 | PS.SS | Copybook | 🔵**Supporting** | Screen section copybook |
| 4 | PS.SRN | Report Definition | 🔵**Supporting** | Compiled screen |

---

## F. Configuration Files

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | FSOS.DBF | Configuration | 🟠**Important** | Company configuration (name, address, tax IDs, TVA rates) |
| 2 | FICHPFT.DBF | Configuration | 🔴**Critical** | Sequence number counters |
| 3 | CONFIG.FXD | Configuration | 🔵**Supporting** | FoxPro configuration (compiled) |
| 4 | CURRENT.STS | Configuration | 🔵**Supporting** | FoxPro current status |

---

## G. Batch/Deployment Scripts

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | BACKDBF.BAT | Batch Script | 🔵**Supporting** | DBF backup template |
| 2 | BACKPRG.BAT | Batch Script | 🟠**Important** | Lists all critical PRG files |
| 3 | UPDATE.BAT | Deployment Artifact | 🟠**Important** | Deploy PRGs to target directory |
| 4 | CL.BAT | Batch Script | 🔵**Supporting** | Clipper compile and link |
| 5 | CLD.BAT | Batch Script | 🔵**Supporting** | Clipper debug compile |
| 6 | CLIP.BAT | Batch Script | 🔵**Supporting** | Clipper compile AUTOR |
| 7 | CLIPCOPY.BAT | Deployment Artifact | 🔵**Supporting** | Copy Clipper runtime to system |
| 8 | MAKEDBU.BAT | Batch Script | ⚪**Archive Only** | Build DBU utility |
| 9 | MAKERL.BAT | Batch Script | ⚪**Archive Only** | Build RL report builder |
| 10 | PRINTDOC.BAT | Batch Script | ⚪**Archive Only** | Print documentation |

---

## H. Report / Output Files

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | VENTES.TXT | Report Definition | 🟠**Important** | Sales data export (3.5 MB) |
| 2 | FACTURES.TXT | Report Definition | 🟠**Important** | Invoice records (1.1 MB) |
| 3 | FACUIB.TXT | Report Definition | 🔵**Supporting** | Duplicate of FACTURES.TXT |
| 4 | DETAILV.TXT | Report Definition | 🟠**Important** | Sales detail lines (1.7 MB) |
| 5 | CLIENTS.TXT | Report Definition | 🟠**Important** | Client records (117 KB) |
| 6 | DESTINAT.TXT | Report Definition | 🟠**Important** | Delivery addresses (117 KB) |
| 7 | FACTURE.TXT | Report Definition | 🔵**Supporting** | Same as FACTURES.TXT |

---

## I. Documentation Files

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | HEADINGS.DOC | Documentation | 🟠**Important** | FoxDoc-generated call hierarchy |
| 2 | ERROR.DOC | Documentation | 🟠**Important** | Missing file list (useful for diagnostics) |
| 3 | FILELIST.DOC | Documentation | 🔵**Supporting** | File list (binary) |
| 4 | TREE.DOC | Documentation | 🔵**Supporting** | Tree output (binary) |
| 5 | PRCSUMRY.DOC | Documentation | 🔵**Supporting** | Procedure summary (binary) |
| 6 | *.ACT (AUTOR.ACT, STC01-03.ACT) | Documentation | 🟠**Important** | FoxDoc program documentation |

---

## J. Data Exports / Archives

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | GLG.DBF | Data File | 🟠**Important** | General ledger (28K records) |
| 2 | SCODA.ARC | Deployment Artifact | 🔵**Supporting** | Archive of source files |
| 3 | FICHIER.ARC | Deployment Artifact | 🔵**Supporting** | File archive |
| 4 | CLIPPER.ARC | Deployment Artifact | 🔵**Supporting** | Clipper archive |
| 5 | GLG.ARJ | Deployment Artifact | 🔵**Supporting** | GLG compressed |
| 6 | PROG.LZH | Deployment Artifact | 🔵**Supporting** | Programs compressed |

---

## K. Library / Support Files

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | EXTEND.H | Library | 🔵**Supporting** | Clipper/C extension header |
| 2 | EXTEND.LIB | Library | 🔵**Supporting** | Clipper extension library |
| 3 | CLIPPER.LIB | Library | 🔵**Supporting** | Clipper library |
| 4 | EXTENDA.MAC | Library | 🔵**Supporting** | Assembler macro |
| 5 | NANDEF.H | Library | 🔵**Supporting** | Header file |
| 6 | MFOXPLUS.OVL | Library | 🔴**Critical** | FoxPro overlay (required for runtime) |
| 7 | MFOXPLUS.RSC | Library | 🔴**Critical** | FoxPro resource file |
| 8 | FOXPCOMP.RSC | Library | 🟠**Important** | FoxPro compiler resource |
| 9 | OVERLAY.LIB | Library | 🔵**Supporting** | FoxPro overlay |
| 10 | P900.CDE | Deployment Artifact | 🔵**Supporting** | PLINK86 linker command file |

---

## L. Other / Unknown

| # | File | Classification | Relevance | Notes |
|---|------|----------------|-----------|-------|
| 1 | aa | Unknown | ❓**Unknown** | FoxPro compile log |
| 2 | AKBJBDEG | Unknown | ❓**Unknown** | Likely COBOL indexed file for PS module |
| 3 | BDCKCGEP | Unknown | ❓**Unknown** | Unknown (maybe COBOL file) |
| 4 | chklst.cps | Unknown | ⚪**Archive Only** | MS-DOS CHKDSK checkpoint |
| 5 | BOX.ERR | Unknown | ❓**Unknown** | Error file |
| 6 | HDAM.ERR | Unknown | ❓**Unknown** | Error file |
| 7 | SCROLBAR.ERR | Unknown | ❓**Unknown** | Error file |
| 8 | NMENUSTC.ERR | Unknown | ❓**Unknown** | Error file |
| 9 | REEDAV1.ERR | Unknown | ❓**Unknown** | Error file |
| 10 | REEDF.ERR | Unknown | ❓**Unknown** | Error file |
| 11 | A2009.OLD, A2010.OLD | Unknown | ⚪**Archive Only** | Old versions |
| 12 | AVOIR.OLD | Unknown | ⚪**Archive Only** | Old version |
| 13 | *.PIF | Configuration | ⚪**Archive Only** | Windows PIF files |
| 14 | *.$$$ | Unknown | ⚪**Archive Only** | Temporary/backup files |
| 15 | *.BAK | Unknown | ⚪**Archive Only** | Backup files |

---

## Summary Statistics

| Category | Count |
|----------|-------|
| Source files (.PRG) | ~94 |
| Database files (.DBF) | 26 |
| Index files (.IDX/.NTX) | ~47 |
| Executables (.EXE) | ~25+ |
| Compiled artifacts (.FXP/.OBJ) | ~60+ |
| Batch scripts (.BAT) | 10 |
| COBOL files (.CBL/.WKS/.SS/.SRN) | 4 |
| Documentation | ~10 |
| Data exports (.TXT) | ~7 |
| Configuration | ~4 |
| Archives | ~6 |
| Libraries | ~8 |
| Unknown/Other | ~15+ |
| **Total** | **~635 entries** |
