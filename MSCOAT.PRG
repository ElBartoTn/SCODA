*:*********************************************************************
*:
*:      Programme: MSCOAT.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     10:26
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : SUBSTR()       (function  in ?)
*:               : MSEDAR.PRG
*:
*:        Utilise: MSFART.DBF     
*:               : FWORK.DBF      
*:
*:          Index: MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:54               FoxDoc  version 1.0
*:*********************************************************************
*******
do color with "J"
clea
set talk off
set date french
set score off
sele 1
use msfart index msfart
sele 2
use fwork
zap
sele 1
znumart=space(6)
znuma=space(8)
zqtestk =0
qte =0
prr=0
zprrev=0
c=0
s=0
lcodef1=space(9)
lfam=space(7)
@1,0
@24,0
@ 2,15 say "C O N S U L T A T I O N   D E S  A R T I C L E S "
@0,0
@0,0 say nomst
@0,64 say "Gestion De Stock"
@3,0 to 22,79 double
@11,22 to 13,60
@9,20 to 15,62
repe = ' '
   store .t. to nn
   do while nn
      b=" "
      @ 12,24 say 'Imprimante / Ecran   [I/E] :  ' get b
      read
      if upper(b)#'I' .and. upper(b)#'E'
         loop
      endif
      store .f. to nn
   enddo
   
   @ 9,20 say '                                                  '
   @10,20 say '                                                  '
   @11,20 say '                                                  '
   @12,20 say '                                                  '
   @13,20 say '                                                  '
   @14,20 say '                                                  '
   @15,20 say '                                                  '
   @8,18 to 16,65 double
   store .t. to car
   do while car
      @ 10,20 say " Consultation  Par Fournisseur         :[1]"
      *****@ 11,20 SAY " Consultation  Par Famille             :[2]"
      @ 11,20 say " Consultation  Totale                  :[2]"
      @ 12,20 say " Retour Au Menu                        :[3]"
      @ 13,59 say "[ ]"
      @ 13,20 say "                   Faites Votre Choix  :" get c pict "@Z 9"
      read
      if c#1 .and. c#2 .and. c#3
         loop
      endif
      store .f.to car
   enddo
   if c=1
      @ 18,20 say "Donnez Le Code Du Fournisseur :"
      @ 18,51 get lcodef1
      read
      @ 18,51 say lcodef1
      set filter to lcodef1=codef1
      if lcodef1#codef1
         skip
      endif
   endif
   
   *IF C=2
   *@ 18,20 SAY "Donnez Le Nom De Famille :"
   *@ 18,46 GET LFAM
   *READ
   *@ 18,46 SAY LFAM
   *SET FILTER TO LFAM=FAMI
   * if lfam # fami
   *	skip
   * endif
   *
   *ENDIF
   if c=3
      close data
      return
   endif
   zz=0
   l = 6
   zwv = 0
   rep1 = space (1)
   if upper(b)='E'
      clear
      @1,0
      @24,0
      @ 2,15 say " C O N S U L T A T I O N     D E S       A R T I C L E S"
      @0,0
      @0,0 say nomst
      @0,63 say "Gestion DU Stock"
      @3,17 to 21,17
      @3,33 to 21,33
      @3,42 to 21,42
      @3,50 to 21,50
      @3,64 to 21,64
      @3,75 to 21,75
      @5,1 to 5,78
      @3,0 to 21,79 double
      @3,17 say "Ñ"
      @3,33 say "Ñ"
      @3,42 say "Ñ"
      @3,50 say "Ñ"
      @3,64 say "Ñ"
      @3,75 say "Ñ"
      @21,17 say "Ï"
      @21,33 say "Ï"
      @21,42 say "Ï"
      @21,50 say "Ï"
      @21,64 say "Ï"
      @21,75 say "Ï"
      @5,17 say "Å"
      @5,33 say "Å"
      @5,42 say "Å"
      @5,50 say "Å"
      @5,64 say "Å"
      @5,75 say "Å"
      store .t. to sbouc
      do while sbouc
         rep = space (1)
         if c=1
            @23,50 say "Code Fournisseur :"
            @23,69 say lcodef1
         endif
         **IF C=2
         **   @23,53 SAY "Nom De Famille :"
         **   @23,71 SAY LFAM
         **ENDIF
         @ 04,02 say '  REFERENCE'
         @ 04,19 say 'DESIGNATION'
         @ 04,34 say 'NUM. ACH'
         @ 04,43 say 'QTE.STK'
         @ 04,51 say 'PRIX REVIENT'
         @ 04,65 say 'PRIX VENTE'
         @ 04,76 say 'TVA'
         
         do while .not. eof()
	    do color with "F"
            zz=zz+1
            @ 23,2 say zz
            @ l,01 say numart
            @ l,18 say substr(desig,1,14)
            @ l,34 say numa
            replace qtestk with 0
            @ l,43 say qtestk pict '999 999'
            @ l,54 say prrev pict '@z 9 999,999'
            **	WVAL = PRREV
            **	WVAL = WVAL * QTESTK
            **	ZWV = ZWV + WVAL
            **	@ L,65 SAY WVAL pict '@z 9 999 999,999'
            @ l,65 say prven pict '@z 9 999,999'
            @ l,77 say ctva pict '@z 9'
            znumart =  numart
            zqtestk = qtestk
            zprrev = prrev
            zprven = prven
            zctva = ctva
            znuma = numa
            sele 2
            *append blank
            *replace wnumart with znumart
            *replace wqtestk with zqtestk
            *replace wprrev with zprrev
            *replace wprven with zprven
            *replace wctva with zctva
            *replace wnuma with znuma
            sele 1
            skip
            if l = 20
               l=6
               *sele 2
               *go top
               *do while .not. eof()
               *qte=wqtestk
               *num=wnumart
               *prr=wprrev
               *prv=wprven
               *tva=wctva
               *lnuma=wnuma
               *	@ L,34 get lnuma
               *	read
               *	@ L,34 SAY lnuma
               *	@ L,43 get QTE pict '999 999'
               *	read
               *	@ L,43 SAY QTE pict '999 999'
               *	@ L,54 get PRR pict '@z 9 999,999'
               *	read
               *	@ L,54 SAY PRR pict '@z 9 999,999'
               *	@ L,65 get PRV pict '@z 9 999,999'
               *	read
               *	@ L,65 SAY PRV pict '@z 9 999,999'
               *	@ L,77 get tva pict '@z 9' RANGE 0,2
               *	read
               *	@ L,77 SAY tva pict '@z 9'
               
               *      replace wqtestk with qte
               *      replace wprrev with prr
               *      replace wprven with prv
               *      replace wnuma with lnuma
               *      replace wctva with tva
               *sele 1
               *seek num
               *       replace qtestk with qte
               *       replace prrev with prr
               *       replace prven with prv
               *       replace numa with lnuma
               *       replace ctva with tva
               *sele 2
               *
               *	l=l+1
               *
               *if eof()
               *  exit
               *endif
               
               *	skip
               *enddo
               *zap
               *sele 1
               rep = ' '
               do while .not.  rep$"OoNn"
                  @ 24,0
                  @ 24,10 say 'Voulez-vous  Continuer la Consultation  [O/N] :' get rep pict "!"
                  read
               enddo
               set colo to w
               if rep = 'N'
                  s=1
                  exit
               endif
               l=20
               do while l>6
                  @ l,01 say '                '
                  @ l,18 say space(14)
                  @ l,34 say '       '
                  @ l,43 say '       '
                  @ l,54 say '         '
                  @ l,65 say '         '
                  @ l,77 say '  '
                  l=l-1
               enddo
               l=5
            endif
            l=l+1
         enddo
         if s=1
            exit
         endif
         
         l=6
         *sele 2
         *go top
         *do while .not. eof()
         *qte=wqtestk
         *num=wnumart
         *prr=wprrev
         *prv=wprven
         *tva=wctva
         *lnuma=wnuma
         
         *	@ L,34 get lnuma
         *	read
         *	@ L,34 SAY lnuma
         *	@ L,43 get QTE pict '999 999'
         *	read
         *	@ L,43 SAY QTE pict '999 999'
         *	@ L,54 get PRR pict '@z 9 999,999'
         *	read
         *	@ L,54 SAY PRR pict '@z 9 999,999'
         *	@ L,65 get PRV pict '@z 9 999,999'
         *	read
         *	@ L,65 SAY PRV pict '@z 9 999,999'
         *	@ L,77 get TVA pict '@z 9' RANGE 0,2
         *	read
         *	@ L,77 SAY TVA pict '@z 9'
         
         *      replace wqtestk with qte
         *      replace wprrev with prr
         *      replace wprven with prv
         *      replace wnuma with lnuma
         *      replace wctva with tva
         *sele 1
         *seek num
         *       replace qtestk with qte
         *       replace prrev with prr
         *       replace prven with prv
         *       replace numa with lnuma
         *       replace ctva with tva
         *sele 2
         *
         *	l=l+1
         *
         *if eof()
         *  zap
         *  exit
         *endif
         
         *	skip
         *enddo
         *zap
         sele 1
         @ 24,0
         @ 24,5 say 'Fin fichier tapez (ENTER)  '
         @23,0
         **	@ 23,42 SAY 'TOT. DE LA VALEUR'
         **	@ 23,64 SAY ZWV pict '@z 99 999 999,999'
         @ 24,36 get rep1
         read
         *ELSE
         *DO MSEDAR
         *EXIT
         *ENDIF
         store .f. to sbouc
      enddo
      
   else
      do msedar
   endif
   set filter to
   close data
   return
   ****
   ***
   **
   *
*: EOF: MSCOAT.PRG
