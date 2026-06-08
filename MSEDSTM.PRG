
SET TALK OFF  
SP = ''
WJJ=0
WMM=0
WAA=0
CTRL=66
CTRP = 1
L='*--------------------------------------------------------------------------------------------------------------------------------------*'
L1='*--------------------------------------------------------------------------------------------------------------------------------------*'
C='*'
USE MSFART INDEX MSFART
CLEAR
        SET COLO TO /W
        @1,0 SAY SPACE(80)
        @24,0 SAY SPACE(80)
	@ 1,21 SAY "E T A T    D U    S T O C K   M I N I M U M"
        SET COLO TO W
	set colo to gr/r
        @0,0 SAY SPACE(80)
        @0,0 SAY nomst
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @8,17 TO 14,70
      REPE = ' '
	STORE .T. TO NN
	DO WHILE NN
	b=" "
	@ 12,19 SAY 'Imprimante / Ecran   [I/E] :  ' get b
	read
	if upper(b)='E'
	  do mscostm
	  return
	endif
	if upper(b)#'I'
	   loop
	endif
	@ 12,19 SAY '                              ' 

	@ 12,19 SAY 'DONNER LA DATE DU JOUR S/FORME JJ/MM/AA : '

	@ 12,61 GET WJJ PICTURE '99' RANGE 1,31
	READ
	@ 12,61 SAY WJJ PICTURE '99'
	@ 12,63 SAY '/'
	@ 12,64 GET WMM PICTURE '99' RANGE 1,12
	READ
	@ 12,64 SAY WMM PICTURE '99'
	@ 12,66 SAY '/'
        SET CONF ON
	@ 12,67 GET WAA PICTURE '99'
	READ
	@ 12,67 SAY WAA PICTURE '99'
        SET CONF OFF
    STORE .F. TO NN
    ENDDO
	SET PRINT ON
	SET DEVICE TO PRINT
	@ 0,0 SAY CHR(15)
     DO WHILE .NOT. EOF()
	IF CTRL > 58
	@ 1,00 SAY NOMST
	@ 1,117 SAY 'GESTION DE STOCK'
	@ 3,35 SAY 'E T A T  D E  S T O C K  M I N I M U M'
	@ 3,077 SAY 'AU : '
	@ 03,82 SAY WJJ PICTURE '99'
	@ 03,84 SAY '/'
	@ 03,85 SAY WMM PICTURE '99'
	@ 03,87 SAY '/'
	@ 03,88 SAY WAA PICTURE '99'
	@ 4,107 SAY 'PAGE : '
	@ 4,118 SAY CTRP PICTURE '9999'
	@ 6,01 SAY L
	@ 7,01 SAY '*'
	@ 7,02 SAY 'No ARTICLE'
	@ 7,20 SAY '*'
	@ 7,27 SAY 'DESIGNATION'
	@ 7,67 SAY '*'
	@ 7,69 SAY 'QT STOCK'
	@ 7,79 SAY '*'
	@ 7,81 SAY ' PRIX REV'
	@ 7,92 SAY '*'
	@ 7,93 SAY 'VAL STOCK'
	@ 7,105 SAY '*STOCK MIN *QUANTITE A RELANCER*'
	@ 8,01 SAY '*'
	@ 8,20 SAY '*'
	@ 8,67 SAY '*'
	@ 8,79 SAY '*'
	@ 8,92 SAY '*'
	@ 8,105 SAY '*          * (ST MIN)-(QT ST)  *'
	@ 9,01 SAY L
	CTRL=10
	 CTRP=CTRP+1
	ENDIF
	  IF QTESTK > STOCMIN
	     SKIP
	     LOOP
	  ENDIF
	LVAL = PRREV * QTESTK
	VAR = STOCMIN
	VAR = VAR - QTESTK
	@ CTRL,01 SAY '*'
	@ CTRL,02 SAY NUMART
	@ CTRL,20 SAY '*'
	@ CTRL,22 SAY DESIG
	@ CTRL,67 SAY '*'
	@ CTRL,69 SAY QTESTK
	@ CTRL,79 SAY '*'
	@ CTRL,81 SAY PRREV PICT '@Z 99 999,999'
	@ CTRL,92 SAY '*'
	@ CTRL,94 SAY LVAL PICT '@Z 999 999,999'
	@ CTRL,105 SAY '*'
	@ CTRL,106 SAY STOCMIN 
	@ CTRL,115 SAY '*'
	@ CTRL,117 SAY VAR PICT '@Z 999 999'
	@ CTRL,136 SAY '*'
	CTRL = CTRL + 1
   SKIP
  ENDDO
	@ ctrl,01 SAY L
   @ CTRL,0 SAY '    '
   @ CTRL,0 SAY CHR(18)
  SET PRINT OFF
  SET DEVICE TO SCREEN
close data
return
**
*
