*:*********************************************************************
*:
*:      Programme: MSSUAS.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      0:15
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFART.DBF     
*:
*:          Index: MSFART.IDX
*:
*:   Document‚ le: 04/09/93 at 16:52               FoxDoc  version 1.0
*:*********************************************************************

set date french
set talk off
set score off
DO COLOR WITH "F"
clear
k=0
use msfart index msfart
@1,0 say space(80)
@24,0 say space(80)
do color with "I"
@ 2,21 say " S U P P R E S S I O N     D' U N      A R T I C L E "
@0,0 say nomst
@0,64 say "Gestion De Stock"
do color with "J"
@3,0 to 22,79 double
store .t. to sbouc
do while sbouc
   lnumart = space (16)
   store .t. to lec
   do while lec
      do color with "I"
      @ 9,06 say  ' REFERENCE       : '
      do color with "F"
      @ 09,27 get lnumart
      read
      @ 09,27 say lnumart
      if lnumart = '                '
         store .f. to lec
         store .f. to sbouc
         k=1
         exit
      endif
      seek lnumart
      if eof()
         @24,0
         b=" "
	 @ 24,0
	 do color with "R"
         @ 24,3  say "  Reference   Article Inexistant    " get b
         read
         lnumart = '                '
         loop
      endif
      store .f. to lec
   enddo
   if k=1
      exit
   endif
   
   ldesig = desig
   lnumart =numart
   lprven = prven
   lstocmin =stocmin
   lempl = empl
   lcodef1 = codef1
   lprrev = prrev
   lqtestk =qtestk
   lnuma = numa
   do color with "I"
   @ 9,06 say  ' REFERENCE       : '
   @ 09,45 say ' PRIX DE VEN  H TVA: '
   @ 11,06 say ' LIBELLE         : '
   @ 13,06 say ' EMPLACEMENT     : '
   @ 13,45 say ' PRIX DE REVIENT   : '
   @ 15,06 say ' STOCK MINIMUM   : '
   @ 15,45 say ' QUANTITE EN STOCK : '
   @ 17,06 say ' CODE FOURNISS.  : '
   @ 17,45 say ' No BON D ACHAT    : '
   @ 19,06 say ' CODE TVA        : '
   @19,45  say ' PRIX VENTE DET.   : '
   do color with "F"
   @ 09,27 say lnumart
   @ 09,67 say lprven pict "@Z 999 999,999"
   @ 11,27 say ldesig
   @ 13,27 say lempl
   @ 13,67 say lprrev pict "@Z 999 999,999"
   @ 15,27 say lstocmin pict "999999"
   @ 15,67 say lqtestk pict "999999"
   @ 17,27 say lcodef1
   @ 17,67 say lnuma
   za=" "
   do while .not. za$"OoNn"
      @24,0
      do color with "F"
      @24,0 say "       Voulez-vous Supprimer Cet Article  [O/N] :"  get za pict "!"
      read
      @ 24,0
   enddo
   za=upper(za)
   if za = 'O'
      delete
      pack
      lnumart = space (16)
      ldesig = space (30)
      lempl = space (8)
      lnuma = space (8)
      lprven = 0
      lprrev= 0
      lstocmin = 0
      lcodef1 = space (9)
      do color with "F"
      @ 09,27 say space(16)
      @ 09,67 say space(12)
      @ 11,27 say space(30)
      @ 13,27 say space(8)
      @ 13,67 say space(12)
      @ 15,27 say space(9)
      @ 15,67 say space(9)
      @ 17,27 say space(9)
      @ 17,67 say space(9)
      store .f. to lec
      loop
   endif
   if za="N"
      s=1
      exit
   endif
   if za="R"
      delete
      pack
      k=1
      exit
   endif
   
   lnumart = space (16)
   ldesig = space (30)
   lempl = space (8)
   lnuma = space (8)
   lprven = 0
   lprrev= 0
   lstocmin = 0
   lcodef1 = space (9)
   do color with "F"
   @ 09,27 say space(16)
   @ 09,67 say space(12)
   @ 11,27 say space(30)
   @ 13,27 say space(8)
   @ 13,67 say space(12)
   @ 15,27 say space(9)
   @ 15,67 say space(9)
   @ 17,27 say space(9)
   @ 17,67 say space(9)
   
   store .f. to sbouc
enddo
close data
return
**
*
*: EOF: MSSUAS.PRG

