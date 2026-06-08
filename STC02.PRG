*:*********************************************************************
*:
*:      Programme: STC02.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 12/11/91      0:09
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
*:               : MSEDST.PRG
*:               : MSEDSTM.PRG
*:               : MSMVA.PRG
*:               : MSMVJ.PRG
*:               : MSEDCL.PRG
*:               : MSEDFN.PRG
*:               : GCEDBA.PRG
*:               : MSCON1.PRG
*:               : GCEDF.PRG
*:               : GCCONF.PRG
*:               : MSCON3.PRG
*:               : HELP2.PRG
*:
*:   Document‚ le: 04/09/93 at 16:51               FoxDoc  version 1.0
*:*********************************************************************

* Program.: CPT02.PRG
set date fren
do while .t.
   do color with "F"
   clear
   do color with "X"
   set talk off
   today=date()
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
   @ 0,0 say nomst
   @ 2,12 say " C O N S U L T A T I O N S     &      E D I T I O N S  "
   @ 6,5 say " E D I T I O N "
   @ 6,44 say " E D I T I O N "
   @ 14,5 say " CONSULTATION "
   @ 14,44 say "INFORMATION"
   do color with "J"
   @ 8,9 say "[A].  Etat du stock actuel"
   @ 9,9 say "[B].  Etat du stock alerte"
   @ 10,9 say "[C].  Etat des Mvts/article"
   @ 11,9 say "[K].  Etat d'un bon d'achat"
   @ 8,47 say "[D]. Etat des Mvts/periode"
   @ 9,47 say "[E]. Etat des fiches clients"
   @ 10,47 say "[F]. Etat des fiches fourni"
   @ 16,9 SAY "[G].  Des mouvements/jour "
   @ 16,9 say "[G].  Des mouvements/periode"
   @ 18,9 SAY "[I].  Des mouvements/mois   "
   @ 17,9 say "[H].  Des mouvements/article"
   @ 18,9 say "[I].  Des factures "
   @ 16,47 say "[J].  Guide d'utilisation"
   @ 18,49 say "DATE           HEURE"
   @ 19,47 say today
   @ 19,63 say time()
   do color with "F"
   @ 22,16 say "Û Entrez votre choix (A - J, ou X pour quitter) [ ] Û"
   set color to w
   i=0
   do while i=0
      i=inkey()
      @ 19,63 say time()
      @ 22,65 say ""
      if upper(chr(i))$"ABCDEFGHIJKX"
         exit
      endif
      i=0
   enddo
   
   do case
      
      
   case chr(i) $ "Xx"
      return
      
   case chr(i) $ "Aa"
      do msedst
   case chr(i) $ "Bb"
      do msedstm
   case chr(i) $ "Cc"
      do msmva
   case chr(i) $ "Dd"
      do msmvj
   case chr(i) $ "Ee"
      do msedcl
   case chr(i) $ "Ff"
      do msedfn
   case chr(i) $ "Kk"
      do gcedba
   case chr(i) $ "Gg"
      do mscon1
   case chr(i) $ "Ii"
      do color with "F"
      clear
      rp=space(1)
      @1,0
      @24,0
      @ 1,0 say "   C O N S U L T A T I O N   D E S  F A C T U R E S "
      @0,0
      @0,0 say nomst
      @0,63 say "Gestion De Stock"
      do color with "J"
      @3,0 to 22,79 double
      @ 10,20 say 'Ecran Imprimante (E/I) '
      @ 10,45 get rp
      read
      @ 10,45 say rp
      if upper(rp) # 'E' .and. upper(rp) # 'I'
         loop
      endif
      if upper(rp) = 'I'
         do gcedf
      else
         do gcconf
      endif
   case chr(i) $ "Hh"
      do mscon3
   case chr(i) $ "Jj"
      do help2
      
   endcase
enddo
close data
return
**
*
*: EOF: STC02.PRG
