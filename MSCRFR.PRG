*:*********************************************************************
*:
*:      Programme: MSCRFR.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 08/14/91     13:01
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: CHR()          (function  in ?)
*:               : REPLICATE()    (function  in ?)
*:               : SPACE()        (function  in ?)
*:               : FOURNIS()      (function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFFRN.DBF     
*:
*:          Index: MSFFRN.IDX
*:
*:   Document‚ le: 04/09/93 at 16:53               FoxDoc  version 1.0
*:*********************************************************************
** D‚sindentation du programme effectu‚e le  1/ 1/1980
set talk off
set scor off
use msffrn index msffrn
do color with "F"
clear
k=0
zz=0
@0,0 to 24,78 double
lcod=" "
s=0
do color with "I"
@ 3,26 say "TENU  DES  FICHES  FOURNISSEURS"
@1,1 say nomst
@1,55 say "GESTION FOURNISSEURS"
do color with "J"
@4,0 say chr(204)+ replicate(chr(205),77)+ chr(185)
@6,0 say chr(204)+ replicate(chr(205),77)+ chr(185)
lrefc = space(4)
lcpo = 0
lclie = space (35)
ladre = space (40)
lntel = space (20)
lvill = space (15)
lpera = space (25)
lmdp = space (30)
ltva = 0
lchafec=0
lru=space(1)
lrembl=0
lremfa=0
store .t. to sbouc
do while sbouc
   do color with "J"
   @ 5,02 say 'REF. FOURNIS:'
   @ 5,22 say 'RAISON SOCIAL :'
   @07,22 say 'ADRESSE       :'
   @09,22 say 'VILLE         :'
   @11,22 say 'CODE POSTAL   :'
   @13,22 say 'TELEPHONES    :'
   @15,22 say 'A CONTACTER   :'
   @06,20 say chr(203)
   @07,20 say chr(186)
   @08,20 say chr(186)
   @09,20 say chr(186)
   @10,20 say chr(186)
   @11,20 say chr(186)
   @12,20 say chr(186)
   @13,20 say chr(186)
   @14,20 say chr(186)
   @15,20 say chr(186)
   @16,20 say chr(186)
   @17,20 say chr(200) + replicate(chr(205),57)+chr(185)
   @18,22 say 'FOURNIS.(E/L) :'
   @17,20 say chr(204)
   @18,20 say chr(186)
   @19,20 say chr(186)
   @20,20 say chr(186)
   @21,20 say chr(186)
   @22,00 say chr(204)+replicate(chr(205),77)+chr(185)
   @22,20 say chr(202)
   store .t. to lec
   do while lec
      do color with "F"
      if zz=0
         @ 05,15 get lrefc pict '@Z 999999'
         read
         @ 05,15 say lrefc
         if lrefc = '    '
            k=1
            exit
         endif
         seek lrefc
      endif
      if .not. eof()
         
         if zz=0
            store four to lclie
            store adrf to ladre
            store ntef to lntel
            store cpof to lcpo
            store vilf to lvill
            store perf to lpera
            @ 05,38 say lclie
            @ 07,38 say ladre
            @ 09,38 say lvill
            @ 11,38 say lcpo pict '@z 9999'
            @ 13,38 say lntel
            @ 15,38 say lpera
            @ 19,38 say lmdp
            @ 18,38 say lru
            @ 18,65 say ltva pict '9'
            @ 20,38 say lchafec pict '@z 99999999,999'
            @ 21,38 say lrembl pict '99.99'
            @ 21,65 say lremfa pict '99.99'
         endif
         @ 05,38 get lclie
         read
         @ 05,38 say lclie
         @ 07,38 get ladre
         read
         @ 07,38 say ladre
         @ 09,38 get lvill
         read
         @ 09,38 say lvill
         @ 11,38 get lcpo pict '@z 9999'
         read
         @ 11,38 say lcpo pict '@z 9999'
         @ 13,38 get lntel
         read
         @ 13,38 say lntel
         @ 15,38 get lpera
         read
         @ 15,38 say lpera
         @ 10,01 to 17,19
         @ 12,02 say 'nature fournis L'
         @ 13,02 say '  (   LOCAL   )'
         @ 14,02 say 'nature fournis E'
         @ 15,02 say ' (   ETRANGER  )'
         @ 18,38 get lru
         read
         @ 18,38 say lru
         @ 10,01 clear to 17,19
         zz=0
         h=" "
         do while .not. h$"cCvVIi"
            @23,2 say "     (I)gnorer      ³       (V)alidder       ³       (C)orriger     " get h pict "!"
            read
         enddo
         @23,2 say "                                                                          "
         h=upper(h)
         if h="V"
            replace reff with lrefc
            lclie=upper (lclie)
            replace four with lclie
            ladre=upper (ladre)
            replace adrf with ladre
            replace cpof with lcpo
            lntel=upper (lntel)
            replace ntef with lntel
            lvill=upper (lvill)
            replace vilf with lvill
            lpera=upper (lpera)
            replace perf with lpera
            replace natfou   with lru
            zz=0
            lrefc = space(4)
            lcpo = 0
            ltva = 0
            lclie = space (35)
            ladre = space (40)
            lntel = space (20)
            lvill = space (15)
            lpera = space (25)
            lmdp = space (30)
            lru=space(1)
            @5,15 say space(6)
            @ 05,38 say space (35)
            @ 07,38 say space (40)
            @ 09,38 say space (15)
            @ 11,38 say space (4)
            @ 13,38 say space (20)
            @ 15,38 say space (25)
            @ 19,38 say space (30)
            @ 18,38 say space(1)
            @ 18,65 say space (5)
            @ 20,38 say space (15)
            @ 21,38 say space(05)
            @ 21,65 say space(05)
            loop
         endif
         
         if h="C"
            zz=1
            loop
            
         else
            k=1
            exit
         endif
         ***
         **
         *
      endif
      store .f. to lec
   enddo
   if k=1
      exit
   endif
   @ 05,38 get lclie
   read
   @ 05,38 say lclie
   @ 07,38 get ladre
   read
   @ 07,38 say ladre
   @ 09,38 get lvill
   read
   @ 09,38 say lvill
   @ 11,38 get lcpo pict '@z 9999'
   read
   @ 11,38 say lcpo pict '@z 9999'
   @ 13,38 get lntel
   read
   @ 13,38 say lntel
   @ 15,38 get lpera
   read
   @ 15,38 say lpera
   @ 10,01 to 17,19
   @ 12,02 say 'nature fournis L'
   @ 13,02 say '  (   LOCAL   )'
   @ 14,02 say 'nature  client E'
   @ 15,02 say ' (   ETRANGER  )'
   @ 18,38 get lru
   read
   @ 18,38 say lru
   @ 10,01 clear to 17,19
   z=" "
   do while .not. z$"IicCvV"
      @23,2 say " (I)gnorer   ³  (V)alidder + Autre Creation ³  (C)orriger   " get z pict "!"
      read
   enddo
   @23,2 say "                                                                "
   z=upper(z)
   if z="V"
      append blank
      replace reff with lrefc
      lclie=upper (lclie)
      replace four with lclie
      ladre=upper (ladre)
      replace adrf with ladre
      replace cpoF with lcpo
      lntel=upper (lntel)
      replace ntef with lntel
      lvill=upper (lvill)
      replace vilf with lvill
      lpera=upper (lpera)
      replace perf with lpera
      replace natfou   with lru
      lrefc = space(4)
      lcpo = 0
      ltva = 0
      lclie = space (35)
      ladre = space (40)
      lntel = space (20)
      lvill = space (15)
      lpera = space (25)
      lmdp = space (30)
      @5,15 say space(6)
      @ 05,38 say space (35)
      @ 07,38 say space (40)
      @ 09,38 say space (15)
      @ 11,38 say space (4)
      @ 13,38 say space (20)
      @ 15,38 say space (25)
      @ 19,38 say space (30)
      @ 18,38 say space(1)
      @ 18,65 say space (5)
      @ 20,38 say space(15)
      @ 21,38 say space(5)
      @ 21,65 say space(5)
      loop
   endif
   if z="C"
      loop
   else
      exit
   endif
enddo
store .f. to lec
store .f. to sbouc
close data
return
**
*
*: EOF: MSCRFR.PRG

