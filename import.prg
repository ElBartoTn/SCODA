*:*********************************************************************
*:
*:      Programme: STC01.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     12:40
*:
*:     Appel‚ par: AUTOR.PRG                     
*:
*:        Appelle: COLOR          (procedure in PROCS.PRG)
*:               : DATE()         (function  in ?)
*:               : SPACE()        (function  in ?)
*:               : CHR()          (function  in ?)
*:               : REPLICATE()    (function  in ?)
*:               : TIME()         (function  in ?)
*:               : INKEY()        (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : MSCRAS.PRG
*:               : MSSUAS.PRG
*:               : MSCOAS.PRG
*:               : MSCRCL.PRG
*:               : MSSUCL.PRG
*:               : MSCOCL.PRG
*:               : MSCRFR.PRG
*:               : MSMOFR.PRG
*:               : MSSUFR.PRG
*:               : MSCOFR.PRG
*:               : MSCOAT.PRG
*:
*:   Document‚ le: 04/09/93 at 16:51               FoxDoc  version 1.0
*:*********************************************************************

    set date fren
   set talk off
   set safety off
   set score  off
   set century on
   nomst=' STE SCODA  '
   set procedure to procs
   today=date()

do while .t.
   do color with "F"
   *   set color to w/b
   clear
   set talk off
   today=date()
   do color with "B"
   *   set color to g
   @ 1,9 to 3,69
   do color with "F"
   @ 0,0 say  nomst
   @ 2,15 say " IMPORT DES CLIENTS ET DES FACTURES DE VENTES  "
   @ 18,49 say "DATE           HEURE"
   @ 19,47 say today
   @ 19,63 say time()
   do color with "F"
   @ 22,16 say "Û Entrez votre choix (O , ou X pour quitter) [ ] Û"
   i=0
   finp=' '
   destination = space (30)
   do while i=0
      i=inkey()
      @ 19,63 say time()
      @ 22,65 say ""
      if upper(chr(i))$"OX"
         exit
      endif
      i=0
   enddo
   do case
   case chr(i) $ "Xx"
      exit
   case chr(i) $ "Oo"
          USE MSFCLI
          COPY TO E:\SCOS\CLIENTS sdf          
          use
          do color with "B"
          @ 10,15 say " LE TRANSFER DES CLIENTS EST EFFECTUE AVEC SUCCES  "
          USE FFACT
          COPY TO E:\SCOS\FACTURES sdf
          use
          do color with "B"
          @ 12,15 say " LE TRANSFER DES FACTURES EST EFFECTUE AVEC SUCCES  "
          @ 14,50 get finp
          read
          exit

   endcase
enddo
close data
return
**
*
*: EOF: STC01.PRG
