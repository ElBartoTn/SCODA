*:*********************************************************************
*:
*:      Programme: MSMVTT.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 09/25/89      0:43
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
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
   @ 2,10 say " C O N S U L T A T I O N    D E S   B O N    D' A C H A T"
   @0,0 say space(80)
   @0,0 say nomst
   @0,62 say "Gestion De Stock"
   @4,0 to 22,79 double
   sele 1
   *************************************************
   **********  SAISIE  DE  LA  GRILLE   ************
   
   store .t. to sbouc
   store .t. to lec
   do color with "J"
   @ 05,02 say 'No BON ACHAT  '
   @ 05,21 say '³'
   @ 05,24 say '  Fournisseur'
   @ 05,40 say '³'
   @ 05,41 say '  Date  '
   @ 05,49 say '³'
   @ 05,50 say 'T. Prix R '
   @ 05,63 say '³'
   @ 05,66 say 'T. Prix V'
   @ 23,48 say 'TOTAL G. P V : '
   @ 23,15 say 'TOTAL G. P R : '
   @6,1 to 6, 78
   * 	@ 06,4 SAY  'Å'
   @ 06,21 say  'Å'
   @ 06,40 say 'Å'
   @ 06,49 say  'Å'
   @ 06,63 say   'Å'
   
   *  	@ 04,4 SAY  'Ñ'
   @ 04,21 say  'Ñ'
   @ 04,40 say 'Ñ'
   @ 04,49 say  'Ñ'
   @ 04,63 say   'Ñ'
   
   @6,0 say "Ç"
   @6,79 say   "¶"
   
   l=7
   do while l< 22
      *      @L,4 SAY "³"
      @l,21 say "³"
      @l,40 say "³"
      @l,49 say "³"
      @l,63 say "³"
      l=l+1
   enddo
   *   @22,4 SAY "Ï"
   @22,21 say "Ï"
   @22,40 say "Ï"
   @22,49 say "Ï"
   @22,63 say "Ï"
   
   
   
   rep=" "
   lcode=" "
   l=6
   do while .not. eof()
      do color with "F"
      if upper(codp) = 'S'
         skip
         loop
      endif
      if lg = 0
         skip
         loop
      endif
      l=l+1
      if l > 21
         do while  l > 7
            l=l-1
            @ l,02 say '  '
            @ l,05 say '                '
            @ l,22 say '                 '
            @ l,41 say '        '
            @ l,50 say '            '
            @ l,64 say '              '
         enddo
         l=7
      endif
      
      @ l,05 say numb
      znumb=numb
      
      nart=numa9
      sele 2
      seek nart
      lcodef1 = codef1
      @ l,22 say lcodef1
      sele 1
      
      ****    	@ L,47 say DATE PICT '@z 999 999'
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
      *if znumb = numb
      *loop
      *endif
      znumb =numb
      @ l,51 say lvalt pict '@z 999 999,999'
      @ l,65 say lvalt1 pict '@z 999 999,999'
      @ 23,63 say tvalt1 pict '@z 99 999 999,999'
      @ 23,30 say tvalt pict '@z 99 999 999,999'
      lvalt = 0
      lvalt1 = 0
      if l = 21
         zrep=" "
         do while .not. zrep$"oOnN"
            @ 24,0 say '  Pour  Continuer La Consultation  Taper (O) Sinon (N) ' get zrep
            read
            @ 24,0
         enddo
         zrep=upper(zrep)
         if zrep="O"
            loop
         else
            close data
            return
         endif
      endif
   enddo
   *      SET FILT TO
   zrep=" "
   do while .not. zrep$"oO"
      @ 24,0 say '  Fin De Fichier   Taper (O)ui  ' get zrep
      read
      @ 24,0
   enddo
   store .f. to znum
enddo
close data
return
**
****
*: EOF: MSMVTT.PRG

