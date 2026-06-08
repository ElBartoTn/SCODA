*:*********************************************************************
*:
*:      Programme: MSMVTC.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 09/25/89      0:24
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : SUBSTR()       (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : MSMVTR.PRG
*:
*:        Utilise: MSFMVT.DBF     
*:               : MSFART.DBF     
*:
*:          Index: MSFMVT1.IDX
*:               : MSFMVT.IDX
*:               : MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:55               FoxDoc  version 1.0
*:*********************************************************************
* Indentation du programme effectu‚e le 12/ 5/1988
*****  MSMVTC.PRG  ****
set talk off
set score off
set date french
sele 1
use msfmvt index msfmvt1,msfmvt
sele 2
use msfart index msfart
l = 7
ljj = 0
lmm = 0
laa = 0
zz=1
k=0
lgn=0
wnumb=space(8)
lnumart = space(16)
lnuma9 = space(16)
lnumb = space(8)
lnumf = space(8)
lqte = 0
lval = 0
lvalt = 0
lval1 = 0
lvalt1 = 0
do color with "F"
clear
*************************************************
**********           GRILLE         *************
store .t. to znum
do while znum
   do color with "F"
   clea
   do color with "I"
   @ 2,21 say " C O N S U L T A T I O N    B O N    D' A C H A T "
   do color with "J"
   @0,0 say nomst
   @0,63 say "Gestion De Stock"
   @4,0 to 22,79 double
   sele 1
   @ 10,10 say ' Donner Le Numero Du Bon D achat    : '
   wnumb=space(8)
   @ 10,45 get wnumb
   read
   @ 10,45 say wnumb
   if wnumb=space(8)
      exit
   endif
   seek wnumb
   if eof()
      @24,0
      b = ' '
      do color with "R"
      @ 24,30 say "No.  Bon INEXISTANT !!! " get b
      read
      @24,0
      do color with "J"
      wnumb ='        '
      @3,65 say space(8)
      loop
   endif
   @ 10,10 say space (65)
   *************************************************
   **********  SAISIE  DE  LA  GRILLE   ************
   @ 3,2 say 'date/entree :'
   @ 3,17 say '/'
   @ 3,20 say '/'
   @ 3,31 say 'No FACTURE : '
   @ 3,55 say 'No BON ACHAT : '
   store .t. to sbouc
   store .t. to lec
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
   do color with "F"
   @ 3,15 say jj picture '@z 99'
   @ 3,17 say '/'
   @ 3,18 say mm picture '@z 99'
   @ 3,20 say '/'
   @ 3,21 say aa picture '@z 99'
   @ 3,44 say numf
   @ 3,70 say numb
   wjj=jj
   wmm=mm
   waa=aa
   wnumb=numb
   wnumf=numf
   set filt to numb=wnumb
   lcode=" "
   l=6
   do while .not. eof()
      do color with "F"
      l=l+1
      if l > 21
         do while  l > 7
            l=l-1
            @ l,02 say '  '
            @ l,05 say '                '
            @ l,22 say '                '
            @ l,39 say '       '
            @ l,47 say '       '
            @ l,56 say '          '
            @ l,67 say '           '
         enddo
         l=7
      endif
      @ l,02 say lg pict '@Z 99'
      wlg = lg
      @ l,05 say numa9
      nart=numa9
      sele 2
      seek nart
      ldesig = desig
      @ l,22 say substr(ldesig,1,16)
      sele 1
      @ l,47 say qte pict '@z 999 999'
      @ l,56 say prev pict '@z 99 999,999'
      @ l,67 say pven pict '@z 99 999,999'
      lval = qte * prev
      lvalt = lvalt + lval
      lval1 = qte * pven
      lvalt1 = lvalt1 + lval1
      @ 23,67 say lvalt1 pict '@z 999 999,999'
      @ 23,30 say lvalt pict '@z 999 999,999'
      if l = 21
         zrep=" "
         do while .not. zrep$"oO"
            @ 24,0 say '  Pour  Continuer La Consultation  Taper (O) ' get zrep
            read
            @ 24,0
         enddo
         zrep=upper(zrep)
         if zrep="O"
            skip
            loop
         endif
      endif
      skip
   enddo
   set filt to
   zrep=" "
   do while .not. zrep$"oOnN"
      @ 24,0 say '  Reprise de Saisie   (O/N) ' get zrep
      read
      @ 24,0
   enddo
   if upper(zrep)='N'
      lvalt = 0
      lvalt1 = 0
      loop
   else
      do msmvtr
      store .f. to znum
   endif
enddo
close data
return
**
****
*: EOF: MSMVTC.PRG

