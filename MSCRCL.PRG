*:*********************************************************************
*:
*:      Programme: MSCRCL.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 08/14/91     13:27
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: CHR()          (function  in ?)
*:               : REPLICATE()    (function  in ?)
*:               : SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : UPPER()        (function  in ?)
*:
*:        Utilise: MSFCLI.DBF     
*:
*:          Index: MSFCLI.IDX
*:
*:   Document‚ le: 04/09/93 at 16:53               FoxDoc  version 1.0
*:*********************************************************************
** D‚sindentation du programme effectu‚e le  1/ 1/1980
set talk off
set scor off
use msfcli index msfcli
do color with "F"
clear
k=0
zz=0
@0,0 to 24,78 double
lcod=" "
s=0
do color with "I"
@ 3,23 say " TENU   DES   FICHES   CLIENTS "
@1,3 say nomst
@1,60 say " Gestion Client  "
do color with "J"
@4,0 say chr(204)+ replicate(chr(205),77)+ chr(185)
@6,0 say chr(204)+ replicate(chr(205),77)+ chr(185)
lrefc = 0
lcpo = 0
lclie = space (35)
ladre = space (40)
lntel = space (20)
lvill = space (15)
lpera = space (25)
lmdp = space (30)
ltva = 0
lru=space(1)
lrembl=0
lremfa=0
lchafec=0
store .t. to sbouc
do while sbouc
   do color with "J"
   @ 5,02 say 'REF. CLIENT :'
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
   @18,22 say 'CLIENT  (R/U) :'
   @18,50 say 'T V A (0/1) :'
   @19,22 say 'MODE PAYEMENT :'
   @20,22 say 'LIMITE CREDIT :'
   @21,22 say 'REMISE / B.L  :'
   @21,50 say 'REMISE / FACT :'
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
         @ 05,15 say lrefc pict '@Z 999999'
         if lrefc = 0
            k=1
            exit
         endif
         seek lrefc
      endif
      if .not. eof()
         
         if zz=0
            store clie to lclie
            store adre to ladre
            store ntel to lntel
            store cpo  to lcpo
            store vill to lvill
            store pera to lpera
            store mdp to lmdp
            store chafec to lchafec
            store tva to ltva
            store natcli to lru
            store remisebl to lrembl
            store remisefa to lremfa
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
         @ 12,02 say 'nature  client R'
         @ 13,02 say '  ( REVENDEUR )'
         @ 14,02 say 'nature  client U'
         @ 15,02 say ' ( UTILISATEUR )'
         @ 18,38 get lru
         read
         @ 18,38 say lru
         @ 10,01 clear to 17,19
         @ 10,01 to 17,19
         @ 12,02 say 'TVA=1 client paie'
         @ 13,02 say 'la valeur ajoute‚'
         @ 14,02 say 'TVA=0  client est'
         @ 15,02 say 'exempt‚ du T.V.A'
         @ 18,65 get ltva pict '9' range 0,1
         read
         @ 18,65 say ltva pict '9'
         @ 10,01 clear to 17,19
         @ 19,38 get lmdp
         read
         @ 19,38 say lmdp
         @ 20,38 get lchafec pict '@Z 99999999,999'
         read
         @ 20,38 say lchafec pict '@Z 99999999,999'
         @ 21,38 get lrembl  pict '99.99'
         read
         @ 21,38 say lrembl  pict '99.99'
         @ 21,65 get lremfa  pict '99.99'
         read
         @ 21,65 say lremfa  pict '99.99'
         zz=0
         h=" "
         do while .not. h$"cCvVIi"
            @23,2 say "     (I)gnorer      ³       (V)alidder       ³       (C)orriger     " get h pict "!"
            read
         enddo
         @23,2 say "                                                                          "
         h=upper(h)
         
         
         if h="V"
            replace refc with lrefc
            lclie=upper (lclie)
            replace clie with lclie
            ladre=upper (ladre)
            replace adre with ladre
            replace cpo with lcpo
            lntel=upper (lntel)
            replace ntel with lntel
            lvill=upper (lvill)
            replace vill with lvill
            lpera=upper (lpera)
            replace pera with lpera
            lmdp=upper (lmdp)
            replace mdp with lmdp
            replace chafec with lchafec
            replace tva with ltva
            replace remisebl with lrembl
            replace remisefa with lremfa
            replace natcli   with lru
            zz=0
            lrefc = 0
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
   @ 12,02 say 'nature  client R'
   @ 13,02 say '  ( REVENDEUR )'
   @ 14,02 say 'nature  client U'
   @ 15,02 say ' ( UTILISATEUR )'
   @ 18,38 get lru
   read
   @ 18,38 say lru
   @ 10,01 clear to 17,19
   @ 10,01 to 17,19
   @ 12,02 say 'TVA=1 client paie'
   @ 13,02 say 'la valeur ajoute‚'
   @ 14,02 say 'TVA=0  client est'
   @ 15,02 say 'exempt‚ du T.V.A'
   @ 18,65 get ltva pict '9' range 0,1
   read
   @ 18,65 say ltva pict '9'
   @ 10,01 clear to 17,19
   @ 19,38 get lmdp
   read
   @ 19,38 say lmdp
   @ 20,38 get lchafec pict '@Z 99999999,999'
   read
   @ 20,38 say lchafec pict '@Z 99999999,999'
   @ 21,38 get lrembl  pict '99.99'
   read
   @ 21,38 say lrembl  pict '99.99'
   @ 21,65 get lremfa  pict '99.99'
   read
   @ 21,65 say lremfa  pict '99.99'
   z=" "
   do while .not. z$"IicCvV"
      @23,2 say " (I)gnorer   ³  (V)alidder + Autre Creation ³  (C)orriger   " get z pict "!"
      read
   enddo
   @23,2 say "                                                                "
   z=upper(z)
   if z="V"
      append blank
      replace refc with lrefc
      lclie=upper (lclie)
      replace clie with lclie
      ladre=upper (ladre)
      replace adre with ladre
      replace cpo with lcpo
      lntel=upper (lntel)
      replace ntel with lntel
      lvill=upper (lvill)
      replace vill with lvill
      lpera=upper (lpera)
      replace pera with lpera
      replace mdp with lmdp
      replace tva with ltva
      replace remisebl with lrembl
      replace remisefa with lremfa
      replace natcli   with lru
      lrefc = 0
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









*: EOF: MSCRCL.PRG

