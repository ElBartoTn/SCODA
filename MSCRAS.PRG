*:*********************************************************************
*:
*:      Programme: MSCRAS.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 08/09/91     19:19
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
*** D‚sindentation du programme effectu‚e le  1/ 1/1980
use msfart index msfart
set talk off
set score off
do color with "F"
clea
zz=0
zx=0
ltva = 0
k=0
@1,0
@24,0
do color with "I"
@ 2,20 say " T E N U E   F I C H I E R     A R T I C L E "
@0,0 say nomst
@0,63 say "Gestion De Stock"
do color with "J"
@3,0 to 22,79 double
lnumart = space (16)
ldesig = space (50)
lempl = space (8)
lnuma = space (8)
lstocmin = 0
lprven = 0
lcodef1 = space (9)
lprrev= 0
lqtestk = 0
lpvdet=0
store .t. to sbouc
do while sbouc
*   @ 8,66 to 10,78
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
   store .t. to lec
   do while lec
      do color with "F"
      if zz=0
	 @ 09,27 get lnumart
	 read
	 @ 09,27 say lnumart
	 if lnumart = '                '
	    k=1
	    exit
	 endif
	 seek lnumart
      endif
      if .not. eof()
	 
	 
	 
	 ***** MSMOAS.PRG *****
	 
	 s=0
	 if zx=0
	    ldesig = desig
	    lnumart =numart
	    lprven = prven
	    lstocmin =stocmin
	    lempl = empl
	    lnuma = numa
	    lcodef1 = codef1
	    lprrev = prrev
	    lpvdet  = pvdet
	    lqtestk =qtestk
	    ltva =ctva
	    zx=0
	 endif
	 do color with "I"
	 @ 09,27 say lnumart
	 @ 09,67 say lprven pict "@Z 999 999,999"
	 @ 11,27 say ldesig
	 @ 13,27 say lempl
	 @ 13,67 say lprrev pict "@Z 999 999,999"
	 @ 15,27 say lstocmin pict "9999"
	 @ 15,67 say lqtestk pict "999999"
	 @ 17,27 say lcodef1
	 @ 17,67 say lnuma
	 @ 19,27 say ltva pict '9'
	 @19,67   say lpvdet pict  "@Z 999 999,999"
	 
	 @ 09,67 get lprven pict "@Z 999 999,999"
	 read
	   @ 09,67 SAY LPRVEN PICT "@Z 999 999,999"
	 @ 11,27 get ldesig
	 read
	 @ 11,27 say ldesig
	 @ 13,27 get lempl
	 read
	 @ 13,27 say lempl
	 @ 13,67 get lprrev pict "@Z 999 999,999"
	 read
	 @ 13,67 say lprrev pict "@Z 999 999,999"
	 @ 15,27 get lstocmin pict "@Z 9999"
	 read
	 @ 15,27 say lstocmin pict "9999"
	 @ 15,67 get lqtestk pict "@Z 999999"
	 read
	 @ 15,67 say lqtestk pict "999999"
	 @ 17,27 get lcodef1
	 read
	 @ 17,27 say lcodef1
	 @ 17,67 get lnuma
	 read
	 @ 17,67 say lnuma
	 @ 19,27 get ltva pict '9' range 0,4
	 read
	 @ 19,27 say ltva pict '9'
	 @19,67   say lpvdet pict "@Z 999 999,999"
	 @19,67   get lpvdet pict "@Z 999 999,999"
	 read
	 @19,67   say lpvdet pict "@Z 999 999,999"
	 zz=0
	 
	 
	 do color with "F"
	 zv=" "
	 do while .not. zv$"iIvVrRCc"
	    @24,0
	    @24,0 say "  (I)gnorer ³ (C)orriger  ³ (V)alider  ³  (R)etour au Menu + validation  " get zv pict "!"
	    read
	    @24,0
	 enddo
	 zv=upper(zv)
	 if zv="V"
	    replace numart with lnumart
	    replace desig with ldesig
	    replace empl with lempl
	    replace numa with lnuma
	    replace prven with lprven
	    replace stocmin with lstocmin
	    lcodef1=upper (lcodef1)
	    replace codef1 with lcodef1
	    replace prrev with lprrev
	    replace  pvdet with lpvdet
	    replace qtestk with lqtestk
	    replace ctva with ltva
	    
	    lnumart = space (16)
	    ldesig = space (50)
	    lempl = space (8)
	    lnuma = space (8)
	    lprven = 0
	    lprrev= 0
	    lstocmin = 0
	    lqtestk = 0
	    lpvdet=0
	    lcodef1 = space (9)
	    ltva = 0
	    do color with "I"
	    @ 09,27 say space(16)
	    @ 09,67 say space(11)
	    @ 11,27 say space(50)
	    @ 13,27 say space(8)
	    @ 13,67 say space(12)
	    @ 15,27 say space(9)
	    @ 15,67 say space(9)
	    @ 17,27 say space(9)
	    @ 19,27 say space(9)
	    @ 17,67 say space(8)
	    @19,67 say   space(12)
	    zx=0
	    loop
	 endif
	 if zv="R"
	    replace numart with lnumart
	    replace desig with ldesig
	    replace empl with lempl
	    replace numa with lnuma
	    replace prven with lprven
	    replace stocmin with lstocmin
	    lcodef1=upper (lcodef1)
	    replace codef1 with lcodef1
	    replace prrev with lprrev
	    replace  pvdet with lpvdet
	    replace qtestk with lqtestk
	    replace ctva with ltva
	    k=1
	    exit
	 endif
	 if zv="I"
	    k=1
	    exit
	 endif
	 if zv="C"
	    zx=1
	    zz=1
	    loop
	 endif
	 *
	 loop
      endif
      store .f. to lec
   enddo
   if k=1
      exit
   endif
   @ 09,67 get lprven pict "@Z 999 999,999"
   read
   * @ 09,67 SAY LPRVEN PICT "@Z 999 999,999"
   store .t. to war
   do while war
      @ 11,27 get ldesig
      read
      @ 11,27 say ldesig
      if ldesig ="                    "
	 loop
      endif
      store .f. to war
   enddo
   @ 13,27 get lempl
   read
   @ 13,27 say lempl
   @ 13,67 get lprrev pict "@Z 999 999,999"
   read
   @ 13,67 say lprrev pict "@Z 999 999,999"
   @ 15,27 get lstocmin pict "@Z 9999"
   read
   @ 15,27 say lstocmin pict "9999"
   @ 15,67 get lqtestk pict "@Z 999999"
   read
   @ 15,67 say lqtestk pict "999999"
   @ 17,27 get lcodef1
   read
   @ 17,27 say lcodef1
   @ 17,67 get lnuma
   read
   @ 17,67 say lnuma
   @ 19,27 get ltva pict '9' range 0,4
   read
   @ 19,27 say ltva pict '9'
   if ltva=1
      lpvdet=lprven+((lprven*19)/100)
   else
      if ltva=2
	 lpvdet=lprven+((lprven*29)/100)
      else
	 if ltva=3
         lpvdet=lprven+((lprven*7)/100)
	 else
	 if ltva=4
	 lpvdet=lprven+((lprven*10)/100)
	 else
	 lpvdet=lprven
	 endif
       endif
      endif
   endif
   @19,67   get lpvdet pict "@Z 999 999,999"
   read
   @19,67   say lpvdet pict "@Z 999 999,999"
   @24,0
   x=" "
   do while .not. x$"iIvVrRcC"
      @ 24,0 say " (I)gnorer  ³  (C)orriger  ³ (V)alider + Saisie  ³ (R)etour Menu + Validation" get x pict "!"
      read
      @24,0
   enddo
   x=upper(x)
   if x="V"
      append blank
      replace numart with lnumart
      replace desig with ldesig
      replace empl with lempl
      replace numa with lnuma
      replace prven with lprven
      replace stocmin with lstocmin
      lcodef1=upper (lcodef1)
      replace codef1 with lcodef1
      replace prrev with lprrev
      replace  pvdet with lpvdet
      replace qtestk with lqtestk
      replace ctva with ltva
      lnumart = space (16)
      lempl = space (8)
      lnuma = space (8)
      lstocmin = 0
      lprven = 0
      lcodef1 = space (9)
      lprrev= 0
      lqtestk = 0
      ltva = 0
      lpvdet=0
      do color with "I"
      @ 09,27 say space(16)
      @ 09,67 say space(11)
      @ 11,27 say space(50)
      @ 13,27 say space(9)
      @ 13,66 say space(12)
      @ 15,27 say space(9)
      @ 15,66 say space(9)
      @ 17,27 say space(9)
      @ 17,67 say space(9)
      @ 19,27 say space(9)
      @19,67   say space(12)
      *       STORE .T. TO LEC
      loop
   endif
   if x="R"
      append blank
      replace numart with lnumart
      replace desig with ldesig
      replace empl with lempl
      replace numa with lnuma
      replace prven with lprven
      replace stocmin with lstocmin
      lcodef1=upper (lcodef1)
      replace codef1 with lcodef1
      replace prrev with lprrev
      replace  pvdet with lpvdet
      replace qtestk with lqtestk
      replace ctva with ltva
      exit
   endif
   
   
   if x="C"
      loop
   else
      exit
   endif
   
   
   
   store .f. to sbouc
enddo
close data
return
***
**
*
*: EOF: MSCRAS.PRG
