*:*********************************************************************
*:
*:      Programme: MSCOAS.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 09/25/89      0:48
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : SUBSTR()       (function  in ?)
*:
*:        Utilise: MSFART.DBF     
*:
*:          Index: MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:52               FoxDoc  version 1.0
*:*********************************************************************
set talk off
set date french
set score off
zz=0
wfour = space(9)
l = 6
zwv = 0
rep1 = space (1)
use msfart index msfart
do color with "F"
clear
do color with "I"
@ 2,15 say " C O N S U L T A T I O N     D E S       A R T I C L E S "
@0,0 say nomst
@0,63 say "Gestion De Stock"
do color with "J"
@06,18 to 17,59
rrp=0
@ 08,20 say 'CONSULTATION PAR FOURNISEUR.....[1]'
@ 10,20 say 'CONSULTATION TOTAL..............[2]'
@ 12,20 say 'RETOUR AU MENU SUPERIEUR........[3]'
@ 15,20 say 'VOTRE CHOIX  :   ' get rrp pict '@Z 9' range 1,3
read
if rrp = 1
   @ 20,10 say 'DONNER CODE FOURNISSEUR   :   ' get wfour
   read
   set filt to upper(wfour) = codef1
   if  upper(wfour) # codef1
      skip
   endif
endif
do color with "J"
@ 3,0 clea
@3,17 to 21,17
@3,33 to 21,33
@3,42 to 21,42
@3,50 to 21,50
@3,61 to 21,61
@5,1 to 5,78
@3,0 to 21,79 double
@3,17 say "Ñ"
@3,33 say "Ñ"
@3,42 say "Ñ"
@3,50 say "Ñ"
@3,61 say "Ñ"
@21,17 say "Ï"
@21,33 say "Ï"
@21,42 say "Ï"
@21,50 say "Ï"
@21,61 say "Ï"
@5,17 say "Å"
@5,33 say "Å"
@5,42 say "Å"
@5,50 say "Å"
@5,61 say "Å"
store .t. to sbouc
do while sbouc
   do color with "I"
   rep = space (1)
   @ 04,02 say 'REFERENCE'
   @ 04,19 say ' DESINGATION '
   @ 04,34 say 'NUM.ACH'
   @ 04,43 say 'QTE.STK'
   @ 04,51 say 'PRIX VENTE'
   @ 04,67 say 'VALEUR'
   
   do while .not. eof()
      do color with "F"
      zz=zz+1
      @ 23,2 say zz
      @ l,01 say numart
      @ l,18 say substr(desig,1,14)
      @ l,34 say numa
      @ l,43 say qtestk pict '999 999'
      @ l,51 say prven pict '@z 999999,999'
      wval = prven
      wval = wval * qtestk
      zwv = zwv + wval
      @ l,64 say wval pict '@z 99 999 999,999'
      skip
      if l = 20
         rep = ' '
         do while .not.  rep$"OoNn"
            @ 24,0
            @ 24,10 say 'Voulez-vous  Continuer la Consultation  [O/N] :' get rep pict "!"
            read
         enddo
         if rep = 'N'
            exit
         endif
         l=6
         do while l<21
            @ l,01 say '                '
            @ l,18 say space(14)
            @ l,34 say '        '
            @ l,43 say '       '
            @ l,51 say '          '
            @ l,64 say '              '
            l=l+1
         enddo
         l=5
      endif
      l=l+1
   enddo
   @ 24,0
   @ 24,5 say 'Fin fichier tapez (ENTER)  '
   @ 23,42 say 'TOT. DE LA VALEUR'
   @ 23,64 say zwv pict '@z 99 999 999,999'
   @ 24,36 get rep1
   read
   store .f. to sbouc
enddo
set filt to
close data
return
**
*
*: EOF: MSCOAS.PRG

