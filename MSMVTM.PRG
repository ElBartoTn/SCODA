*:*********************************************************************
*:
*:      Programme: MSMVTM.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      1:29
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : STR()          (function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFMVT.DBF     
*:               : MSFART.DBF     
*:
*:          Index: MSFMVT.IDX
*:               : MSFMVT1.IDX
*:               : MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:54               FoxDoc  version 1.0
*:*********************************************************************
* Indentation du programme effectu‚e le  1/ 1/1980
*****  MSMVTM.PRG  ****
set talk off
set score off
set date french
sele 1
use msfmvt index msfmvt,msfmvt1
sele 2
use msfart index msfart
l = 7
ljj = 0
lmm = 0
laa = 0
zz=1
k=0
wlg=0
wnumb=space(8)
wnumart = space(16)
wnuma9 = space(16)
wnumb = space(8)
wnumf = space(8)
wqte = 0
lval = 0
lvalt = 0
do color with "F"
clear
*************************************************
**********           GRILLE         *************
store .t. to znum
do while znum
   do color with "F"
   clea
   @1,0 say space(80)
   @24,0 say space(80)
   do color with "I"
   @ 2,21 say " M O D I F I C A T I O N    B O N    D' A C H A T "
   do color with "J"
   @0,0 say space(80)
   @0,0 say nomst
   @0,62 say "Gestion De Stock"
   @4,0 to 22,79 double
   sele 1
   @ 10,10 say 'Donner Le Numero Du Bon D achat    : '
   @ 12,10 say 'Donner Le Numero Du Ligne          : '
   wnumb=space(8)
   wlg=0
   @ 10,48 get wnumb
   read
   @ 10,48 say wnumb
   @ 12,48 get wlg pict '@z 99'
   read
   @ 12,48 say wlg  pict '@z 99'
   if wnumb=space(8)
      k=1
      exit
   endif
   wa=wnumb+str(wlg,2)
   seek wa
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
   @ 12,10 say space (65)
   *************************************************
   **********  SAISIE  DE  LA  GRILLE   ************
   wlg=lg
   wnumf=numf
   wnuma9=numa9
   wjj=jj
   wmm=mm
   waa=aa
   wqte=qte
   wprev=prev
   wpven=pven

   @ 5,2 say 'date/entree :'
   @ 5,17 say '/'
   @ 5,20 say '/'
   @ 5,31 say 'No FACTURE : '
   @ 5,55 say 'No BON ACHAT : '
   store .t. to sbouc
   store .t. to lec
   @ 07,04 say 'No Ligne    : '
   @ 09,04 say 'Reference   : '
   @ 11,04 say 'Designation : '
   @ 13,04 say 'Quantite    : '
   @ 15,04 say 'P. Revient  : '
   @ 17,04 say 'P. Vente    : '
   @ 19,04 say 'Valeur      : '
   @ 05,15 say wjj pict '@Z 99'
   @ 05,18 say wmm pict '@z 99'
   @ 05,21 say waa pict '@z 99'
   @ 05,44 say wnumf
   @ 05,70 say wnumb
   @ 07,19 say wlg pict '@z 99'
   @ 09,19 say wnuma9
   sele 2
   seek wnuma9
   wqtestk=qtestk
   replace qtestk with wqtestk - wqte
   wdesi=desig
   do color with "F"
   @ 11,19 say wdesi
   @ 13,19 say wqte pict '@z 999999'
   @ 15,19 say wprev pict '@z 99 999,999'
   lval = wqte * wprev
   @ 17,19 say wpven pict '@z 99 999,999'
   @ 19,19 say lval pict '@z 999 999,999'
   store .t. to bouc
   do while bouc
      do color with "F"
      @ 09,19 get wnuma9
      read
      @ 09,19 say wnuma9
      sele 2
      seek wnuma9
      seek wnuma9
      if eof()
         @24,0
	 b = ' '
	 do color with "R"
         @ 24,30 say "ARTICLE N 'EXISTE PAS !!! " get b
         read
         @24,0
	 do color with "F"
         wnuma9 ='                '
         @9,19 say space(16)
         loop
      endif
      wdesi=desig
      @ 11,19 say wdesi
      @ 13,19 get wqte pict '@z 999999'
      read
      @ 13,19 say wqte pict '@z 999999'
      @ 15,19 get wprev pict '@z 99 999,999'
      read
      @ 15,19 say wprev pict '@z 99 999,999'
      lval = wqte * wprev
      @ 17,19 get wpven pict '@z 99 999,999'
      read
      @ 17,19 say wpven pict '@z 99 999,999'
      @ 19,19 say lval pict '@z 999 999,999'
      zrep=" "
      do while .not. zrep$"cCvV"
         @ 24,0 say '  Tapez (C) Pour corriger  (V) Pour valider  ' get zrep
         read
         @ 24,0
      enddo
      zrep=upper(zrep)
      if zrep="C"
         loop
      endif
      exit
   enddo
   if k=1
      exit
   endif
   sele 2
   lqtestk=qtestk+wqte
   replace qtestk with lqtestk
   replace prrev with wprev
   replace prven with wpven
   sele 1
   replace numa9 with wnuma9
   replace qte with wqte
   replace prev with wprev
   replace pven with wpven
   replace sold with lqtestk
   zrep=" "
   do while .not. zrep$"oOnN"
      @ 24,0 say '  Autre  Modification  (O/N) ' get zrep
      read
      @ 24,0
   enddo
   if upper(zrep)='O'
      store .t. to znum
      store .t. to bouc
      loop
   else
      store .f. to znum
      exit
   endif
enddo
close data
return
**
***
****
*: EOF: MSMVTM.PRG

