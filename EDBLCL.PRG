****
SET TALK OFF 
SET SCOR OFF	
CLEA
wch = 0
sol = 0
totgd = 0
totgc = 0
sol1 = 0
wsol1 = 0
wsol = 0
L1 = '--------------------------------------------------------------------------------------------------------------------------------------'
	L = 66
CTRP = 0
WREP=0
WVILL=SPACE(15)
	REP1 = SPACE (1)
	SET COLO TO GR/R
	@0,0
	@ 0,0 SAY NOMST
	@ 0,63 SAY 'GESTION DE STOCK'
	SET COLO TO
	SET COLO TO /W
	@2,0
	@24,0
	@ 2,25 SAY 'EDITION   BALANCE CLIENT DU  '
	@ 2,55 Say date()
	SET COLO TO 
 	@4,0 TO 22,79 DOUBLE
	@8,15 TO 20,69
	@ 10,25 SAY 'EDITION   EN COUR '
USE MSFCLI INDEX MSFCLI
SET DEVICE TO PRINT
@ 0,0 SAY CHR(15)
STORE .T. TO SBOUC
DO WHILE SBOUC
	DO WHILE .NOT. EOF()
IF CHAFEP = 0 .AND. AVREP = 0 .AND. PAYEP = 0 .AND. CHAFEC = 0 .AND. AVREC = 0 .AND. PAYEC = 0
	SKIP
	LOOP
ENDIF
	IF L > 58
	CTRP = CTRP + 1
	@ 01,02 SAY NOMST
	@ 01,110 SAY 'GESTION DE STOCK'
	@ 2,25 SAY 'EDITION BALANCE CLIENT  DU  '
	@ 2,55 SAY DATE()
	@ 3,110 SAY 'PAGE : '
	@ 3,117 SAY CTRP PICTURE '9999'
	@ 04,1 SAY L1
	@ 05,01 SAY '!'
	@ 05,02 SAY 'REF. CL. !CLE'
	@ 05,16 SAY '!'
	@ 05,22 SAY 'NOM CLIENT '
	@ 05,44 SAY '!'
	@ 05,45 SAY 'CUMUL DEBIT'
	@ 05,61 SAY '!'
	@ 05,63 SAY 'CUMUL CREDIT'
	@ 05,79 SAY '!'
	@ 05,81 SAY 'SOLDE DEBIT'
	@ 05,99 SAY '!'
	@ 05,101 SAY 'SOLDE CREDIT'
	@ 05,117 SAY '!'
	@ 05,119 SAY 'OBSERVATION'
	@ 05,135 SAY '!'
	@ 06,1 SAY L1
	L = 7
	ENDIF
	@ L,02 SAY REFC
	@ L,18 SAY CLIE
	@ L,61 SAY '!'
	@ L,79 SAY '!'
	if chafep # 0 .or. avrep # 0 .or. payep # 0
	@ L,01 SAY '!'
	@ L,11 SAY '!'
	@ L,16 SAY '!'
	@ L,44 SAY '!'
	wch = chafep -avrep
	@ L,45 SAY  wch pict '@z 999 999 999,999'

	@ L,63 SAY  payep pict '@z 999 999 999,999'
	sol = wch - payep
	if sol < 0
	sol1 = sol *(-1)
	@ L,101 SAY  sol1 pict '@z 999 999 999,999'
	else
	@ L,81 SAY  sol pict '@z 999 999 999,999'
	endif
	totgd = totgd + wch
	totgc = totgc + sol
	wch = 0
	sol1 = 0
	sol = 0
	@ L,99 SAY '!'
	@ L,117 SAY '!'
	@ L,135 SAY '!'
	l=l+1
	endif
	if chafec # 0 .or. avrec # 0 .or. payec # 0
	@ L,01 SAY '!'
	@ L,02 SAY '         !   '
	@ L,16 SAY '!'
	@ L,44 SAY '!'
	wch = chafec -avrec
	@ L,45 SAY  wch pict '@z 999 999 999,999'
	@ L,61 SAY '!'
	@ L,63 SAY  payec pict '@z 999 999 999,999'
	sol = wch - payec
	if sol < 0
	sol1 = sol *(-1)
	@ L,101 SAY  sol1 pict '@z 999 999 999,999'
	else
	@ L,81 SAY  sol pict '@z 999 999 999,999'
	endif
	totgd = totgd + wch
	totgc = totgc + sol
	wch = 0
	sol1 = 0
	sol = 0
	@ L,79 SAY '!'
	@ L,99 SAY '!'
	@ L,117 SAY '!'
	@ L,135 SAY '!'
	L=L+1
	endif
	@ L,01 SAY L1
	SKIP
	L=L+1
   ENDDO
	@ L,01 SAY '!'
	@ L,16 SAY '!'
	@ L,22 SAY ' TOTAUX   BALANCE '
	@ L,44 SAY '!'
	@ L,45 SAY  totgd pict '@z 999 999 999,999'
	@ L,63 SAY  totgc pict '@z 999 999 999,999'
	@ L,61 SAY '!'
	@ L,79 SAY '!'
	@ L,99 SAY '!'
	@ L,117 SAY '!'
	@ L,135 SAY '!'
	l=l+1
	@ L,01 SAY '!'
	@ L,16 SAY '!'
	@ L,22 SAY ' SOLDE  CLIENT  '
	@ L,44 SAY '!'
	WSOL = TOTGD -TOTGC
	if wsol < 0
	wsol1 = wsol *(-1)
	@ L,101 SAY  wsol1 pict '@z 999 999 999,999'
	else
	@ L,81 SAY  wsol pict '@z 999 999 999,999'
	endif
	@ L,61 SAY '!'
	@ L,79 SAY '!'
	@ L,99 SAY '!'
	@ L,117 SAY '!'
	@ L,135 SAY '!'
	l = l+1
	@ L,01 SAY L1
	@ L,01 SAY '    '
       @ 0,0 SAY CHR(18)
     STORE .F. TO SBOUC
ENDDO
SET PRINT OFF
SET DEVICE TO SCREEN
USE
close data
RETURN
**
*
