SET TALK OFF
SELECT 3
USE MSFCLI INDEX MSDCLI,MSICLI
SELECT 7
USE FMVTC INDEX FMVTC
CLEAR
@ 01,02 SAY ' C B S'
WCLIE = SPACE(25)
CTRL=67
TOTMD=0
TOTMC=0
XREP=0
WREP=' '
L1='___________________________________________________________________________________________________________________________________'
L2='!CODE CLI!   NOM CLIENT            !NUMBL !NUMAVR !NUMFACT!        LIBELLE DE L OPERATION         ! MONTANT DEBIT ! MONTANT CREDIT !'
L3='!________!_________________________!______!_______!_______!_______________________________________!_______________!________________!'
STORE .T. TO SBOUC
DO WHILE SBOUC
                  JD=00
                  MD=00
                  AD=00
                  JDT=00
                  MDT=00
                  ADT=00
                  JFT=00
                  MFT=00
                  AFT=00 
DTDT='JDT/MDT/ADT'
DTFT='JFT/MFT/AFT'
SELECT 7
STORE .T. TO DEB
DO WHILE DEB
@ 02,01 SAY 'STE DE CONFECTION OSMANI'
@ 05,25 SAY 'EDITION DE FEUILLE DE CAISSE'
@ 10,10 SAY 'Edition Journaliere............................(1) : '
@ 12,10 SAY 'Edition periodique.............................(2) : '
@ 14,10 SAY 'Retoure menu supperieur........................(3) : '
@ 16,10 SAY '                      Votre Choix S.V.P ........>  : '
@16,64 GET XREP PICTURE '9' RANGE 1,3
READ
IF XREP = 3
STORE .F. TO DEB
SELECT 3
USE
SELECT 7
USE
RETURN
ENDIF
IF XREP = 1
WREP='J'
ENDIF
IF XREP=2
   WREP='P'
ENDIF
STORE .F. TO DEB
LOOP
ENDDO
IF WREP='J'
CLEAR
             @ 10,10 SAY 'TAPER LA DATE SOUS FORME (JJ/MM/AA) : '
             @ 10,51 GET JD PICTURE '@Z 99' range 1,31
             READ
          IF JD =0
               STORE .F. TO SBOUC
              SELECT 3
              USE
              SELECT 7
              USE
                RETURN
         ENDIF
               @10,54 GET MD PICTURE '@Z 99' range 1,12
               READ
               @10,57 GET AD PICTURE '@Z 99'  
               READ
ENDIF
IF WREP='P'
CLEAR
             @ 10,5 SAY 'TAPER LA DATE DE DEBUT PERIODE SOUS FORME (JJ/MM/AA):'
             @ 10,58 GET JDT PICTURE '@Z 99' range 1,31
             READ
               @10,61 GET MDT PICTURE '@Z 99' range 1,12
               READ
               @10,64 GET ADT PICTURE '@Z 99'  
               READ
             @ 12,5 SAY 'TAPER LA DATE DE FIN PERIODE SOUS FORME (JJ/MM/AA):'
             @ 12,58 GET JFT PICTURE '@Z 99' range 1,31
             READ
               @12,61 GET MFT PICTURE '@Z 99' range 1,12
               READ
               @12,64 GET AFT PICTURE '@Z 99'  
               READ
ENDIF
SELECT 7
SET PRINT ON
SET DEVICE TO PRINT
@ 0,0 SAY CHR(15)
DO WHILE .NOT. EOF()
IF WREP='J'
                         DATW=DATEM
                         DATT=DTOC(DATW)
                         JJ=SUBSTR(DATT,1,2)
                         MM=SUBSTR(DATT,4,2)
                         AA=SUBSTR(DATT,7,2)
                         JT=VAL(JJ)
                         MT=VAL(MM)
                         AT=VAL(AA)
                    IF JD<>JT
                             SKIP
                             LOOP
                         ENDIF
                IF MD<>MT
                       SKIP
                       LOOP
                    ENDIF                
            IF AD<>AT
                         SKIP
                         LOOP
           ENDIF 
  ENDIF
IF WREP='P'
     SELECT 7
                         DATDP=DATEM
                         DATTP=DTOC(DATDP)
                         JJ=SUBSTR(DATTP,1,2)
                         MM=SUBSTR(DATTP,4,2)
                         AA=SUBSTR(DATTP,7,2)
                         JW=VAL(JJ)
                         MW=VAL(MM)
                         AW=VAL(AA)
                        DTRA= STR(AW,2)+STR(MW,2)+STR(JW,2)
                        DTDE=STR(ADT,2)+STR(MDT,2)+STR(JDT,2)
                        DTFT=STR(AFT,2)+STR(MFT,2)+STR(JFT,2)
			   
             IF DTRA<DTDE .OR. DTRA>DTFT
                        SKIP
		      LOOP
              ENDIF
ENDIF
      IF CTRL>66
          IF WREP='J'  
                  @2,40 SAY "ETAT DE CAISSE JOURNALIER"
                  @4,70 SAY "DU JOUR :"
              	@4,85 SAY JD PICTURE '@Z 99'
                @4,90 SAY MD  PICTURE '@Z 99'
                @4,095 SAY AD PICTURE '@Z 99'
           ENDIF
          IF WREP='P'  
                @2,40 SAY "ETAT DE CAISSE PERIODIQUE"
                @4,70 SAY "DU PERIODE:"
               	@4,92 SAY JDT PICTURE '@Z 99'
                @4,97 SAY MDT PICTURE '@Z 99'
                @4,104 SAY ADT PICTURE '@Z 99'
                @4,107 SAY '…'
                @4,110 SAY JFT  PICTURE '@Z 99'
                @4,115 SAY MFT PICTURE '@Z 99'
                @4,120 SAY AFT PICTURE '@Z 99'
           ENDIF
                            @6,1 SAY L1
                            @7,1 SAY L2
                            @8,1 SAY L3
                            CTRL=9
ENDIF
IF WREP='J'
             GCDCL=CDCLM
                          SELECT 3
                              SEEK GCDCL
                                    GCLIE=CLIE
                     @CTRL,1 SAY '!'
                     @CTRL,2 SAY  GCDCL
                     @CTRL,10 SAY '!'
                     @CTRL,11 SAY GCLIE
                     @CTRL,36 SAY '!'
                SELECT 7
                     @CTRL,37 SAY NMBL
                                        @CTRL,43 SAY '!'
                                        @CTRL,44 SAY NMAV
                                        @CTRL,51 SAY '!'
                                        @CTRL,52 SAY NMFT
                                        @CTRL,59 SAY '!'
                                        @CTRL,60 SAY LIBM
                                        @CTRL,99 SAY '!'
                                        @CTRL,100 SAY MNTD PICTURE '@Z 999999999.999'
                                        @CTRL,115 SAY '!' 
                                        @CTRL,116 SAY MNTC PICTURE '@Z 999999999.999'  
                                        @CTRL,132 SAY '!'
                                        TOTMD=TOTMD+MNTD
                                        TOTMC=TOTMC+MNTC 
                         CTRL=CTRL+1
                                   @CTRL,1 SAY L3
                         CTRL=CTRL+1
             SELECT 7
       skip
ENDIF
IF WREP='P'
         SELECT 7
             GCDCL=CDCLM
                          SELECT 3
                              SEEK GCDCL
                                    GCLIE=CLIE
                     @CTRL,1 SAY '!'
                     @CTRL,2 SAY  GCDCL
                     @CTRL,10 SAY '!'
                     @CTRL,11 SAY GCLIE
                     @CTRL,36 SAY '!'
                SELECT 7
                     @CTRL,37 SAY NMBL
                                        @CTRL,43 SAY '!'
                                        @CTRL,44 SAY NMAV
                                        @CTRL,51 SAY '!'
                                        @CTRL,52 SAY NMFT
                                        @CTRL,59 SAY '!'
                                        @CTRL,60 SAY LIBM
                                        @CTRL,99 SAY '!'
                                        @CTRL,100 SAY MNTD PICTURE '@Z 999999999.999'
                                        @CTRL,115 SAY '!' 
                                        @CTRL,116 SAY MNTC PICTURE '@Z 999999999.999'  
                                        @CTRL,132 SAY '!'
                                        TOTMD=TOTMD+MNTD
                                        TOTMC=TOTMC+MNTC 
                                    CTRL=CTRL+1
                                   @CTRL,1 SAY L3
               CTRL=CTRL+1
             SELECT 7
                  SKIP
             endif
                ENDDO 
                    LS='*'
                          @CTRL,1 SAY LS
                          @CTRL,85 SAY 'LES TOTAUX : '
                          @CTRL,99 SAY LS
                          @CTRL,100 SAY TOTMD
                          @CTRL,115 SAY LS
                          @CTRL,116 SAY TOTMC
                          @CTRL,132 SAY LS
                       CTRL=CTRL+1
                          @CTRL,1 SAY LS
                          @CTRL,2 SAY L1
                          @CTRL,132 SAY LS
                       @CTRL,00 SAY '           ' 
STORE .F. TO SBOUC
ENDDO
                  SET PRINT OFF
                  SET DEVICE TO SCREEN
@ 0,0 SAY CHR(18)
SELECT 3
USE
SELECT 7
USE
RETURN
