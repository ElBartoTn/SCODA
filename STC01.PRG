*:*********************************************************************
*:
*:      Programme: STC01.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     12:40
*:
*:     Appel‚ par: AUTOR.PRG                     
*:
*:        Appelle: COLOR          (procedure in PROCS.PRG)
*:               : DATE()         (function  in ?)
*:               : SPACE()        (function  in ?)
*:               : CHR()          (function  in ?)
*:               : REPLICATE()    (function  in ?)
*:               : TIME()         (function  in ?)
*:               : INKEY()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : MSCRAS.PRG
*:               : MSSUAS.PRG
*:               : MSCOAS.PRG
*:               : MSCRCL.PRG
*:               : MSSUCL.PRG
*:               : MSCOCL.PRG
*:               : MSCRFR.PRG
*:               : MSMOFR.PRG
*:               : MSSUFR.PRG
*:               : MSCOFR.PRG
*:               : MSCOAT.PRG
*:
*:   Document‚ le: 04/09/93 at 16:51               FoxDoc  version 1.0
*:*********************************************************************
**Program.: stc01.PRG
set date fren
do while .t.
   do color with "F"
   *   set color to w/b
   clear
   set talk off
   today=date()
   do color with "B"
   *   set color to g
   @ 1,9 to 3,69
   @ 4,1 to 23,77 double
   @ 6,3 to 12,37
   @ 5,4 to 7,20 double
   @ 6,5 say space(15)
   @ 6,41 to 12,75
   @ 5,42 to 7,59 double
   @ 6,43 say space(16)
   @ 14,3 to 21,37
   @ 13,4 to 15,20 double
   @ 14,5 say space(15)
   @ 14,41 to 21,75
   @ 13,42 to 15,59 double
   @ 14,43 say space(16)
   @ 5,2 say chr(177)+chr(177)
   @ 6,2 say chr(177)
   @ 7,2 say chr(177)
   @ 8,2 say chr(177)
   @ 9,2 say chr(177)
   @ 10,2 say chr(177)
   @ 11,2 say chr(177)
   @ 12,2 say chr(177)
   @ 13,2 say chr(177)+chr(177)
   @ 14,2 say chr(177)
   @ 15,2 say chr(177)
   @ 16,2 say chr(177)
   @ 17,2 say chr(177)
   @ 18,2 say chr(177)
   @ 19,2 say chr(177)
   @ 20,2 say chr(177)
   @ 21,2 say chr(177)
   @ 22,2 say replicate(chr(177),75)
   @ 21,76 say chr(177)
   @ 20,76 say chr(177)
   @ 19,76 say chr(177)
   @ 18,76 say chr(177)
   @ 17,76 say chr(177)
   @ 16,76 say chr(177)
   @ 15,76 say chr(177)
   @ 14,76 say chr(177)
   @ 13,60 say replicate(chr(177),17)
   @ 12,76 say chr(177)
   @ 11,76 say chr(177)
   @ 10,76 say chr(177)
   @ 9,76 say chr(177)
   @ 8,76 say chr(177)
   @ 7,76 say chr(177)
   @ 6,76 say chr(177)
   @ 5,60 say replicate(chr(177),17)
   @ 5,21 say replicate(chr(177),21)
   @ 6,38 say replicate(chr(177),3)
   @ 7,38 say replicate(chr(177),3)
   @ 8,38 say replicate(chr(177),3)
   @ 9,38 say replicate(chr(177),3)
   @ 10,38 say replicate(chr(177),3)
   @ 11,38 say replicate(chr(177),3)
   @ 12,38 say replicate(chr(177),3)
   @ 13,21 say replicate(chr(177),21)
   @ 14,38 say replicate(chr(177),3)
   @ 15,38 say replicate(chr(177),3)
   @ 16,38 say replicate(chr(177),3)
   @ 17,38 say replicate(chr(177),3)
   @ 18,38 say replicate(chr(177),3)
   @ 19,38 say replicate(chr(177),3)
   @ 20,38 say replicate(chr(177),3)
   @ 21,38 say replicate(chr(177),3)
   do color with "F"
   @ 0,0 say  nomst
   @ 2,12 say "      M E N U    D E S   M I S E   A   J O U R        "
   @ 6,5 say " A R T I C L E "
   @ 6,44 say " C L I E N T S "
   @ 14,5 say " FOURNISSEURS "
   @ 14,44 say " DATE/TIME "
   do color with "J"
   @ 8,9 say "[A].  Tenue des articles"
   @ 9,9 say "[B].  Suppression d'article"
   @ 10,9 say "[C].  Consultation d'article"
   @ 11,9 say "[L].  Consultation total    "
   @ 8,47 say "[D].  Tenue des Clients   "
   @ 09,47 say "[E].  Suppression Client   "
   @ 10,47 say "[F].  Consultation Client   "
   @ 16,9 say "[G].  Tenue des fournisseurs"
   @ 17,9 say "[H].  Modification fourniss"
   @ 18,9 say "[I].  Suppression fourniss"
   @ 19,9 say "[J].  Consultation fourniss"
   * 16,47 SAY "[K].  Guide d'utilisation"
   @ 18,49 say "DATE           HEURE"
   @ 19,47 say today
   @ 19,63 say time()
   do color with "F"
   @ 22,16 say "Û Entrez votre choix (A - L, ou X pour quitter) [ ] Û"
   i=0
   do while i=0
      i=inkey()
      @ 19,63 say time()
      @ 22,65 say ""
      if upper(chr(i))$"ABCDEFGHHIJKLX"
         exit
      endif
      i=0
   enddo
   do case
   case chr(i) $ "Xx"
      return
   case chr(i) $ "Aa"
      do mscras
   case chr(i) $ "Bb"
      do mssuas
   case chr(i) $ "Cc"
      do mscoas
   case chr(i) $ "Dd"
      do mscrcl
   case chr(i) $ "Ee"
      do mssucl
   case chr(i) $ "Ff"
      do mscocl
   case chr(i) $ "Gg"
      do mscrfr
   case chr(i) $ "Hh"
      do msmofr
   case chr(i) $ "Ii"
      do mssufr
   case chr(i) $ "Jj"
      do mscofr
   case chr(i) $ "Ll"
      do mscoat
      *      CASE CHR(i) $ "Kk"
      *         DO HELP2
   endcase
enddo
close data
return
**
*
*: EOF: STC01.PRG
