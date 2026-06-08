*:*********************************************************************
*:
*:      Programme: MSSUFR.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      0:41
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : SPAC()         (function  in ?)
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
clear
s=0
@1,0
@24,0
@ 2,30 say "SUPPRESSION  D'UNE  FICHE  FOURNISSEUR"
@0,0
@0,0 say nomst
@0,64 say "Gestion De Stock"
do color with "F"
@3,0 to 22,79 double
use msffrn index msffrn
store .t. to sbouc
do while sbouc
   lreff = space(4)
   store .t. to lec
   do while lec
      do color with "F"
      @ 09,10 say 'REFERENCE   : '
      @ 09,25 get lreff
      read
      @ 09,25 say lreff
      lreff=upper(lreff)
      if lreff = '    '
         s=1
         exit
      endif
      seek lreff
      if eof()
	 @24,0
	 do color with "R"
         @24, 15 say ' FOURNISSEUR  INEXISTANT'
         read
	 lreff='    '
	 do color with "F"
         @09,25 say space(4)
         loop
      endif
      do color with "J"
      @ 11,08 say '  FOURNISSEUR: '
      @ 13,08 say '  ADRESSE   : '
      @ 13,55 say '  No TEL. : '
      @ 15,08 say '  VILLE     : '
      @ 17,08 say '  PERSONNE A COMPTACTER : '
      @ 19,08 say '  No COMPTE             : '
      do color with "F"
      @ 11,25  say four
      @ 13,25  say adrf
      @ 13,67  say ntef
      @ 15,25  say vilf
      @ 17,34  say perf
      @ 19,34 say ncpf
      zrep=" "
      do while .not. zrep$"iIsSrR"
         @24,0
         @ 24,0 say "  (I)gnorer    ³    (S)upprimer + Autre supp    ³   (R)etour au Menu + supp  "  get zrep  pict "!"
         read
         @24,0
      enddo
      zrep=upper(zrep)
      if zrep = 'S'
         delete
         pack
         lreff='    '
         @ 09,25  say space(4)
         @11,25 say space(25)
         @ 13,25  say spac(30)
         @ 13,67  say spac(9)
         @ 15,25  say spac(15)
         @ 17,34  say spac(25)
         @ 19,34 say spac(11)
         loop
      endif
      if zrep="R"
         delete
         pack
         s=1
         exit
      else
         
         s=1
         exit
      endif
      store .f. to lec
   enddo
   if s=1
      exit
   endif
   
   store .f. to sbouc
enddo
close data
return
**
*
*: EOF: MSSUFR.PRG

