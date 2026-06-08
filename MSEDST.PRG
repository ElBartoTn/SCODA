**** MSEDST.PRG ****
SET TALK OFF
SET SCOR OFF
SP = ' '
LONGP=CHR(27)+"CB"
CTRL=0
k=0
CTRP = 1
WJJ=0
WMM=0
WAA=0
SWVAL=0
WMAR=SPACE(2)
WTOTM=0
wx=0
L='-------------------------------------------------------------------------------'
ll='----------------------------------------------'
L1='!------------------------------------------------------------------------------'
ll1='----------------------------------------------!'
C='!'
USE MSFART INDEX MSFART
CLEAR
        SET COLO TO /W
        @1,0
        @24,0
 @ 1,21 SAY "E T A T    D U    S T O C K   A C T U E L "
        SET COLO TO W
 set colo to gr/r
        @0,0
        @0,0 SAY nomst
        @0,64 SAY "Gestion Du Stock"
 set colo to w
        @3,0 TO 22,79 DOUBLE
        @6,17 TO 18,70
        REPE = ' '
 STORE .T. TO DEB
 DO WHILE DEB
 @ 8,19 SAY 'Valorisation du stock au PRIX de Vente........:[1]'
 @ 09,19 SAY 'Valorisation du stock au PRIX de Revient......:[2]'
 @ 10,19 SAY 'Retour Au Menu Supperieur.....................:[3]'

 @ 12,19 SAY 'Votre choix................................:'
 @ 12,65 get wx pict '@z 9' range 1,3
 read
 @ 12,65 say wx pict '@z 9'
        if wx=3
   k=1
   exit
 endif
 @ 16,19 SAY 'DONNER LA DATE DU JOUR S/FORME JJ/MM/AA :'
 @ 16,61 GET WJJ PICTURE '99' RANGE 1,31
 READ
 @ 16,61 SAY WJJ PICTURE '99'
 IF WJJ = 0
   EXIT
 ENDIF
 @ 16,63 SAY '/'
 @ 16,64 GET WMM PICTURE '99' RANGE 1,12
 READ
 @ 16,64 SAY WMM PICTURE '99'
 @ 16,66 SAY '/'
        SET CONF ON
 @ 16,67 GET WAA PICTURE '99'
 READ
 @ 16,67 SAY WAA PICTURE '99'
        SET CONF OFF
       SET PRINT ON
       SET DEVICE TO PRINT
*       @ 0,0 SAY CHR(15)
@0,0 SAY LONGP
 @ 1,00 SAY chr(27)+'W1' + chr(27) + 'E' + chr(15) + NOMST + chr(27)+'W0'+chr(27)+'F'+chr(15)
 @ 1,100 SAY chr(27) + 'E' + 'GESTION DU STOCK' + chr(27) + 'F'
* @ 2,63 SAY 'INVENTAIRE DU STOCK AU : '
* @ 2,88 SAY WJJ PICTURE '99'
* @ 2,90 SAY '/'
* @ 2,91 SAY WMM PICTURE '99'
* @ 2,93 SAY '/'
* @ 2,94 SAY WAA PICTURE '99'
 @ 3,50 SAY chr(27) + 'E' + 'E T A T  D U  S T O C K' + chr(27) + 'F'
@3,90 say 'Editer le :'
@3,103 say wjj pict '99'
@3,105 say '/'
@3,106 say wmm pict '99'
@3,108 SAY '/'
@3,109 SAY WAA PICT '99'
 @ 4,100 SAY 'PAGE : '
 @ 4,108 SAY CTRP
 @ 5,01 SAY L
@5,80   say ll
 @ 6,01 SAY '!'
 @ 6,02 SAY 'No ARTICLE'
 @ 6,13 SAY '!'
 @ 6,35 SAY 'D E S I G N A T I O N S'
 @ 6,67 SAY '!'
 @ 6,69 SAY 'QT STOCK'
 @ 6,79 SAY '!'
 if wx=1
 @ 6,81 SAY ' P.V.H.T  '
 else
 @ 6,80 SAY 'PRIX REVIENT'
 endif
@6,92   SAY '!'
@6,94   say ' P.V.T.T.C  '
 @ 6,108 SAY '!'
 @ 6,110 SAY 'VAL. DU STOCK'
 @ 6,125 SAY '!'
 @ 7,01 SAY L
@  7,80 say LL
 CTRL = 8
       DO WHILE .NOT. EOF()
 IF CTRL > 56
EJECT
 CTRL = 0
 @ 1,00 SAY chr(27)+'W1' + chr(27) + 'E' + chr(15) + NOMST + chr(27)+'W0'+chr(27)+'F'+chr(15)
 @ 1,100 SAY chr(27) + 'E' + 'GESTION DU STOCK' + chr(27) + 'F'
* @ 2,63 SAY 'INVENTAIRE DU STOCK AU : '
* @ 2,88 SAY WJJ PICTURE '99'
* @ 2,90 SAY '/'
* @ 2,91 SAY WMM PICTURE '99'
* @ 2,93 SAY '/'
* @ 2,94 SAY WAA PICTURE '99'
 @ 3,60 SAY chr(27) + 'E' + 'E T A T  D U  S T O C K' + chr(27) + 'F'
@3,90 say 'Editer le :'
@3,103 say wjj pict '99'
@3,105 say '/'
@3,106 say wmm pict '99'
@3,108 SAY '/'
@3,109 SAY WAA PICT '99'
 @ 4,100 SAY 'PAGE : '
 @ 4,108 SAY CTRP
 @ 5,01 SAY L
@5,80   say ll
 @ 6,01 SAY '!'
 @ 6,02 SAY 'No ARTICLE'
 @ 6,13 SAY '!'
 @ 6,35 SAY 'D E S I G N A T I O N S'
 @ 6,67 SAY '!'
 @ 6,69 SAY 'QT STOCK'
 @ 6,79 SAY '!'
 if wx=1
 @ 6,81 SAY ' P.V.H.T '
 else
 @ 6,80 SAY 'PRIX REVIENT'
 endif
@6,92   SAY '!'
@6,94   say ' P.V.T.T.C '
 @ 6,108 SAY '!'
 @ 6,110 SAY 'VAL. DU STOCK'
 @ 6,125 SAY '!'
 @ 7,01 SAY L
@  7,80 say LL
 CTRL = 8
  CTRP=CTRP+1
 ENDIF
 if wx=1
 LVAL = PRVEN * QTESTK
 else
 LVAL = PRREV * QTESTK
 endif
 SWVAL = SWVAL + LVAL
WTOTM=WTOTM + LVAL
wnart=space(10)
 @ CTRL,01 SAY '!'

 @ CTRL,02 SAY substr(NUMART,1,10)
 @ CTRL,13 SAY '!'
 @ CTRL,15 SAY DESIG
 @ CTRL,67 SAY '!'
 @ CTRL,69 SAY QTESTK
 @ CTRL,79 SAY '!'
 if wx = 1
 @ CTRL,81 SAY PRVEN pict '@z 99 999,999'
 else
 @ CTRL,81 SAY PRREV pict '@z 99 999,999'
 endif
@CTRL,92   SAY '!'
@ctrl,94   say pvdet pict '@z 99 999,999'
 @ CTRL,108 SAY '!'
 @ CTRL,110 SAY LVAL pict '@z  999 999,999'
 @ CTRL,125 SAY '!'
 CTRL = CTRL + 1
   SKIP
     IF EOF()
 @ CTRL,01 SAY L1
@ctrl,80   say ll1
 CTRL = CTRL + 1
 @ CTRL,01 SAY '!'
 @ CTRL,37 SAY 'V A L E U R    DU   S T O C K'
 @ CTRL,108 SAY SWVAL pict '@z 999 999 999,999'
 @ CTRL,125 SAY '!'
 CTRL = CTRL + 1
 @ CTRL,01 SAY L1
@CTRL,80   SAY LL1
 @ CTRL,01 SAY '    '
 @ CTRL,0 SAY CHR(18)
     ENDIF
ENDDO
 STORE .F. TO DEB
 ENDDO
  SET PRINT OFF
  SET DEVICE TO SCREEN
close data
return
**
*

 
