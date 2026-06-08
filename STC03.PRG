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
***gram.: stc03.prg
set date fren
do while .t.
   do color with "F"
   clear
   do color with "Y"
   set talk off
   today=date()
   @ 1,9 to 3,69
   @ 4,1 to 23,77 double
   @ 6,3 to 12,37
   @ 5,4 to 7,20 double
   @ 6,5 say space(15)
   @ 6,41 to 14,75
   @ 5,42 to 7,59 double
   @ 6,43 say space(16)
   @ 14,3 to 21,37
   @ 13,4 to 15,20 double
   @ 14,5 say space(15)
   @ 15,41 to 21,75
   @ 14,42 to 16,59 double
   @ 15,43 say space(16)
   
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
   @ 13,76 say chr(177)
  * @ 13,60 say replicate(chr(177),17)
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
   @ 13,21 say replicate(chr(177),20)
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
   @ 2,12 say "      T E N U E  D E S  M O U V E M E N T S  2018  "
   @ 6,5 say " A P P R O S   "
   @ 6,44 say "FACTURATION"
   @ 14,5 say " E D I T I O N "
   @ 15,44 say " MODIFICATION "
   do color with "J"
   @ 8,9 say "[A].  Tenue des Bons d'appro"
   @ 9,9 say "[B].  Modification de Bons  "
   @ 10,9 say "[C].  Consultation des Bons"
   @ 11,9 say "[M].  Consul. Total des Bons"
   @ 8,47 say "[D].  Gestion des Ventes   "
   @ 9,47 say "[E].  Edition des Factures "
   @ 10,47 say "[F].  Paiement Des Factures"
   @ 11,47 say "[G].  Facture Avoir        "
   @ 12,47 say "[O].  Avances clients 	"
   @ 13,47 say "[P].  Bon de Livraison   "
   @ 17,47 say "[T].  Modification Facture  "
   @ 16,9 say "[H].  Facture Impayees    "
   @ 17,9 say "[I].  Releve Client        "
   @ 18,9 say "[J].  Balance Client       "
   @ 19,9 say "[K].  Consulta. Des Impayees"
   @ 20,9 say "[N].  Reedition Des Factures"
   @ 21,9 say "[L].  Reedition Des Avoirs  "
   do color with "F"
   @ 19,49 say "DATE           HEURE"
   @ 20,47 say today
   @ 20,63 say time()
   @ 22,16 say "Û Entrez votre choix (A - P, ou X pour quitter) [ ] Û"
   i=0
   do while i=0
      i=inkey()
      @ 20,63 say time()
      @ 22,65 say ""
      if upper(chr(i))$"ABCDEKFGJHILMNXOPT"
         exit
      endif
      i=0
   enddo
   
   do case
      
      
   case chr(i) $ "Xx"
      return
      
   case chr(i) $ "Aa"
      do msmvts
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
   case chr(i) $ "Pp"
      do stc04
   case chr(i) $ "Tt"
   ****  do modbonli
   ****  do modFUK
   DO MODFACT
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
*: EOF: STC03.PRG
