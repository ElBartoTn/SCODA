*:*********************************************************************
*:
*:      Programme: STC03.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     11:48
*:
*:     Appel‚ par: AUTOR.PRG                     
*:
*:        Appelle: DATE()         (function  in ?)
*:               : SPACE()        (function  in ?)
*:               : CHR()          (function  in ?)
*:               : REPLICATE()    (function  in ?)
*:               : TIME()         (function  in ?)
*:               : INKEY()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : MSMVTS.PRG
*:               : MSMVTM.PRG
*:               : MSMVTC.PRG
*:               : BONLI.PRG
*:               : REEDF.PRG
*:               : PAYEM.PRG
*:               : AVOIR.PRG
*:               : AVANCE.PRG
*:               : EDIFIMP.PRG
*:               : CONRELE.PRG
*:               : RELEVE.PRG
*:               : EDBLCL.PRG
*:               : CTFIMP.PRG
*:               : CONFIMP.PRG
*:               : HELP3.PRG
*:               : EDMVTT.PRG
*:               : MSMVTT.PRG
*:
*:   Document‚ le: 04/09/93 at 16:51               FoxDoc  version 1.0
*:*********************************************************************
***gram.: stc04.prg
set date fren
do while .t.
   do color with "F"
   clear
   do color with "Y"
   set talk off
   today=date()
   @ 1,9 to 3,69
   @ 4,1 to 23,77 double
   @ 8,18 to 15,62 double
   do color with "F"
   @ 2,18 say "  TENUE  DES  BONS DE LIVRAISONS   "
   @ 0,0 say  nomst
   do color with "J"
   @ 10,25  say "[A].  Saisie des Bons de Livraison."
   @ 11,25 say  "[B].  Chiffre D'Affaires des   BL."
*   @ 12,25 say  "[C].  Relev‚ Client      des   BL."
   @ 12,25 say  "[C].  Relev‚ Client Factures & BL."
   @ 13,25 say  "[D].  R E E D I T I O N    DES BL."

   do color with "F"
   @ 18,49 say "DATE           HEURE"
   @ 19,47 say today
   @ 19,63 say time()
   @ 22,16 say "Û Entrez votre choix (A - B, ou X pour quitter) [ ] Û"
   i=0
   do while i=0
      i=inkey()
      @ 19,63 say time()
      @ 22,65 say ""
      if upper(chr(i))$"ABCDX"
         exit
      endif
      i=0
   enddo
   
   do case
      
      
   case chr(i) $ "Xx"
      return
      
   case chr(i) $ "Aa"
      do bonlip

   case chr(i) $ "Cc"
      do conreleg

   case chr(i) $ "Dd"
      do reedbl

**********************************
   case chr(i) $ "bB"
      clear
      rp=space(1)
      do color with "F"
      @1,0
      @24,0
      @ 1,0 say "  C H I F F R E    D ' A F F A I R E S  D E S  BL.  "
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
         do mschifaP
      else
         do totvaP
      endif


*********************************

   case chr(i) $ "Bb"
      do msmvtm
   case chr(i) $ "Cc"
      do msmvtc
   case chr(i) $ "Dd"
      do  bonli
   case chr(i) $ "eE"
      do reedfj
   case chr(i) $ "nN"
      do reedf
   case chr(i) $ "fF"
      do payem
   case chr(i) $ "Gg"
      *        DO AVANCE
      do avoir
   case chr(i) $ "Oo"
      do avance
   case chr(i) $ "hH"
      do edifimp
   case chr(i) $ "Ii"
      do color with "F"
      clear
      rp=space(1)
      @1,0
      @24,0
      do color with "I"
      @ 1,8 say " CONSULTATION   DES   RELEVES  CLIENTS  "
      @0,0
      do color with "J"
      @0,0 say nomst
      @0,63 say "Gestion De Stock"
      do color with "F"
      @3,0 to 22,79 double
      @ 10,20 say 'Ecran  Imprimante  (E/I) '
      @ 10,45 get rp
      read
      @ 10,45 say rp
      if upper(rp) # 'E' .and. upper(rp) # 'I'
         loop
      endif
      if upper(rp) = 'E'
         do conrele
      else
         do releve
      endif
   case chr(i) $ "Jj"
      do edblcl
   case chr(i) $ "kK"
      do color with "F"
      clear
      rp=space(1)
      @1,0
      @24,0
      do color with "I"
      @ 1,8 say " CONSULTATION   DES   FACTURES   IMPAYEES "
      @0,0
      do color with "J"
      @0,0 say nomst
      @0,63 say "Gestion De Stock"
      @3,0 to 22,79 double
      @ 10,20 say 'Totale  Partielle (T/P) '
      @ 10,45 get rp
      read
      @ 10,45 say rp
      if upper(rp) # 'T' .and. upper(rp) # 'P'
         loop
      endif
      if upper(rp) = 'T'

         do ctfimp
      else
         do confimp
      endif
   case chr(i) $ "lL"
      do reedav
   case chr(i) $ "Mm"
      do color with "F"
      clear
      rp=space(1)

      @1,0
      @24,0
      do color with "I"
      @ 2,10 say " C O N S U L T A T I O N    D E S   B O N    D' A P P R O S "
      @0,0 say nomst
      @0,62 say "Gestion De Stock"
      do color with "J"
      @3,0 to 22,79 double
      @ 10,18 say 'Total / Fournisseur (T/F)  Autre touche pour quiter'
      rp = ' '
      @ 10,70 get rp
      read
      @ 10,70 say rp
      if upper(rp) # 'T' .and. upper(rp) # 'F'
         loop
      endif
      if upper(rp) = 'F'
         wcodf = '         '
         @ 10,70 get wcodf
         read
         @ 10,70 say wcodf
         if wcodf # '         '
            ****          DO msmvtF
         endif
      else
         @ 10,18 say 'Ecran Imprimante (E/I)  Autre touche pour quiter'
         rp = ' '
         @ 10,70 get rp
         read
         @ 10,70 say rp
         if upper(rp) # 'E' .and. upper(rp) # 'I'
            loop
         endif
         if upper(rp) = 'I'
            do edmvtt
         else
            do msmvtt
         endif
      endif
      
   case chr(i) $ "nN"
      do reedf
      *     CASE CHR(i) $ "Pp"
      *        DO REEDAV
   endcase
enddo

close data
return
**
*
*: EOF: STC04.PRG
