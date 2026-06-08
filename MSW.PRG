*** D‚sindentation du programme effectu‚e le  1/ 1/1980
	USE MSFART INDEX MSfART
SET TALK OFF
SET SCORE OFF
CLEA
        SET COLO TO /W
	ZZ=0
	ZX=0
	LTVA = 0
	K=0
        @1,0              
        @24,0               
	@ 1,15 SAY "T E N U    F I C H I E R     A R T I C L E "
        SET COLO TO W
	set colo to gr/r
        @0,0              
        @ 0,0 SAY  nomst
        @0,63 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
	LNUMART = SPACE (16)
	LDESIG = SPACE (30)
	LEMPL = SPACE (8)
	LNUMA = SPACE (8)
	LSTOCMIN = 0
	LPRVEN = 0
	LCODEF1 = SPACE (9)
	LPRR= 0
	LQTESTK = 0
        set colo to /w
	@ 09,67 SAY space(11)
	set colo to w
STORE .T. TO SBOUC
DO WHILE SBOUC
        @ 9,06 SAY  'REFERENCE        : '
        @ 8,66 to 10,78
	@ 09,45 SAY 'PRIX DE VEN  H TVA : '
	@ 11,45 SAY 'PRIX DE VEN  TTC   : '
**	@ 11,06 SAY 'QUANTITE EN STOCK  : '
	@ 13,06 SAY 'CODE TVA         : '
	@ 15,06 SAY 'Nø ACHAT         : '
STORE .T. TO LEC
DO WHILE LEC

IF ZZ=0
	LNUMART = SPACE (16)
	@ 09,27 SAY LNUMART
@ 09,27 GET LNUMART
READ
@ 09,27 SAY LNUMART
IF LNUMART = '                '
	K=1
	EXIT
ENDIF
SEEK LNUMART
ENDIF
     IF .NOT. EOF()



***** MSMOAS.PRG *****

S=0
IF ZX=0
	Lnumart =numart
	Lnuma =numa
	Lprven = prven
IF CTVA = 1
ZZA =(PRVEN * 18) / 100
	LPRR = PRVEN + ZZA
endif
if ctva = 2
ZZA =(PRVEN * 29) / 100
	LPRR = PRVEN + ZZA
ENDIF
if ctva = 3
ZZA =(PRVEN * 6) / 100
	LPRR = PRVEN + ZZA
ENDIF
if ctva = 4
ZZA =(PRVEN * 10) / 100
	LPRR = PRVEN + ZZA
ENDIF
IF CTVA = 0
	LPRR = PRVEN
ENDIF
	LQTESTK =QTESTK
	LTVA =CTVA
	ZX=0
ENDIF
        
	@ 09,27 SAY LNUMART
	@ 09,67 SAY LPRVEN PICT "@Z 999 999,999"
	@ 11,67 SAY LPRR PICT "@Z 999 999,999"
***	@ 11,26 SAY LQTESTK PICT "999999"
	@ 13,26 SAY LTVA PICT '9'
	@ 15,26 SAY LNUMA        

SET COLO TO /W
zv=" "
@24,0
@24,0 SAY "                 Taper une touche pour continuer                 " get zv pict "!"
read
   if zv="q" .or. zv="Q"
        SET COLO TO W
  	@ 11,06 SAY 'QUANTITE EN STOCK  : '
	@ 11,26 SAY LQTESTK PICT "999999"
        SET COLO TO /W
       zv=" "
@24,0 SAY "                 Taper une touche pour continuer                 " get zv pict "!"
	read
        SET COLO TO W
  	@ 11,06 SAY '                     '
	@ 11,26 SAY "        "
  endif
@24,0
SET COLO TO W

	LEMPL = SPACE (8)
	LNUMA = SPACE (8)
	LPRVEN = 0
	LPRR= 0
	LSTOCMIN = 0
	LQTESTK = 0
	LCODEF1 = SPACE (9)
	LTVA = 0

	@ 09,27 SAY SPACE(16)
	@ 09,67 SAY SPACE(11)   
	@ 11,26 SAY SPACE(8)
	@ 11,67 SAY SPACE(12)                   
	@ 13,26 SAY ' '
	@ 15,26 SAY SPACE(12)                   
	ZX=0

	 LOOP
	endif
SET COLO TO /W
zv=" "
@24,0
@24,0 SAY "       ARTICLE INEXSISTANT  Taper une touche pour continuer       " get zv pict "!"
read
@24,0
SET COLO TO W
LOOP
STORE .F. TO LEC
ENDDO

STORE .F. TO SBOUC
ENDDO
close data
return
***
**
*

