*:*********************************************************************
*:
*:      Programme: MSCOFR.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      0:42
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: EOF()          (function  in ?)
*:               : SUBS()         (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : SPACE()        (function  in ?)
*:
*:        Utilise: MSFFRN.DBF     
*:
*:          Index: MSFFRN.IDX
*:
*:   Document‚ le: 04/09/93 at 16:54               FoxDoc  version 1.0
*:*********************************************************************

set talk off
set score off
DO COLOR WITH "J"
clea
s=0
@1,0
@24,0
@ 1,4 say "C O N S U L T A T I O N   D E S   F I C H E S   F O U R N I S S E U R S"
@0,0
@0,0 say nomst
@0,64 say "Gestion De Stock"
@3,0 to 22,79 double
@3,0 to 5,79  double
@3,12 say "Ñ"
@4,12 say     "³"
@5,12 say    "Ø"
@3,39 say "Ñ"
@4,39 say     "³"
@5,39 say    "Ø"
@3,68 say "Ñ"
@4,68 say     "³"
@5,68 say    "Ø"
@5,0 say "Ì"
@5,79 say   "¹"
l=6
do while l<23
   @l,12 say "³"
   @l,39 say "³"
   @l,68 say "³"
   l=l+1
enddo
@22,12 say    "Ï"
@22,39 say    "Ï"
@22,68 say    "Ï"
zz=0
l = 6
use msffrn index msffrn
store .t. to sbouc
do while sbouc
   do color with "I"
   @ 04,02 say 'REFERENCE'
   @ 04,22 say 'FOURNISSEUR'
   @ 04,50 say 'ADRESSE'
   @ 04,71 say 'No TEL. '
   do while .not. eof()
      do color with "F"
      if l<=21
         zz=zz+1
         @ 23,75 say zz pict "@Z 999"
         @ l,02 say reff
         @ l,14 say four
         ladrf=subs(adrf,1,25)
         @ l,40 say ladrf
         @ l,70 say ntef
         l=l+1
         skip
         loop
      endif
      zrep = ' '
      @24,0
      @ 24,20 say 'VOULEZ VOUS CONTINUER A CONSULTER (O/N) :'  get zrep
      read
      @24,0
      zrep=upper(zrep)
      if zrep = "N"
         s=1
         exit
      endif
      l=21
      do while l>=6
         reff="    "
         four=space(25)
         adrf=space(30)
         ntef=space(9)
         @l,2 say space(4)
         @l,14 say space(25)
         @l,40 say space(25)
         @l,70 say space(9)
         l=l-1
      enddo
      l=6
   enddo
   
   if s=1
      exit
   endif
   @24,0
   b=" "
   @24 ,15 say	 '                    FIN FICHIER TAPEZ RETURN '  get b
   s=1
   read
   if s=1
      exit
   endif
   
enddo
close data
return
**
*
*: EOF: MSCOFR.PRG

