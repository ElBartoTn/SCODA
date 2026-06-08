*:*********************************************************************
*:
*:      Programme: MSMVTS.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 08/09/91     16:53
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : SUBSTR()       (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFMVT.DBF     
*:               : MSFART.DBF     
*:
*:          Index: MSFMVT1.IDX
*:               : MSFMVT.IDX
*:               : MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:54               FoxDoc  version 1.0
*:*********************************************************************
* Indentation du programme effectu‚e le  1/ 1/1980
*****  MSMVTS.PRG  ****
set talk off
set score off
set date french
l = 7
ljj = 0
lmm = 0
laa = 0
zz=1
k=0
lgn=0
zrep=" "
lnumart = space(16)
lnuma9 = space(16)
lnumb = space(8)
lnumf = space(8)
lqte = 0
wprrev = 0
wprven = 0
lcodp='E'
lval = 0
lvalt = 0
lval1 = 0
lvalt1 = 0
do color with "F"
clear
*************************************************
**********           GRILLE         *************
@1,0 say space(80)
@24,0 say space(80)
do color with "I"
@ 2,21 say " SAISIE  DES  BONS  D'APPROS "
@0,0 say space(80)
@0,0 say nomst
@0,63 say " Gestion DU Stock "
do color with "J"
@4,0 to 22,79 double
*************************************************
**********  SAISIE  DE  LA  GRILLE   ************
@ 3,2 say 'date/entree :'
@ 3,17 say '/'
@ 3,20 say '/'
@ 3,31 say 'No FACTURE : '
@ 3,55 say 'No BON ACHAT : '
store .t. to sbouc
store .t. to lec
do color with "B"
@ 05,02 say 'Lg     Ref.Art    '
@ 05,4 say '³'
@ 05,21 say '³'
@ 05,25 say 'Designation  ³Qte stk'
@ 05,46 say '³'
@ 05,47 say 'Quantite'
@ 05,55 say '³'
@ 05,56 say 'Prix R.U. '
@ 05,66 say '³'
@ 05,70 say 'Prix V.U.'
@ 23,52 say 'TOTAL Prix V : '
@ 23,15 say 'TOTAL Prix R : '
@6,1 to 6, 78
@ 06,4 say  'Å'
@ 06,21 say  'Å'
@ 06,38 say 'Å'
@ 06,46 say 'Å'
@ 06,55 say  'Å'
@ 06,66 say   'Å'

@ 04,4 say  'Ñ'
@ 04,21 say  'Ñ'
@ 04,38 say  'Ñ'
@ 04,46 say 'Ñ'
@ 04,55 say  'Ñ'
@ 04,66 say   'Ñ'
@6,0 say "Ç"
@6,79 say   "¶"
l=7
do while l< 22
   @l,4 say "³"
   @l,21 say "³"
   @l,38 say "³"
   @l,46 say "³"
   @l,55 say "³"
   @l,66 say "³"
   l=l+1
enddo
@22,4 say "Ï"
@22,21 say "Ï"
@22,38 say "Ï"
@22,46 say "Ï"
@22,55 say "Ï"
@22,66 say "Ï"
rep=" "
do while .t.
   do color with "F"
   @ 3,15 get ljj picture '@z 99'
   read
   if ljj = 0
      close data
      return
   endif
   if ljj<0 .or. ljj >31
      loop
   endif
   exit
enddo
@ 3,15 say ljj picture '@z 99'
@ 3,17 say '/'
@ 3,18 get lmm picture '@z 99' range 1,12
read
@ 3,18 say lmm picture '@z 99'
@ 3,20 say '/'
@ 3,21 get laa picture '@z 99'
read
@ 3,21 say laa picture '@z 99'
@ 3,44 get lnumf
read
@ 3,44 say lnumf
store .t. to num
do while num
   use msfmvt index msfmvt1,msfmvt
   do color with "F"
   @ 3,70 get lnumb
   read
   @ 3,70 say lnumb
   seek lnumb
   if lnumb = '        '
      loop
   endif
   if  .not. eof()
      @24,0
      b = ' '
      do color with "R"
      @ 24,30 say "No.  Bon  EXISTE deja !!! " get b
      read
      do color with "F"
      @24,0
      lnumb ='        '
      @3,70 say space(8)
      loop
   endif
   use
   store .f. to num
enddo
lcode=" "
l=7
store .t. to sbouc
do while sbouc
   store .t. to lec
   do while lec
      do color with "F"
      use msfart index msfart
      lgn=lgn+1
      if l = 22
         do while  l > 6
            @ l,02 say '  '
            @ l,05 say '                '
            @ l,22 say '                '
            @ l,39 say '       '
            @ l,47 say '       '
            @ l,56 say '          '
            @ l,67 say '           '
            l=l-1
         enddo
         **LGN = 1
         l=7
      endif
      
      @ l,02 say lgn pict '@Z 99'
      @ l,05 get lnumart
      read
      @ l,05 say lnumart
      if lnumart = '                '
         @24,0
         b = ' '
         do while .not. b$"OoNn"
            @ 24,30 say "Voulez-vous Continuer La Saisie  (O/N)  :  " get b pict "!"
            read
            @24,0
         enddo
         set colo to w
         if upper(b)="O"
            lgn=lgn-1
            loop
         endif
         
         store .f. to lec
         store .f. to sbouc
         k=1
         exit
      endif
      seek lnumart
      if eof()
         @24,0
	 b = ' '
	 do color with "R"
         @ 24,30 say "ARTICLE N 'EXISTE PAS !!! " get b
	 read
	 do color with "F"
         @24,0
         set colo to
         lnumart ='                '
         lgn=lgn-1
         @l,5 say space(16)
         loop
      endif
      lnuma9 = lnumart
      ldesig = desig
      lstocmin = stocmin
      lqtestk = qtestk
      lcodef1 = codef1
      if zrep # "C"
         lprrev = prrev
         lprven = prven
      endif
      @ l,22 say substr(ldesig,1,16)
      @ l,39 say lqtestk pict '@Z 999 999'
      store .t. to nar
      do while nar
         @ l,47 get lqte pict '@z 999 999'
         read
         @ l,47 say lqte pict '@z 999 999'
         if lqte<=0
            loop
         endif
         store .f. to nar
      enddo
      @ l,56 get lprrev pict '@z 99 999,999'
      read
      @ l,56 say lprrev pict '@z 99 999,999'
      @ l,67 get lprven pict '@z 99 999,999'
      read
      @ l,67 say lprven pict '@z 99 999,999'
      lval = lqte * lprrev
      lvalt = lvalt + lval
      lval1= lqte * lprven
      lvalt1= lvalt1+ lval1
      @ 23,67 say lvalt1 pict '@z 999 999,999'
      @ 23,29 say lvalt pict '@z 999 999,999'
      zrep=" "
      do while .not. zrep$"RrCcVv"
         @ 24,0 say '  (C)ORRIGER   ³  (V)alider + Autre Saisie  ³   (R)etour au Menu + Validation' get zrep pict "!"
         read
         @ 24,0
      enddo
      zrep=upper(zrep)
      if zrep="R"
         k=1
      endif
      if zrep = "R" .or. zrep="V"
         lqtestk = lqtestk + lqte
         wprrev = prrev
         wprven = prven
         replace qtestk with lqtestk
         replace prrev with lprrev
         replace prven with lprven
         replace numa with lnumb
         use
         use msfmvt index msfmvt1,msfmvt
         append blank
         lnuma9 = lnumart
         lnuma9=upper(lnuma9)
         replace numa9 with lnuma9
         replace numb with lnumb
         replace numf with lnumf
         replace codp with lcodp
         replace jj with ljj
         replace mm with lmm
         replace aa with laa
         replace qte with lqte
         replace lg with lgn
         replace prev with lprrev
         replace pven with lprven
         replace aprev with wprrev
         replace apven with wprven
         replace sold with lqtestk
         zz=1
         if k=1
            use
            store .f. to lec
            exit
         endif
         use
         l=l+1
         if zz=1
            lnumart="                "
            lqte = 0
            *LNUMB="         "
            zz=0
            loop
         endif
         loop
      endif
      if zrep="C"
         lgn=lgn-1
         lvalt=lvalt - lval
         lval=0
         lvalt1=lvalt1 - lval1
         lval1=0
         loop
      endif
      ***********VALIDATION*********
      l=7
      do while l< 22
         @l,1 say space(9)
         @l,12 say space(7)
         @l,21 say space(7)
         @l,39 say space(30)
         @l,70 say space(8)
         l=l+1
      enddo
      store .f. to lec
   enddo
   if k=1
      exit
   endif
   store .f. to sbouc
enddo
close data
return

**
*








*: EOF: MSMVTS.PRG

