* Indentation du programme effectu‚e le  1/ 1/1980
SET TALK OFF
CLEAR
SELECT 3
USE MSFCLI INDEX MSDCLI,MSICLI
CTRL=0
WREP= ' '
L1='_________________________________________________________________________________'
L2='!CODE!         CLIENT         !   TEL   ! CHIFF AFF         !  SOLDE CREDIT    !'
L3='!____!________________________!_________!___________________!__________________!'
I=1
STORE .T. TO BOUC
DO WHILE BOUC
   STORE .F. TO BOUC
      @0,1 SAY 'C. B. S                s. a. r. l'
      @1,1 SAY '---------------------------------'
      @2,40 SAY 'FACTURATION'
      @2,1 SAY 'Confection Bonneterie Sport'
      @4,35 SAY 'CONSULTATION DES NON PAYER'
      @5,70 SAY 'PAGE:'
      @5,76 SAY I PICTURE '@Z 99'
      @7,0 SAY L1
      @8,0 SAY L2
      @9,0 SAY L3
      CTRL=10
   DO WHILE .NOT. EOF()
	IF SCRE = 0
	   SKIP
	   LOOP
	ENDIF
         @CTRL,0 SAY '!'
         @CTRL,1 SAY REFC
         @CTRL,5 SAY '!'
         @CTRL,6 SAY CLIE
         @CTRL,30 SAY '!'
         @CTRL,32 SAY NTEL
         @CTRL,40 SAY '!'
         @CTRL,41 SAY CHAF PICTURE '@Z 999999999999999.999'
         @CTRL,60 SAY '!'
         @CTRL,61 SAY SCRE PICTURE '@Z 99999999999999.999'
         @CTRL,79 SAY '!'
         CTRL=CTRL+1
         IF CTRL > 20
         I=I+1
      WREP = ' '
      @CTRL,0  SAY L3
      @ 23,0  SAY 'Taper (Q) Pour Quitter Autre Carac. Pour Continuer :'
      @ 23,54 GET WREP
      READ
      IF WREP = 'Q'
         USE
         RETURN
      ENDIF
	@ 10,0 CLEAR
	CTRL=10
        ENDIF
	SKIP
	ENDDO
         STORE .F. TO BOUC
      @CTRL,0  SAY L3
      @ 23,0  SAY 'Fin De Fichier Taper  Autre Carac. Pour Continuer :' GET WREP
	READ
	EXIT
ENDDO
USE
RETURN
