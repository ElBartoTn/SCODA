* Indentation du programme effectu‚e le  1/ 1/1980
*****  MSMVTC.PRG  ****
SET TALK OFF
SET SCORE OFF
SET DATE FRENCH
sele 1
		use msfmvt index msfmvt 
sele 2
use msfart index msfart
	L = 7
	LJJ = 0
	LMM = 0
	LAA = 0
zz=1
K=0
LGN=0
wnumb=space(8)
	LNUMART = SPACE(16)
	LNUMA9 = SPACE(16)
	LNUMB = SPACE(8)
	LNUMF = SPACE(8)
	LQTE = 0
	LVAL = 0
	LVALT = 0

CLEAR
*************************************************
**********           GRILLE         *************
store .T. to znum
do while znum
CLEA

SET COLO TO /W
@1,0 SAY SPACE(80)
@24,0 SAY SPACE(80)
	@ 1,21 SAY "M O D I F I C A T I O N    B O N    D' A C H A T"
SET COLO TO W
	set colo to gr/r
@0,0 SAY SPACE(80)
@0,0 SAY " E. T. E. L. "
@0,64 SAY "Gestion De Stock"
	set colo to w	
@4,0 TO 22,79 doUBLE

sele 1
@ 10,10 SAY 'Donner Le Numero Du Bon D achat    : '
@ 12,10 SAY 'Donner Le Numero De Ligne          : '
WNUMB=SPACE(8)
wlig=0
@ 10,45 get wnumb
read
@ 10,45 say wnumb
IF WNUMB=SPACE(8)
    EXIT
ENDIF
@ 12,45 get wlig 
read
@ 12,45 say wlig  
IF Wlig=0
    EXIT
ENDIF
a=wnumb+str(wlig,2)
SEEK a     
 if eof()
         SET COLO TO /W
         @24,0
         	    B = ' '
         @ 24,30 SAY "No.  Bon INEXISTANT !!! " GET B
         READ
         @24,0
         SET COLO TO W
         	    wnumb ='        '
         @3,65 SAY SPACE(8)
         LOOP
  endif
 @ 10,10 SAY SPACE (65)


*************************************************
**********  SAISIE  DE  LA  GRILLE   ************

	@ 3,2 SAY 'date/entree :'
	@ 3,17 SAY '/'
	@ 3,20 SAY '/'
	@ 3,31 SAY 'No FACTURE : '
	@ 3,55 SAY 'No BON ACHAT : '
	STORE .T. TO SBOUC
	STORE .T. TO LEC
	@ 05,02 SAY 'Lg     Ref.Art    '
	@ 05,4 SAY '³'
	@ 05,21 SAY '³'
	@ 05,27 SAY '  Designation'
	@ 05,46 SAY '³'
	@ 05,47 SAY 'Quantite'
	@ 05,55 SAY '³'
	@ 05,56 SAY 'P. Revient'
	@ 05,66 SAY '³'
	@ 05,70 SAY 'Valeur   '
@6,1 TO 6, 78
	@ 06,4 SAY  'Å'
	@ 06,21 SAY  'Å'
	@ 06,46 SAY 'Å'
	@ 06,55 SAY  'Å'
	@ 06,66 SAY   'Å'

	@ 04,4 SAY  'Ñ'
	@ 04,21 SAY  'Ñ'
	@ 04,46 SAY 'Ñ'
	@ 04,55 SAY  'Ñ'
	@ 04,66 SAY   'Ñ'

@6,0 SAY "Ç"
@6,79 SAY   "¶"

L=7
do WHILE L< 22
   @L,4 SAY "³"
   @L,21 SAY "³"
   @L,46 SAY "³"
   @L,55 SAY "³"
   @L,66 SAY "³"
   L=L+1
ENDdo
@22,4 SAY "Ï"
@22,21 SAY "Ï"
@22,46 SAY "Ï"
@22,55 SAY "Ï"
@22,66 SAY "Ï"



SET COLO TO /W
rep=" "
set colo to w
	@ 3,15 SAY JJ PICTURE '@z 99'
	@ 3,17 SAY '/'
	@ 3,18 SAY MM PICTURE '@z 99'
	@ 3,20 SAY '/'
	@ 3,21 SAY AA PICTURE '@z 99'
         	@ 3,44 SAY NUMF
         	@ 3,70 SAY NUMB
	
       
      @ L,02 SAY LG PICT '@Z 99'

      @ L,05 SAY NUMA9
nart=numa9
sele 2
seek nart
      	LDESIG = DESIG
         	@ L,22 SAY SUBSTR(LDESIG,1,24)
sele 1
         
         	@ L,47 say QTE PICT '@z 999 999'
         
         
         	@ L,56 SAY prev PICT '@z 99 999,999'
 
	LVAL = QTE * PREV
	LVALT = LVALT + LVAL

         	@ L,67 SAY LVAL PICT '@z 999 999,999'
         	@ 23,67 SAY LVALT PICT '@z 999 999,999'
         




         do WHILE .NOT. ZREP$"oOnN"
            @ 24,0 SAY '  Autre  Consultation  (O/N) ' get zrep
            READ
            @ 24,0
         ENDdo
         SET COLO TO W
       IF UPPER(ZREP)='O'
            LOOP
       ELSE
		STORE .F. TO ZNUM
       ENDIF
ENDDO

CLEA ALL
do STC03
**
*
