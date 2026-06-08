*:*********************************************************************
*:
*:      Programme: MSCOCL.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      0:33
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : VILLE()        (function  in ?)
*:               : CLIENTS()      (function  in ?)
*:               : ...............(function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFCLI.DBF     
*:
*:          Index: MSFCLI.IDX
*:
*:   Document‚ le: 04/09/93 at 16:53               FoxDoc  version 1.0
*:*********************************************************************
set talk off
set score off
do color with "J"
clea
s=0
@1,0
@24,0
@ 2,25 say " CONSULTATION   DES  FICHES  CLIENTS "
@0,0
@0,0 say nomst
@0,63 say "Gestion De Stock"
@3,0 to 22,79 double
use msfcli index msfcli
totch = 0
zz=0
l = 6
wrep=0
wvill=space(15)
rep1 =" "
@ 10,10 say 'CONSULTATION DES FICHES CLIENTS PAR VILLE.....(1)'
@ 12,10 say 'CONSULTATION TOTAL DES FICHES CLIENTS.........(2)'
@ 14,10 say 'RETOUR AU MENU SUPPERIEUR ....................(3)'
@ 16,40 say 'VOTRE CHOIX S.V.P......>'
@ 16,65 get wrep picture '9' range 1,3
read
@ 16,65 say wrep picture '9'
if wrep = 1
   @24,0
   @ 24,10 say 'ENTRER LIBELLE VILLE : '
   @ 24,32 get wvill
   read
   @ 24,32 say wvill
endif
store .t. to sbouc
do while sbouc
   if wrep=3
      s=1
      exit
   endif
   clear
   @1,0
   @24,0
   @ 2,25 say " CONSULTATION   DES  FICHES  CLIENTS "
   @0,0
   @0,0 SAY NOMST
   @0,63 say "Gestion De Stock"
   @3,0 to 22,79 double
   @3,11 say 'Ñ'
   @3,38 say 'Ñ'
   @3,58 say 'Ñ'
   @3,68 say 'Ñ'
   if wrep=1
      @ 2,2 say 'Ville  :'
      @ 2,11 say wvill
   endif
   @ 04,02 say 'Reference'
   @ 04,11 say '³'
   @ 04,22 say 'Client'
   @ 04,38 say '³'
   @ 04,43 say 'Chiffre Aff'
   @ 04,58 say '³'
   @ 04,60 say 'Code Pt'
   @ 04,68 say '³'
   @ 04,72 say 'No Tel'
   @5,1 to 5,78 double
   @5,0 say "Ì"
   @5,79 say  "¹"
   @5,11 say 'Ø'
   @5,38 say 'Ø'
   @5,58 say 'Ø'
   @5,68 say 'Ø'
   do while  l<=21
      @l,11 say '³'
      @l,38 say '³'
      @l,58 say '³'
      @l,68 say '³'
      l=l+1
   enddo
   @22,11 say 'Ï'
   @22,38 say 'Ï'
   @22,58 say 'Ï'
   @22,68 say 'Ï'
   l=6
   do while .not. eof()
      if l<=20
         if wrep=1  .and. wvill<>vill
            skip
            loop
         endif
         zz=zz+1
         @ 23,75 say zz pict "@Z 999"
         @ l,02 say refc pict '@z 999999'
         @ l,11 say '³'
         @ l,12 say clie
         @ l,38 say '³'
         wch = chafec - avrec
         @ l,42 say wch picture '@Z 999 999 999,999'
         totch = totch + wch
         @ 23,42 say totch picture '@Z 999 999 999,999'
         @ l,58 say '³'
         @ l,63 say cpo pict '@z 9999'
         @ l,68 say '³'
	 @ l,70 say substr(ntel,1,8)
         l=l+1
         skip
         loop
      endif
      zrep = ' '
      @ 24,0
      @ 24,20 say 'Taper (ENTER) Pour Continuer Sinon Taper (F) ?'  get zrep
      read
      @ 24,0
      zrep=upper(zrep)
      if zrep = "F"
         store .f. to sbouc
         store .f. to lec
         use
         s=1
         exit
      endif
      l=6
      
      do while l<=21
         @ l ,02 say space(9)
         @ l ,12 say space(25)
         @ l ,39 say space(19)
         @ l ,59 say space(9)
         @ l ,70 say space(9)
         l=l+1
      enddo
      l=6
   enddo
   rep1=" "
   @24,0
   @ 24,10 say 'FIN FICHIER TAPEZ RETURN '  get rep1
   read
   exit
enddo
close data
return
**
*
*: EOF: MSCOCL.PRG

