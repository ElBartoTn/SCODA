*:*********************************************************************
*:
*:      Programme: AUTOR.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     12:48
*:
*:        Appelle: DATE()         (function  in ?)
*:               : MESSAGE        (procedure in PROCS.PRG)
*:               : COLOR          (procedure in PROCS.PRG)
*:               : TIME()         (function  in ?)
*:               : INKEY()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : CHR()          (function  in ?)
*:               : STC01.PRG
*:               : STC03.PRG
*:               : STC02.PRG
*:               : ETLNTX.PRG
*:               : FICHIER.PRG
*:               : MSW.PRG
*:               : SPACE()        (function  in ?)
*:               : MSCHIFA.PRG
*:               : TOTVA.PRG
*:
*:   Document‚ le: 04/09/93 at 16:50               FoxDoc  version 1.0
*:*********************************************************************
****** menustc.prg  *****
set date fren
clear
do while .t.
   set talk off
   set safety off
   set score  off
   set century on
   nomst=' STE SCODA  '
   set procedure to procs
   today=date()
   ***********************************************
   do color with "F"
   clear
   do color with "X"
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
   do color with "J"
   @24,0
   @24,5 say " Computer Logic serti (TM). V1.2000 - T‚l : 22 565656 - 891.970 "
   do color with "F"
   today=date()
   @ 0,0 say  nomst
   @ 2,16 say "2009  G E S T I O N   C O M M E R C I A L E  2009 "
   
   @ 6,6 say "   TENUE     "
   @ 6,44 say " MOUVEMENTS   "
   @ 14,6 say " DIVERS      "
   @ 14,44 say " INFORMATION  "
   *   set color to g
   do color with "J"
   @ 8,7 say "[A].   Des articles      "
   @ 9,7 say "       Des fiches clients"
   @ 10,7 say "       Des fiches fournis"
   @ 11,7 say "[I].   Demande de prix   "
   @ 8,45 say "[B].  Bons d'appros        "
   @ 9,45 say "      Bons de Livraisons   "
   @ 10,45 say "      Factures             "
   @ 11,45 say "      Avoirs               "
   @ 16,7 say "[C].   Editions ...         "
   @ 17,7 say "       Consultations ...    "
   @ 18,7 say "[F].   Indexsation  fichiers"
   @ 19,7 say "                            "
   @ 20,7 say "[J].   Chiffre d'Affaires   "
   @ 16,45 say "[D]. Sauvegarde & Archives ."
   *  @ 17,45 say "[E].   Guide d'utilisation"
   @ 18,49 say "Date           Heure"
   @ 19,47 say today
   @ 19,63 say time()
   do color with "F"
   *   set color to /w
   @ 22,14 say "Û Entrez votre choix (A - J, ou X pour quitter) [ ]Û"
   *   set color to w
   
   ***********************************************
   i=0
   do while i=0
      i=inkey()
      @ 19,63 say time()
      @ 22,63 say ""
      if upper(chr(i))$"ABCDEFGIJPX"
         exit
      endif
      i=0
   enddo
   
   do case
      
      
   case chr(i) $ "Xx"
      return
      
   case chr(i) $ "Aa"
      do stc01

   case chr(i) $ "Pp"
      do bonlipro

      
   case chr(i) $ "Bb"
      do stc03
      
   case chr(i) $ "Cc"
      do stc02
   case chr(i) $ "Dd"
      clear
      r=" "
      @ 5,10 to 15,60 double
      @ 7,15 say "PHASE DE SAUVEGARDDE          "
      @ 9,15 say "MONTER LA DISQUETTE No 1 DU JOUR :"
      @ 9,50 say date()
      @ 11,15 say "SI VOUS ETES PRET TAPER  (O/N)  : " get r
      read
      if upper(r) = "O"
         run backup *.* a:
         @ 22,10 say "SAUVEGARDE TERMINEE TAPER UNE TOUCHE POUR REVENIR AU MENU" get r
         read
      endif
      
      * case chr(i) $ "Ee"
      *    do help1
   case chr(i) $ "fF"
      do etlntx
      *    CASE CHR(i) $ "fF"
      *           DO FACT
      *    CASE CHR(i) $ "gG"
      *           DO REEDF
*  case chr(i) $ "gG"
*     do fichier
   case chr(i) $ "iI"
      do msw
   case chr(i) $ "Jj"
      clear
      rp=space(1)
      do color with "F"
      @1,0
      @24,0
      @ 1,0 say "       C H I F F R E    D ' A F F A I R E S    "
      *      set colo to w
      *      set colo to gr/g
      @0,0
      @0,0 say nomst
      @0,63 say "Gestion De Stock"
      *      set colo to g
      @3,0 to 22,79 double
      @ 10,20 say 'Ecran Imprimante (E/I) '
      @ 10,45 get rp
      read
      @ 10,45 say rp
      if upper(rp) # 'E' .and. upper(rp) # 'I'
         loop
      endif
      if upper(rp) = 'I'
         do mschifa
      else
         do totva
      endif
      
   endcase
enddo
clos data
return
****
**
*: EOF: AUTOR.PRG
