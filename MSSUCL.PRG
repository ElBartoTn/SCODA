*:*********************************************************************
*:
*:      Programme: MSSUCL.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      0:32
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFCLI.DBF     
*:
*:          Index: MSFCLI.IDX
*:
*:   Document‚ le: 04/09/93 at 16:53               FoxDoc  version 1.0
*:*********************************************************************
set date fren
set talk off
set score off
do color with "F"
clear
k=0
@ 1,12 say "S U P P R E S S I O N   D'  U N E    F I C H E   C L I E N T"
@0,0
@0,0 say nomst
@0,63 say "Gestion De Stock"
@3,0 to 22,79 double
use msfcli index msfcli
lrefc=0
store .t. to sbouc
do while sbouc
   set conf on
   @ 08,08 say '  REFERENCE : '
   @ 08,22 say lrefc pict '@z 999999'
   @ 08,22 get lrefc pict '@z 999999'
   read
   if lrefc = 0
      k=1
      exit
   endif
   seek lrefc
   if eof()
      @24,0
      b=' '
      @ 24,3 say 'Code  Client   INEXISTANT' get b
      read
      @24,0
      lrefc = 0
      loop
   endif
   set conf off
   @ 10,08 say '  CLIENT    : '
   @ 12,08 say '  ADRESSE   : '
   @ 12,55 say '  No TEL.  : '
   @ 14,08 say '  VILLE     : '
   @ 16,08 say '  PERSONNE A COMPTACTER : '
   @ 18,08 say '  MODE DE PAYEMENT      : '
   @ 10,22  say clie
   @ 12,22  say adre
   @ 12,67  say SUBSTR(ntel,1,11)
   @ 14,22  say vill
   @ 16,34  say pera
   @ 18,34  say mdp
   zrep=" "
   do while .not. zrep$"OoNn"
      @24,0
      @ 24,20 say "  Voulez-vous   Supprimer [O/N]  : " get zrep pict "!"
      read
      @24,0
   enddo
   zrep=upper(zrep)
   if zrep = 'O'
      delete
      pack
   else
      exit
   endif
   y=" "
   do while .not. y$"OoNn"
      @24,0
      @ 24,20 say "  Voulez-vous  Faire une Autre  Suppression [O/N]  : " get y  pict "!"
      read
      @24,0
   enddo
   y=upper(y)
   if y="O"
      
      lrefc = 0
      lclie = space (25)
      ladre = space (30)
      lntel = space (09)
      lvill = space (15)
      lpera = space (25)
      lmdp = space (1)
      lzn = space (3)
      @ 08,22 say space (25)
      @ 10,22  say space(25)
      @ 12,22  say space(30)
      @ 12,67 say space(11)
      @ 14,22  say space(15)
      @ 16,34  say space(25)
      @ 18,34  say space(13)
      loop
   else
      exit
   endif
enddo
close data
return
**
*
*: EOF: MSSUCL.PRG

