SET TALK OFF
SET SCOR OFF
CLEA
	L1 = '---------------------------------------------------------------------------------------------------------------------------'
	L = 66
CTRP = 0
WREP=0
WVILL=SPACE(15)
WZONE=0
	REP1 = SPACE (1)
        SET COLO TO GR/R
	@ 0,0 say chr(15)
        @0,0 SAY nomst
	@ 0,63 SAY 'GESTION DE STOCK'
        SET COLO TO
        SET COLO TO /W
        @2,0
        @24,0
	@ 2,25 SAY 'EDITION   DES   FICHES   CLIENTS'
        SET COLO TO W
        @8,14 TO 21,69
        @5,0 TO 23,79
	@ 10,19 SAY 'EDITION DES FICHES CLIENTS PAR VILLE.....(1)'
	@ 12,19 SAY 'EDITION DES FICHES CLIENTS PAR ZONE......(2)'
	@ 14,19 SAY 'EDITION TOTALE DES FICHES CLIENTS........(3)'
	@ 16,19 SAY 'RETOUR AU MENU SUPERIEUR ................(4)'
	@ 18,40 SAY 'VOTRE CHOIX S.V.P......>'
	@ 18,65 GET WREP PICTURE '@Z 9' RANGE 1,4
	READ
	IF WREP = 4
***        CLEA ALL
        return
	ENDIF
	IF WREP = 1
	@ 20,19 SAY 'ENTRER LIBELLE VILLE : '
	@ 20,42 GET WVILL
	READ
	@ 20,42 SAY WVILL
	ENDIF
	IF WREP = 2
	@ 20,19 SAY 'Donner La Zone       : '
	@ 20,42 GET WZONE
	READ
	@ 20,42 SAY WZONE
	ENDIF

USE MSFCLI index msfcli

SET PRIN ON
SET DEVICE TO PRINT
@0,0 SAY CHR(15)
STORE .T. TO SBOUC
DO WHILE SBOUC
	DO WHILE .NOT. EOF()
	IF L > 58
	CTRP = CTRP + 1
	@ 01,02 SAY NOMST
	@ 01,107 SAY 'GESTION DE STOCK'
	@ 2,55 SAY 'EDITION DES FICHES CLIENTS'
	@ 2,112 SAY 'PAGE : '
	@ 2,118 SAY CTRP PICTURE '9999'
	IF WREP = 1
	@ 3,10 SAY WVILL
	ENDIF
	@ 03,1 SAY L1
	@ 04,01 SAY ':'
	@ 04,02 SAY 'REFERENCE'
	@ 04,11 SAY ':'
	@ 04,22 SAY 'CLIENT'
	@ 04,40 SAY ':'
	@ 04,53 SAY 'ADRESSE'
	@ 04,73 SAY ':'
	@ 04,80 SAY 'VILLE'
	@ 04,94 SAY ':'
	@ 04,96 SAY 'No TEL. '
	@ 04,105 SAY ':'
	@ 04,108 SAY 'Limite Credit'
	@ 04,123 SAY ':'
	*@ 04,120 SAY 'Chif Affaires'
	*@ 04,136 SAY ':'
        @ 05,1 SAY L1
	L =6
	ENDIF
	IF WREP = 1
	   IF WVILL <> VILL
	      SKIP
	      LOOP
	   ENDIF
	ENDIF
	IF WREP = 2
	   IF WZONE <> ZN
	      SKIP
	      LOOP
	   ENDIF
	ENDIF
	@ L,01 SAY ':'
	@ L,02 SAY REFC
	@ L,11 SAY ':'
	@ L,13 SAY CLIE
	@ L,40 SAY ':'
	@ L,42 SAY ADRE
	@ L,73 SAY ':'
	@ L,75 SAY VILL
	@ L,94 SAY ':'
	@ L,96 SAY NTEL
	@ L,105 SAY ':'
	@ L,107 SAY CHAFEC PICTURE '@Z 99999999999,999'
	@ L,123 SAY ':'
	SKIP
	L=L+1
   ENDDO
        @L, 01 SAY L1
	@ L,01 SAY '    '
     STORE .F. TO SBOUC
ENDDO
SET PRINT OFF
SET DEVICE TO SCREEN
close data
return
***
*

