*:*********************************************************************
*:
*:      Programme: EDMVTT.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 08/09/91     19:11
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:
*:        Utilise: MSFMVT.DBF     
*:               : MSFART.DBF     
*:
*:          Index: MSFMVT1.IDX
*:               : MSFMVT.IDX
*:               : MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:58               FoxDoc  version 1.0
*:*********************************************************************
*********

* Indentation du programme effectu‚e le 12/ 5/1988
*****  MSMVTC.PRG  ****
set talk off
set score off
set date french
sele 1
use msfmvt index msfmvt1,msfmvt
sele 2
use msfart index msfart
zz=1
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
tval = 0
tvalt = 0
tval1 = 0
tvalt1 = 0

clear
*************************************************
**********           GRILLE         *************
store .t. to znum
do while znum
   do color with "F"
   clea
   @1,0 say space(80)
   @24,0 say space(80)
   @ 2,15 say "E D I T I O N    D E S   B O N    D' A C H A T"
   do color with "C"
   @ 12,10 say "P A T I E N T E Z "
   do color with "J"
   @0,0 say space(80)
   @0,0 say nomst
   @0,64 say "Gestion De Stock"
   @4,0 to 22,79 double
   sele 1
   @ 10,10 say space (65)
   *************************************************
   **********  SAISIE  DE  LA  GRILLE   ************
   set print on
   set devi to print
   store .t. to sbouc
   store .t. to lec
   @ 05,02 say 'No BON ACHAT  '
   @ 05,21 say '³'
   @ 05,24 say '  Fournisseur'
   @ 05,40 say '³'
   @ 05,41 say '  Date  '
   @ 05,49 say '³'
   @ 05,50 say 'T. Prix R '
   @ 05,63 say '³'
   @ 05,66 say 'T. Prix V'
   * @ 23,52 SAY 'TOTAL G. P V : '
   * @ 23,15 SAY 'TOTAL G. P R : '
   
   rep=" "
   lcode=" "
   l=6
   do while .not. eof()
      if upper(codp) = 'S'
         skip
         loop
      endif
      if lg = 0
         skip
         loop
      endif
      
      @ l,05 say numb
      znumb=numb
      
      nart=numa9
      sele 2
      seek nart
      lcodef1 = codef1
      @ l,22 say lcodef1
      sele 1
      
      ****     @ L,47 say DATE PICT '@z 999 999'
      @ l,41 say jj picture '@z 99'
      @ l,43 say '/'
      @ l,44 say mm picture '@z 99'
      @ l,46 say '/'
      @ l,47 say aa picture '@z 99'
      
      if zz=1
         @ l,51 say prev pict '@z 99 999,999'
         @ l,65 say pven pict '@z 99 999,999'
         zz=0
      endif
      do while  .not. znumb #numb
         tval = qte * prev
         tvalt = tvalt + tval
         tval1 = qte * pven
         tvalt1 = tvalt1 + tval1
         
         lval = qte * prev
         lvalt = lvalt + lval
         lval1 = qte * pven
         lvalt1 = lvalt1 + lval1
         skip
      enddo
      znumb =numb
      @ l,51 say lvalt pict '@z 999 999,999'
      @ l,65 say lvalt1 pict '@z 999 999,999'
      *          @ 23,67 SAY TVALT1 PICT '@z 999 999,999'
      *          @ 23,30 SAY TVALT PICT '@z 999 999,999'
      lvalt = 0
      lvalt1 = 0
      l =l+1
   enddo
   store .f. to znum
enddo
l =l + 1
@ l,67 say tvalt1 pict '@z 999 999,999'
@ l,30 say tvalt pict '@z 999 999,999'
@ l,30 say '        '
set print off
set devi to scre
close data
return
**
****
*: EOF: EDMVTT.PRG

