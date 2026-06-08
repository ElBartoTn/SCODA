* Indentation du programme effectu‚e le  1/ 1/1980
SET TALK OFF
CLEAR
SELECT 3
USE MSFCLI INDEX MSDCLI,MSICLI
CTRL=67
I=0
L1='__________________________________________________________________________________'
L2='! CODE!         CLIENT         !   TEL   ! CHIFF AFF         !  SOLDE CREDIT     !'
L3='!_____!________________________!_________!___________________!___________________!'
STORE .T. TO BOUC
DO WHILE BOUC
   SET PRINT ON
   SET DEVICE TO PRINT
   I=1
   @1,2 SAY 'C. B. S                     s. a. r. l'
   @2,2 SAY '--------------------------------------'
   @3,40 SAY 'FACTURATION'
   @4,1 SAY 'Confection Bonneterie Sport'
   @6,35 SAY 'ETAT DES NON PAYER'
   @6,70 SAY 'PAGE:'
   @6,76 SAY I PICTURE '@Z 99'
   @8,1 SAY L1
   @9,1 SAY L2
   @10,1 SAY L3
   CTRL=11
   DO WHILE .NOT. EOF()
      IF SCRE=0
           SKIP
          LOOP
      ENDIF
      @CTRL,1 SAY '!'
      @CTRL,2 SAY REFC
      @CTRL,7 SAY '!'
      @CTRL,8 SAY CLIE
      @CTRL,32 SAY '!'
      @CTRL,33 SAY NTEL
      @CTRL,42 SAY '!'
      @CTRL,43 SAY CHAF PICTURE '@Z 999999999999999.999'
      @CTRL,62 SAY '!'
      @CTRL,63 SAY SCRE PICTURE '@Z 999999999999999.999'
      @CTRL,82 SAY '!'
      @CTRL,1 SAY L1
      CTRL=CTRL+1
      SKIP
      IF  EOF()
         STORE .F. TO BOUC
         loop
         RETURN
      ENDIF
      @CTRL,1 SAY L1
      @CTRL,00 SAY '        '
      IF CTRL>=15
         store .t. to bouc
         I=I+1
         LOOP
      ENDIF
   ENDDO
   STORE .F. TO BOUC
enddo
SET PRINT OFF
SET DEVICE TO SCREEN
SELECT 3
USE
