* Indentation du programme effectu‚e le  1/ 1/1980
*****  MSMVTS.PRG  ****
SET TALK OFF
SET SCORE OFF
SET DATE FRENCH
	L = 7
	LJJ = 0
	LMM = 0
	LAA = 0
zz=1
K=0

CLEAR
*************************************************
**********           GRILLE         *************

SET COLO TO /W
@1,0              
@24,0 
	@ 1,21 SAY "S A I S I E    D E S   M O U V E M E N T S "
SET COLO TO W
	set colo to gr/r
@0,0              
@0,0 SAY " E T E L "
@0,63 SAY "Gestion De Stock"
	set colo to w	
@4,0 TO 22,79 DOUBLE

*************************************************
**********  SAISIE  DE  LA  GRILLE   ************

	@ 3,4 SAY 'JOURNEE du : '
	STORE .T. TO SBOUC
	STORE .T. TO LEC
	@ 05,04 SAY 'NUM.ART'
	@ 05,11 SAY '³'
	@ 05,12 SAY 'CODE.MVT'
	@ 05,20 SAY '³'
	@ 05,21 SAY 'DATE.MVT'
	@ 05,29 SAY '³'
	@ 05,30 SAY 'QUANTITE'
	@ 05,38 SAY '³'
	@ 05,46 SAY 'N.BL/ENTREE   '
	@ 05,69 SAY '³'
	@ 05,71 SAY '[D/M]'
@6,1 TO 6, 78
	@ 06,11 SAY  'Å'
	@ 06,20 SAY 'Å'
	@ 06,29 SAY  'Å'
	@ 06,38 SAY   'Å'
	@ 06,69 SAY 'Å'

	@ 04,11 SAY  'Ñ'
	@ 04,20 SAY 'Ñ'
	@ 04,29 SAY  'Ñ'
	@ 04,38 SAY   'Ñ'
	@ 04,69 SAY 'Ñ'

@6,0 SAY "Ç"
@6,79 SAY   "¶"

L=7
DO WHILE L< 22
   @L,11 SAY "³"
   @L,20 SAY "³"
   @L,29 SAY "³"
   @L,38 SAY "³"
   @L,69 SAY "³"
   L=L+1
ENDDO
@22,11 SAY "Ï"
@22,20 SAY "Ï"
@22,29 SAY "Ï"
@22,38 SAY "Ï"
@22,69 SAY "Ï"



SET COLO TO /W
rep=" "
do while .not. rep$"oOnN"
   	@ 24,10 SAY " Fin Saisie   [o/n]  : "  get rep pict "!"
   	READ
   @24,0
enddo
set colo to w
	IF REP = 'O'
	  K=1
	  EXIT
	ENDIF
	@ 3,15 GET LJJ PICTURE '99' RANGE 1,31
	READ
	@ 3,15 SAY LJJ PICTURE '99'
	@ 3,17 SAY '/'
	@ 3,18 GET LMM PICTURE '99' RANGE 1,12
	READ
	@ 3,18 SAY LMM PICTURE '99'
	@ 3,20 SAY '/'
	@ 3,21 GET LAA PICTURE '99'
	READ
	@ 3,21 SAY LAA PICTURE '99'
	LNUMART = SPACE(6)
	LNUMA9 = SPACE(7)
	LNUMB = SPACE(6)
	LQTE = 0
LCODE=" "
	CST = SPACE (1)
L=7
STORE .T. TO SBOUC
DO WHILE SBOUC
   STORE .T. TO LEC
   DO WHILE LEC
      	USE MSFART 
      @ L,04 GET LNUMART
      READ
      @ L,04 SAY LNUMART
      IF LNUMART = '      '
         STORE .F. TO LEC
         	       STORE .F. TO SBOUC
         	       USE
         	       RETURN
      ENDIF
      	STORE .T. TO CODES
      	DO WHILE CODES
      	@ L,73 GET CST
      	READ
      	@ L,73 SAY CST
      	IF CST <> 'M'
      	  IF CST <> 'D'
      	    LOOP
      	  ENDIF
      	ENDIF
      	STORE .F. TO CODES
      	ENDDO
      	CST=UPPER(CST)
      	CLEART=LNUMART+CST
      SEEK CLEART
      IF EOF()
         SET COLO TO /W
         @24,0
         	    B = ' '
         @ 24,30 SAY "ARTICLE N 'EXISTE PAS !!! " GET B
         READ
         @24,0
         SET COLO TO W
         	    LNUMART ='      '
         @L,4 SAY SPACE(6)
         CST=" "
         @L,73 SAY SPACE(1)
         LOOP
      ENDIF
      	LNUMA9 = CLEART
      	LDESIG = DESIG
      	LCUNIT = CUNIT
      	LPRUNIT = PRUNIT
      	LSTOCMIN = STOCMIN
      	LCODEF1 = CODEF1
      	LCODEF2 = CODEF2
      	LCODEF3 = CODEF3
      	LQTESTK = QTESTK
      	LVAL = VAL
      	DO WHILE .NOT. LCODE$"EeSs"
      	@ L,15 GET LCODE
      	READ
      	@ L,15 SAY LCODE
      	ENDDO
      	@ L,21 SAY LJJ PICTURE '99'
      	@ L,23 SAY '/'
      	@ L,24 SAY LMM PICTURE '99'
      	@ L,26 SAY '/'
      	@ L,27 SAY LAA PICTURE '99'
      STORE .T. TO NAR
      DO WHILE NAR
         
         	@ L,31 GET LQTE PICT '@z 999 999'
         	READ
         	@ L,31 SAY LQTE PICT '@z 999 999'
         
         
         IF LQTE<=0
            LOOP
         ENDIF
         
         
         IF LCODE="S"
            IF LQTESTK < LQTE
               	
               SET COLO TO /W
               @24,0
               @ 24,0 SAY "La Quantite en Stock est Inferieure a La Quantite Sortie ³QTE en Stock =        )"
               	    @ 24,70 SAY LQTESTK
               READ
               @ 24,0
               SET COLO TO W
               	      LQTE=0
               	      LOOP
            ENDIF
         ENDIF
         STORE  .F. TO NAR
         	ENDDO
         	STORE .T. TO NUM
         	DO WHILE NUM
         	@ L,47 GET LNUMB
         	READ
         	@ L,47 SAY LNUMB
         	IF LNUMB = '  '
         	   LOOP
         	ENDIF
         	STORE .F. TO NUM
         	ENDDO
         	STORE .T. TO MESS
         	DO WHILE MESS
         SET COLO TO /W
         ZREP=" "
         DO WHILE .NOT. ZREP$"RrCcVv"
            @ 24,0 SAY '  (C)ORRIGER   ³  (V)alider + Autre Saisie  ³   (R)etour au Menu + Validation' GET ZREP PICT "!"
            READ
            @ 24,0
         ENDDO
         SET COLO TO W
         ZREP=UPPER(ZREP)
         IF ZREP="R"
            	      K=1
            	   ENDIF
            
            IF ZREP = "R" .OR. ZREP="V"
               	IF LCODE = 'E'
               	  LQTESTK = LQTESTK + LQTE
               	ELSE
               	      LQTESTK=LQTESTK-LQTE
            ENDIF
            
            	CLEART=UPPER (CLEART)
            
            	REPLACE NUMART WITH CLEART
            	LDESIG=UPPER (LDESIG)
            	REPLACE DESIG WITH LDESIG
            	LCUNIT=UPPER (LCUNIT)
            	REPLACE CUNIT WITH LCUNIT
            	REPLACE PRUNIT WITH LPRUNIT
            	REPLACE STOCMIN WITH LSTOCMIN
            	LCODEF1=UPPER (LCODEF1)
            	REPLACE CODEF1 WITH LCODEF1
            	LCODEF2=UPPER (LCODEF2)
            	REPLACE CODEF2 WITH LCODEF2
            	LCODEF3=UPPER (LCODEF3)
            	REPLACE CODEF3 WITH LCODEF3
            REPLACE QTESTK WITH LQTESTK
            	REPLACE VAL WITH LVAL
            	USE
            	USE MSFMVT
            APPEND BLANK
            	LNUMA9 = CLEART
            	LNUMA9=UPPER(LNUMA9)
            	REPLACE NUMA9 WITH LNUMA9
            	LNUMB=UPPER(LNUMB)
            	REPLACE NUMB WITH LNUMB
            	LCODE=UPPER(LCODE)
            	REPLACE CODE WITH LCODE
            	REPLACE JJ WITH LJJ
            	REPLACE MM WITH LMM
            	REPLACE AA WITH LAA
            	REPLACE QTE WITH LQTE
            
            	   IF K=1
            
            	USE
            STORE .F. TO LEC
            EXIT
         ENDIF
         USE
         L=L+1
         LOOP
         
      ENDIF
      IF ZREP="C"
         		LOOP
      ENDIF
      
      
      
      ***********VALIDATION*********
      	  L=7
      DO WHILE L< 22
         @L,1 SAY SPACE(9)
         @L,12 SAY SPACE(7)
         @L,21 SAY SPACE(7)
         @L,39 SAY SPACE(30)
         @L,70 SAY SPACE(8)
         L=L+1
      ENDDO
      STORE .F. TO LEC
   ENDDO
   IF K=1
      EXIT
   ENDIF
   STORE .F. TO SBOUC
ENDDO
CLEA ALL
DO STC01
**
*
IF ZREP = 'C'
   STORE .T. TO ART
   DO WHILE ART
      
      @ L,04 GET LNUMART
      READ
      @ L,04 SAY LNUMART
      
      	@ L,73 GET CST
      	READ
      	@ L,73 SAY CST
      	 CST=UPPER(CST)
      CLEART=LNUMART+CST
      SEEK CLEART
      IF EOF()
         SET COLO TO /W
         @24,0
         @ 24,30 SAY "ARTICLE N 'EXISTE PAS !!! "
         READ
         @24,0
         SET COLO TO W
         LNUMART="      "
         @L,4 SAY SPACE(6)
         CST=" "
         @L,73 SAY SPACE(1)
         LOOP
      ENDIF
      STORE  .F. TO ART
   ENDDO
   STORE  .T. TO WAR
   DO WHILE WAR
      	@ L,15 GET LCODE
      	READ
      	@ L,15 SAY LCODE
      IF LCODE<> "S"
         IF LCODE<> "E"
            @L,15 SAY SPACE(1)
            LOOP
         ENDIF
      ENDIF
      STORE .F. TO WAR
   ENDDO
   STORE  .T. TO VAR
   DO WHILE VAR
      	@ L,31 GET LQTE PICT '@z 999 999'
      	READ
      	@ L,31 SAY LQTE PICT '@z 999 999'
      
      IF LQTE<=0
         LOOP
      ENDIF
      IF LCODE="S"
         
         IF LQTESTK < LQTE
            	
            SET COLO TO /W
            @24,0
            @ 24,0 SAY "La Quantite en Stock est Inferieure a La Quantite Sortie ³QTE en Stock =        )"
            	    @ 24,70 SAY LQTESTK
            READ
            @ 24,0
            SET COLO TO W
            	      LQTE=0
            	      LOOP
         ENDIF
      ENDIF
      STORE  .F. TO VAR
   ENDDO
   	@ L,47 GET LNUMB
   	READ
   	@ L,47 SAY LNUMB
   LOOP
   
ENDIF
STORE .F. TO MESS
ENDDO
IF ZZ=1
LNUMART="      "
	LQTE = 0
LCODE=SPACE(1)
	CST = SPACE (1)
LNUMB="         "

ZZ=0
LOOP
ENDIF
