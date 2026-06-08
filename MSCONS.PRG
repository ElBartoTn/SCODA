* Indentation du programme effectu‚e le  1/ 1/1980
SET TALK OFF
	   SELECT 3
	   USE MSFCLI INDEX MSDCLI,MSICLI
	   SELECT 7
	   USE FMVTC INDEX FMVTC
SELECT 7
GO TOP
STORE .T. TO TRAIT
DO WHILE TRAIT
   L=12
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
      @18,0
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
            MM=0
            @16,28 GET MM PICTURE '@Z 99' RANGE 1,12
            READ
            AA=0
            @16,31 GET AA PICTURE '@Z 99'
            READ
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
            MM=0
            @16,28 GET MM PICTURE '@Z 99' RANGE 1,12
            READ
            AA=0
            @16,31 GET AA PICTURE '@Z 99'
            READ
            DAT1=STR(AA,2)+STR(MM,2)+STR(JJ,2)
            @23,0
            @17,10 SAY 'Donner 2x date'
            DAT2=0
            @17,27 SAY '/  /  '
            J1=0
            @17,25 GET J1 PICTURE '@Z 99' RANGE 1,31
            READ
            M1=0
            @17,28 GET M1 PICTURE '@Z 99' RANGE 1,12
            READ
            A1=0
            @17,31 GET A1 PICTURE '@Z 99'
            READ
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
   L1='l______________________________________________________________________________l'
   CLEAR
   DO GCONS
   STORE .T. TO BOUC
   DO WHILE BOUC
      @12,0 CLEAR
      STORE .T. TO BOUC1
      DO WHILE BOUC1
         IF EOF()
            @24,0
            @L,0 SAY L1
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
            @L,0 SAY L1
            @24,0
            TOU=' '
            @24,9 SAY "il n'y a plus d'enregistrement pour ce client (taper une touche S.V.P)"
            @24,79 GET TOU
            READ
            EXIT
         ENDIF
         IF L>21
            @22,0 SAY L1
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
         LAF=' '
         CD=' '
         SCD=' '
         GLIB1=SPACE(20)
         GLIB2=SPACE(20)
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
            LAF='L'
            GNMB=NMBL
         ENDIF
         IF NMFT<>'      '
            LAF='F'
            GNMB=NMFT
         ELSE
            IF NMAV<>'      '
               LAF='A'
               GNMB=NMAV
            ENDIF
         ENDIF
         GLIB1=SUBSTR(LIBM,1,20)
         GLIB2=SUBSTR(LIBM,21,40)
         IF MNTD<>0
            CD='D'
            GMNT=MNTD
         ELSE
            IF MNTC<>0
               CD='C'
               GMNT=MNTC
            ENDIF
         ENDIF
         IF SLDD<>0
            SCD='D'
            GSMNT=SLDD
         ELSE
            IF SLDC<>0
               SCD='C'
               GSMNT=SLDC
            ENDIF
         ENDIF
         @L,0 SAY 'l'
         @L,1 SAY GDATEM
         @L,6 SAY 'l'
         @L,7 SAY LAF
         @L,9 SAY GNMB
         @L,15 SAY 'l'
         @L,16 SAY GLIB1
         @L,39 SAY 'l'
         @L,40 SAY CD
         @L,41 SAY GMNT PICT '@Z 999999999999.999'
         @L,58 SAY 'l'
         @L,59 SAY SCD
         @L,61 SAY GSMNT PICT '@Z 9999999999999.999'
         @L,79 SAY 'l'
         IF GLIB2<>'          '
            L=L+1
            @L,0 SAY 'l'
            @L,6 SAY 'l'
            @L,15 SAY 'l'
            @L,16 SAY GLIB2
            @L,36 SAY 'l'
            @L,57 SAY 'l'
            @L,79 SAY 'l'
         ENDIF
         SKIP
         L=L+1
         LOOP
         STORE .F. TO BOUC1
      ENDDO
      IF L>21
         @23,10 SAY '(C) pour continuer (autre car) pour quitter'
         REP=' '
         @23,55 GET REP
         READ
         REP=UPPER(REP)
         @23,55 SAY REP
         IF REP='C'
            L=12
            LOOP
         ENDIF
         EXIT
      ENDIF
      STORE .F. TO BOUC
   ENDDO
   LOOP
ENDDO
*
*
