SET TALK OFF
SET SCOR OFF
SP = ' '
WJJ=0
WMM=0
WAA=0
CTRL=66
ZX=1
A1="--------------------------------------------------------------------------------------------"
A2="!                 EDITION   DES ARTICLES                    du :             page :        !"
A3="!------------------------------------------------------------------------------------------!"
A4="!    Nø Article    !        Designation           !  Qte Stock ! P.Revient !    Valeur     !"
A5="!------------------!------------------------------!------------!-----------!---------------!"
A6="!__________________!______________________________!____________!___________!_______________!"
CLEAR
        SET COLO TO /W
        @1,0
        @1,20 SAY "        EDITION   DES  ARTICLES"
        @24,0
        SET COLO TO W
set colo to gr/r
        @0,0
        @0,0 SAY "                           "
        @0,64 SAY "Gestion De Stock"
set colo to w
        @3,0 TO 22,79 DOUBLE
        @11,23 TO 14,48
        @13,20 TO 15,51
 @12,25 SAY "  Impression En Cours "
 @14,27 SAY " Veuillez Patienter "


 SET PRINT ON
 SET DEVICE TO PRINT



    @1,5 SAY A1
    @2,5 SAY A2
    @2,71 SAY DATE()
        @2,91 SAY ZX PICT "@Z 999"
    @3,5 SAY A3
    @4,5 SAY A4
    @5,5 SAY A5
CTRL=6
     DO WHILE .NOT. EOF()
 IF CTRL > 58
    ZX=ZX+1
    @1,5 SAY A1
    @2,5 SAY A2
    CTRL=6
IF C=1
@2,63 SAY " "
ENDIF

IF C=2
@2,63 SAY " "
ENDIF
    @2,71 SAY DATE()
        @2,91 SAY ZX PICT "@Z 999"
    @3,5 SAY A3
    @4,5 SAY A4
    @5,5 SAY A5
        ENDIF

 LVAL = PRREV * QTESTK
 @ CTRL,05 SAY '!'
 @ CTRL,06 SAY NUMART
 @ CTRL,24 SAY '!'
 @ CTRL,25 SAY DESIG
 @ CTRL,55 SAY '!'
 @ CTRL,60 SAY QTESTK
 @ CTRL,68 SAY '!'
 @ CTRL,69 SAY PRREV PICT '@Z 99 999,999'
 @ CTRL,80 SAY '!'
 @ CTRL,82 SAY LVAL PICT '@Z 999 999,999'
 @ CTRL,96 SAY '!'
* @ CTRL,106 SAY STOCMIN
 CTRL = CTRL + 1
  SKIP
ENDDO
   @ ctrl,05 SAY A6
   @ CTRL,0 SAY '    '
** @ CTRL,0 SAY CHR(18)
  SET PRINT OFF
  SET DEVICE TO SCREEN
return
**
*



