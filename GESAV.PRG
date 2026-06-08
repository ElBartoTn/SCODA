* Indentation du programme effectu‚e le  1/ 1/1980
SET TALK OFF
SELECT 1
USE FMVTA INDEX FMVTA
SELECT 2
USE FICHPFT
SELECT 3
USE MSFCLI INDEX MSDCLI,MSICLI
SELECT 4
USE MSFART INDEX MSIART
SELECT 6
USE FAVR INDEX FAVR
SELECT 7
USE FMVTC INDEX FMVTC
SELECT 8
USE INTER
STORE .T. TO TRAIT
DO WHILE TRAIT
   L=8
   REP=' '
   ZN1='0'
   ZN2='A'
   ZREF=SPACE(6)
   ZQAV=0
   ZPU=0.0
   IQSTK=0
   zw=0
   GESC=0.0
   GREM=0.0
   GMNT=0.0
   GQAV=0
   GTG=0.000
   NUMAV=space(6)
   NMAV1=0
   GNMCL=SPACE(25)
   CLEAR
   @7,25 SAY ' GESTION DES AVOIRS '
   STORE .T. TO BOUC
   DO WHILE BOUC
      GCDCL=SPACE(4)
      GZ1=0
      GZ=0.000
      MZ=0
      ZZ=0
      CALC=0.000
      @17,3 SAY 'Donner le code client : '
      @17,29 GET GCDCL
      READ
      @17,29 SAY GCDCL
      SELECT 3
      SEEK GCDCL
      IF GCDCL='    '
         STORE .F. TO TRAIT
         SELECT 1
         USE
         SELECT 2
         USE
         SELECT 3
         USE
         SELECT 4
         USE
         SELECT 6
         USE
         SELECT 7
         USE
         SELECT 8
         USE
         RETURN
      ENDIF
      IF EOF()
         @20,0 SAY " Ce client n'existe pas "
         loop
      ELSE
         GNMCL=CLIE
         IF SDEB<>0
            GZ=SDEB
         ENDIF
         IF SCRE<>0
            GZ=SCRE
            MZ=1
         ENDIF
      endif
      STORE .F. TO BOUC
   ENDDO
   CLEAR
   SELECT 2
   NMAV1 = NBAPFT
   NMAV1 = NMAV1 + 1
   NUMAV=STR(NMAV1,3)+SUBSTR(ANNPFT,1,3)
   DO GBDAV
   STORE .T. TO BOUC1
   DO WHILE BOUC1
      ZZ=0
      IF L>17
         L=9
         ZW=ZW+1
      ELSE
         L=L+1
      ENDIF
      GREF=SPACE(6)
      @L,1 SAY GREF
      GDESIG=SPACE(35)
      @L,8 SAY GDESIG
      GQTSK=0
      @L,46 SAY GQTSK PICTURE '@Z 99999'
      GQAV=0
      @L,52 SAY GQAV PICTURE '@Z 99999'
      GPU=0.000
      @L,59 SAY GPU PICTURE '@Z 9999.999'
      GPT=0.000
      @L,69 SAY GPT PICTURE '@Z 99999.999'
      @L,1 GET GREF
      READ
      @L,1 SAY GREF
      @22,0
      IF GREF='     '
         STORE .F. TO BOUC1
         	 EXIT
      ENDIF
      SELECT 4
      SEEK GREF
      IF EOF()
         @22,0 SAY "Cet article n'existe pas "
         L=L-1
         LOOP
      ELSE
         GDESIG=SUBSTR(DESIG,1,35)
      ENDIF
      @L,8 SAY GDESIG
      GQTSK=QTESTK
      @L,45 SAY GQTSK PICTURE '@Z 999999'
      @L,52 GET GQAV PICTURE '@Z 999999'
      READ
      @L,52 SAY GQAV PICTURE '@Z 999999'
      @L,59 GET GPU PICTURE '@Z 99999.999'
      READ
      IF GPU=0
         GPU=PRUNIT
      ENDIF
      @L,59 SAY GPU PICTURE '@Z 99999.999'
      GPT=GPU*GQAV
      @L,69 SAY GPT PICTURE '@Z 99999.999'
      GTG=GTG+GPT
      @20,68 SAY GTG PICTURE '@Z 999999.999'
      STORE .T. TO VALI
      DO WHILE VALI
         REP=' '
         @22,0 SAY 'Voulez vous corriger cette ligne (O/N) '
         @22,38 GET REP
         READ
         REP=UPPER (REP)
         @22,38 SAY REP
         IF REP='O'
            GTG=GTG-GPT
            L=L-1
            ZZ=1
            EXIT
         ENDIF
         IF REP<>'N'
            LOOP
         ENDIF
         STORE .F. TO VALI
      ENDDO
      IF ZW=0
         STORE 1 TO ZW
      ENDIF
      IF ZZ=1
         LOOP
      ENDIF
      SELECT 8
      APPEND BLANK
      REPLACE REF WITH GREF
      REPLACE DES WITH GDESIG
      REPLACE QST WITH GQTSK
      REPLACE QAV WITH GQAV
      REPLACE PU WITH GPU
      REPLACE PT WITH GPT
      LOOP
   ENDDO
   @22,0
   IF ZW>0 .AND. L>8
      REP=' '
      IF GTG=0
         REP='A'
      ELSE
         @21,5 SAY 'Escompte : '
         @21,15 GET GESC PICTURE '@Z 99.99'
         READ
         @21,15 SAY GESC PICTURE '@Z 99.99'
         @21,20 SAY '%'
         @21,29 SAY 'Remise : '
         @21,37 GET GREM PICTURE '@Z 99.99'
         READ
         @21,37 SAY GREM PICTURE '@Z 99.99'
         @21,42 SAY '%'
         GMNT=GTG-(GTG*(GREM+GESC))/100
         @21,47 SAY "Montant net de l'avoire :"
         @21,69 SAY GMNT PICTURE '@Z 999999.999'
         store .t. to xx
         do while xx
            REP=' '
            @22,0 SAY " taper A pour annuler le bon d'avoir E pour l'enregistrer "
            @22,62 GET REP
            READ
            REP=UPPER(REP)
            @22,62 SAY REP
            if rep <> 'A'
               if rep <> 'E'
                  	loop
               endif
            endif
            store .f. to xx
         enddo
      ENDIF
   ENDIF
   IF REP='A'
      SELECT 8
      DELETE ALL
      PACK
   ELSE
      IF REP='E'
         I=1
         SELECT 8
         GO TOP
         STORE .T. TO AENR
         DO WHILE AENR
            IF .NOT. EOF()
               ZREF=REF
               ZQAV=QAV
               ZPU=PU
               SELECT 1
               APPEND BLANK
               REPLACE CDCLA WITH GCDCL
               REPLACE NUMRA WITH NUMAV
               REPLACE DATEA WITH DATE()
               REPLACE REFA WITH ZREF
               REPLACE QTEA WITH ZQAV
               REPLACE PRUA WITH ZPU
               REPLACE CODO WITH ZN2
               SELECT 4
               SEEK ZREF
               IQSTK=QTESTK+ZQAV
               REPLACE QTESTK WITH IQSTK
               I=I+1
               SELECT 8
               SKIP
               LOOP
            ENDIF
            SELECT 8
            DELETE ALL
            PACK
            STORE .F. TO AENR
         ENDDO
      ENDIF
   ENDIF
   IF REP='A'
      LOOP
   ENDIF
   SELECT 6
IF GMNT <> 0
   APPEND BLANK
   REPLACE CODA WITH GCDCL
   REPLACE NUMA WITH NUMAV
   REPLACE DATA WITH DATE()
   REPLACE ESCA WITH GESC
   REPLACE REMA WITH GREM
   REPLACE MNTA WITH GMNT
   REPLACE ETAA WITH ZN1
   SELECT 2
   REPLACE NBAPFT WITH NMAV1
   SELECT 7
   APPEND BLANK
   REPLACE CDCLM WITH GCDCL
   REPLACE DATEM WITH DATE()
   REPLACE NMAV WITH NUMAV
   REPLACE MNTD WITH GMNT
   SELECT 3
   IF MZ=1
      CALC=GZ-GMNT
      IF CALC < 0
         CALC=CALC*(-1)
         REPLACE SCRE WITH GZ1
         REPLACE SDEB WITH CALC
      ELSE
         REPLACE SCRE WITH CALC
      ENDIF
   ELSE
      CALC=GZ+GMNT
      REPLACE SDEB WITH CALC
   ENDIF
   SELECT 7
   IF MZ=1
      CALC=GZ-GMNT
      IF CALC < 0
         CALC=CALC*(-1)
         REPLACE SLDC WITH GZ1
         REPLACE SLDD WITH CALC
      ELSE
         REPLACE SLDC WITH CALC
      ENDIF
   ELSE
      CALC=GZ+GMNT
      REPLACE SLDD WITH CALC
   ENDIF
   IF MZ=1
      MZ=0
   ENDIF
ENDIF
   LOOP
ENDDO
*
