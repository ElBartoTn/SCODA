* Indentation du programme effectu‚e le 27/12/1987
SET TALK OFF
	   SELECT 3
	   USE MSFCLI INDEX MSDCLI,MSICLI
	   SELECT 7
	   USE FMVTC INDEX FMVTC
Z3=0
Z9=0
Z6=0
SELECT 7
GO TOP
STORE .T. TO TRAIT
DO WHILE TRAIT
   L=14
   CLEAR
   @2,2 SAY 'C. B. S.           s.a.r.l.'
   @3,1 SAY '-----------------------------'
   @4,2 SAY 'Confection Bonneterie Sport'
   @8,25 SAY 'C O N S U L T A T I O N '
   @13,10 SAY 'Donner le code client :'
   STORE .T. TO TEST
   DO WHILE TEST
      GCDCL=SPACE(4)
      GCHAF=0.000
      GCLIE=SPACE(25)
      GNTEL=SPACE(9)
      GADRE=SPACE(30)
      @13,35 GET GCDCL
      READ
      @13,35 SAY GCDCL
      @14,0 CLEAR
      IF GCDCL = '    '
         STORE .F. TO TEST
         	   SELECT 3
         	   USE
         	   SELECT 7
         	   USE
         RETURN
      ENDIF
      SELECT 3
      SEEK GCDCL
      IF EOF()
         @18,0
         @18,10 SAY "Ce client n'existe pas "
         LOOP
      ENDIF
      GCHAF=CHAF
      GCLIE=CLIE
      GNTEL=NTEL
      GADRE=ADRE
      @18,0
      @15,10 SAY 'Taper (J) pour Journaliere ou (P) pour Periodique'
      STORE .T. TO JOUP
      DO WHILE JOUP
         JP=' '
         @15,62 GET JP
         READ
         JP=UPPER(JP)
         @15,62 SAY JP
         IF JP='J'
            @16,10 SAY 'Donner la date'
            DAT1=0
            GDAT1=SPACE(8)
            ZZ='/'
            @16,27 SAY '/  /  '
            JJ=0
            @16,25 GET JJ PICTURE '@Z 99' RANGE 1,31
            READ
            @16,25 SAY JJ PICTURE '@Z 99'
            MM=0
            @16,28 GET MM PICTURE '@Z 99' RANGE 1,12
            READ
            @16,28 SAY MM PICTURE '@Z 99'
            AA=0
            @16,31 GET AA PICTURE '@Z 99'
            READ
            @16,31 SAY AA PICTURE '@Z 99'
            DAT1=STR(AA,2)+STR(MM,2)+STR(JJ,2)
            @23,0
            EXIT
         ENDIF
         IF JP='P'
            @16,10 SAY 'Donner 1x date'
            DAT1=0
            GDAT1=SPACE(8)
            @16,27 SAY '/  /  '
            JJ=0
            @16,25 GET JJ PICTURE '@Z 99' RANGE 1,31
            READ
            @16,25 SAY JJ PICTURE '@Z 99'
            MM=0
            @16,28 GET MM PICTURE '@Z 99' RANGE 1,12
            READ
            @16,28 SAY MM PICTURE '@Z 99'
            AA=0
            @16,31 GET AA PICTURE '@Z 99'
            READ
            @16,31 SAY AA PICTURE '@Z 99'
            DAT1=STR(AA,2)+STR(MM,2)+STR(JJ,2)
            @23,0
            @17,10 SAY 'Donner 2x date'
            DAT2=0
            @17,27 SAY '/  /  '
            J1=0
            @17,25 GET J1 PICTURE '@Z 99' RANGE 1,31
            READ
            @17,25 SAY J1 PICTURE '@Z 99'
            M1=0
            @17,28 GET M1 PICTURE '@Z 99' RANGE 1,12
            READ
            @17,28 SAY M1 PICTURE '@Z 99'
            A1=0
            @17,31 GET A1 PICTURE '@Z 99'
            READ
            @17,31 SAY A1 PICTURE '@Z 99'
            DAT2=STR(A1,2)+STR(M1,2)+STR(J1,2)
            EXIT
         ENDIF
         LOOP
         STORE .F. TO JOUP
      ENDDO
      @23,0 SAY ' (C)correction (autre car) validation '
      REP=' '
      @23,40 GET REP
      READ
      REP=UPPER(REP)
      @23,40 SAY REP
      IF REP='C'
         LOOP
      ENDIF
      SELECT 7
      SEEK GCDCL
      IF EOF()
         @21,0
         @21,10 SAY "Ce client n'a pas de mouvements "
         LOOP
      ENDIF
      STORE .F. TO TEST
   ENDDO
   L1="*______*______*______*______*________________________________________*___________*___________*_____________*_____________*"
   SET PRINT ON
   SET DEVICE TO PRINT
      @ 0,00 SAY CHR(15)
   STORE .T. TO BOUC
   DO WHILE BOUC
      @ 1,0 SAY "C. B. S.            s.a.r.l"
      @ 2,0 SAY "---------------------------"
      @ 3,0 SAY "Confection Bonneterie Sport"
      @ 5,0 SAY CHR(14)
      @ 5,17 SAY "R E L E V E R  C L I E N T"
      @ 5,50 SAY CHR(15)
      @6,110 SAY 'DU    /  /  '
      @6,114 SAY JJ PICTURE '@Z 99'
      @6,117 SAY MM PICTURE '@Z 99'
      @6,120 SAY AA PICTURE '@Z 99'
      IF JP='P'
         @7,110 SAY 'AU    /  /  '
         @7,114 SAY J1 PICTURE '@Z 99'
         @7,117 SAY M1 PICTURE '@Z 99'
         @7,120 SAY A1 PICTURE '@Z 99'
      ENDIF
      @ 8,0 SAY "Client:"
      @ 8,8 SAY GCLIE
      @ 8,39 SAY "Chiffre d'affaire:"
      @ 8,59 SAY GCHAF
      @ 9,0 SAY "TEL :"
      @ 9,7 SAY GNTEL
      @ 9,25 SAY "Adresse:"
      @ 9,34 SAY GADRE
      @ 10,1 SAY "_________________________________________________________________________________________________________________________"
      @ 11,0 SAY "*      *      *      *      *                                        *           *           *             *             *"
      @ 12,0 SAY "* DATE *Nø.LIV*Nø.FAC*Nø.AVR*        Libelle de l'operation          *   debit   *   Credit  * Solde debit * Solde credit*"
      @ 13,0 SAY "*______*______*______*______*________________________________________*___________*___________*_____________*_____________*"
      STORE .T. TO BOUC1
      DO WHILE BOUC1
         IF EOF()
            @ L,0 SAY '      '
            SET PRINT OFF
            SET DEVICE TO SCREEN
            @18,0
            @24,0 SAY "il n'y a plus d'enregistrement dans le fichier (taper une touche S.V.P)"
            TOU=' '
            @24,79 GET TOU
            READ
            EXIT
         ENDIF
         ZDATE=0
         LOP=0
         DATEW=DATEM
         DATT=DTOC(DATEW)
         JJ=SUBSTR(DATT,1,2)
         MM=SUBSTR(DATT,4,5)
         AA=SUBSTR(DATT,7,8)
         JD=VAL(JJ)
         MD=VAL(MM)
         AD=VAL(AA)
         ZDATE=STR(AD,2)+STR(MD,2)+STR(JD,2)
         IF JP='P'
            IF ZDATE<DAT1 .OR. ZDATE>DAT2
               SKIP
               LOOP
            ENDIF
         ELSE
            IF ZDATE<>DAT1
               SKIP
               LOOP
            ENDIF
         ENDIF
         IF GCDCL<>CDCLM
            @ L,0 SAY '     '
            SET PRINT OFF
            SET DEVICE TO SCREEN
            @18,0
            TOU=' '
            @24,9 SAY "il n'y a plus d'enregistrement pour ce client (taper une touche S.V.P)"
            @24,79 GET TOU
            READ
            EXIT
         ENDIF
         IF L>56
            EXIT
         ENDIF
         ZDATE=0
         LOP=0
         DATEW=DATEM
         DATT=DTOC(DATEW)
         JJ=SUBSTR(DATT,1,2)
         MM=SUBSTR(DATT,4,5)
         AA=SUBSTR(DATT,7,8)
         JD=VAL(JJ)
         MD=VAL(MM)
         AD=VAL(AA)
         ZDATE=STR(AD,2)+STR(MD,2)+STR(JD,2)
         IF JP='P'
            IF ZDATE<DAT1 .OR. ZDATE>DAT2
               SKIP
               LOOP
            ENDIF
         ELSE
            IF ZDATE<>DAT1
               SKIP
               LOOP
            ENDIF
         ENDIF
         GDATEM=SPACE(5)
         GNMB=SPACE(6)
         GLIB1=SPACE(40)
         GMNT=0.000
         GSMNT=0.000
         DATEW=DATEM
         DATT=DTOC(DATEW)
         JJ=SUBSTR(DATT,1,2)
         MM=SUBSTR(DATT,4,5)
         AA=SUBSTR(DATT,7,8)
         JD=VAL(JJ)
         MD=VAL(MM)
         AD=VAL(AA)
         ZDATE=STR(AD,2)+STR(MD,2)+STR(JD,2)
         GDATEM=SUBSTR(DATT,1,5)
         IF NMBL<>'      '
            Z9=8
            GNMB=NMBL
         ENDIF
         IF NMFT<>'      '
            Z9=15
            GNMB=NMFT
         ELSE
            IF NMAV<>'      '
               Z9=22
               GNMB=NMAV
            ENDIF
         ENDIF
         GLIB1=LIBM
         IF MNTD<>0
            Z3=69
            GMNT=MNTD
         ELSE
            IF MNTC<>0
               Z3=81
               GMNT=MNTC
            ENDIF
         ENDIF
         IF SLDD<>0
            Z6=93
            GSMNT=SLDD
         ELSE
            IF SLDC<>0
               Z6=107
               GSMNT=SLDC
            ENDIF
         ENDIF
         @L,0 SAY "*______*______*______*______*________________________________________*___________*___________*_____________*_____________*"
         @L,1 SAY GDATEM
         @L,Z9 SAY GNMB
         @L,30 SAY GLIB1
         @L,Z3 SAY GMNT PICTURE '@Z 99999999.999'
         @L,Z6 SAY GSMNT PICTURE '@Z 999999999.999'
         SKIP
         L=L+1
         LOOP
         STORE .F. TO BOUC1
      ENDDO
      IF L>56
         @ L,0 SAY '      '
         SET PRINT OFF
         SET DEVICE TO SCREEN
         @23,10 SAY '(C) pour continuer (autre car) pour quitter'
         REP=' '
         @23,55 GET REP
         READ
         REP=UPPER(REP)
         @23,55 SAY REP
         IF REP='C'
            L=14
            LOOP
         ENDIF
         EXIT
      ENDIF
      STORE .F. TO BOUC
   ENDDO
      @ 5,50 SAY CHR(15)
   SET PRINT OFF
   SET DEVICE TO SCREEN
   LOOP
ENDDO
*
