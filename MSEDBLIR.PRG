SET TALK OFF
SELECT 1
USE  FMVTA INDEX FMVTA
SELECT 3
USE MSFCLI INDEX  MSDCLI, MSICLI 
SELECT 4
USE MSFART INDEX MSIART
SELECT 5
USE FBLV INDEX IBLV,HBLV
CLEAR
L1 ='_______________________________________________________________________________'
L2='!       DEsignation                     ! Quantite !  PRIX UNI !      GLOBAL   !' 
L3='!_______________________________________!__________!___________!_______________!'
WZ=0
L=0
ZH=0
WZZ=1
QNMBL=SPACE(6)
XREP=0
WGLOB=0 
WNET=0
WTOT=0
H=0
STORE .T. TO DEB
DO WHILE DEB
SELECT 5
@ 02,01 SAY 'STE DE CONFECTION OSMANI'
@ 02,65 SAY 'FACTURATION'
@ 05,25 SAY 'EDITION DES BON DE LIVRAISON'
@ 10,10 SAY 'Edition Totale.................................(1) : '
@ 12,10 SAY 'Edition Par Bon De Livraison ..................(2) : '
@ 14,10 SAY 'Fin De Travail ................................(3) : '
@ 16,10 SAY '                      Votre Choix S.V.P ........>  : '
@16,64 GET XREP PICTURE '9' RANGE 1,3
READ
IF XREP = 3
STORE .F. TO DEB
SELECT 1
USE  
SELECT 3
USE  
SELECT 4
USE 
SELECT 5
USE 
RETURN
ENDIF
IF XREP = 2
WZ = 2
@ 10,01 CLEAR
STORE .T. TO CXX
DO WHILE CXX
QNMBL=SPACE(6)
@ 12,10 SAY 'Donner Le Numero De Bon De Livraison  : '
@ 12,56 GET QNMBL 
READ
@ 12,56 SAY QNMBL 
IF QNMBL ='      '
STORE .F. TO DEB
STORE .F. TO CXX
SELECT 1
USE
SELECT 3
USE  
SELECT 4
USE 
SELECT 5
USE 
RETURN
ENDIF
SEEK QNMBL
IF EOF()
     @ 23,10 SAY 'BON DE LIVRAISON N EXISTE PAS !!!! '
    LOOP
    SKIP
ENDIF
    @23,0 CLEAR
STORE .F. TO CXX
ENDDO
ENDIF
     SET PRINT ON
     SET DEVICE TO PRINT
DO WHILE .NOT. EOF()
          SELECT 5
     IF XREP=1
        IF ETAL=1
	 SKIP
	 LOOP
        ENDIF
	ZH=0
      QNMBL=NUMBL
     ENDIF
	 @ 2,0 SAY CHR(14)
         @2,4 SAY 'CBS'
         @2,10 SAY 's.a.r.l'
         @2,25 SAY 'O S M A N I'
	 @2,0 SAY CHR(14)
         @3,4 SAY 'Confection Bonneterie Sport'
         @4,5 SAY 'Km 11 Rte de la MARSA'
         @5,6 SAY 'AIN ZAGHOUAN'
         @6,4 SAY 'T‚L  : 344947'
         @8,20 SAY 'B O N   D E   L I V R A I S O N' 
         @8,20 SAY 'B O N   D E   L I V R A I S O N' 
SELECT 5
    @10,1 SAY 'N-ø Client :' 
    @10,14 SAY CDCLL
    @10,55 SAY 'N-ø BLV :'
    @10,65 SAY QNMBL
GCDCL=CDCLL
  SELECT 3
SEEK GCDCL
GCLIE=CLIE
    @11,1 SAY 'Livr‚ … :'
    @11,11 SAY GCLIE
  SELECT 5
    @11,55 SAY 'Date de LIV :'
    @11,69 SAY DATEL
    @13,0 SAY L1
    @14,0 SAY L2
    @15,0 SAY L3
  L=16
     WNBL=NBRLI
SELECT 1
    WNMBL=SUBSTR(QNMBL,1,6)+'L'
           SEEK WNMBL
STORE .T. TO XXX
DO WHILE XXX
ZH=ZH+1 
SELECT 1
WREF=REFA
  SELECT 4
SEEK WREF
WDES=DESIG
    @L,0 SAY '!'
    @L,1 SAY WDES
  SELECT 1
    @L,40 SAY '!'
    @L,41 SAY QTEA
    @L,51 SAY '!'
    @L,52 SAY PRUA
    @L,63 SAY '!'
                   WGLOB=QTEA*PRUA
    @L,64 SAY WGLOB
                   WTOT=WTOT+WGLOB 
    @L,79 SAY '!'
     L = L+ 1
SELECT 1
     IF ZH = WNBL
	STORE .F. TO XXX
        EXIT
     ENDIF
	SKIP
	LOOP
ENDDO
  SELECT 5
     @L,0 SAY '!'
    @L,40 SAY '!'
    @L,51 SAY '!'
    @L,63 SAY '!'
    @L,79 SAY '!'
     L=L+1
     @L,0 SAY '!'
    @L,40 SAY '!'
    @L,51 SAY '!'
    @L,63 SAY '!'
     @L,79 SAY '!'
     L=L+1
     @L,0 SAY '!'
    @L,40 SAY '!'
    @L,51 SAY '!'
    @L,63 SAY '!'
     @L,79 SAY '!'
     L=L+1
     @L,0 SAY '!'
    @L,40 SAY '!'
    @L,51 SAY '!'
    @L,63 SAY '!'
     @L,79 SAY '!'
     L=L+1
     @L,0 SAY '!'
    @L,40 SAY '!'
    @L,51 SAY '!'
    @L,63 SAY '!'
     @L,79 SAY '!'
     L=L+1
@L,0 SAY L3
L = L + 1
     @L,0 SAY '!'
     @L,53 SAY 'TOTAL :'
     @L,64 SAY WTOT PICTURE '@Z 999999.999'
     @L,79 SAY '!'
L=L+1
@L,0 SAY L3
L=L+1
     IF ESCPT<> 0
         @L,0 SAY '!'
         @L,10 SAY 'ESCOMPTE :'
         @L,25 SAY ESCPT
     ENDIF
       IF REMS<>0
          @L,34 SAY 'REMISE :'
          @L,42 SAY REMS
       ENDIF
              WNET= WTOT-((WTOT*ESCPT)/100+(WTOT*REMS)/100)
              @L,51 SAY 'NET A PAYER'
              @L,64 SAY WNET PICTURE '@Z 999999.999'
             @L,79 SAY '!'
L=L+1
@L,0 SAY L3
     L=L+1
           @L,0 SAY '!'
                @L,79 SAY '!'
       L=L+1
         SELECT 5
        IF MDPA1='N'
                 @L,0 SAY '!'
    		 @L,1 SAY '1-Mode de payement : NON PAYER'
                 @L,79 SAY '!'
L=L+1
       ENDIF
       IF MDPA1='T'
               @L,0 SAY '!'
               @L,1 SAY  '1-Mode de payement :'
               @L,24 SAY 'TRAITE Nø'
               @L,34 SAY  NMCH1
               @L,43 SAY 'DATE :'
               @L,49 SAY DATT1
               @L,58  SAY 'MONT.' 
               @L,64 SAY MNTP1    PICTURE '@Z 999999.999'
               @L,79 SAY '!'
            L=L+1
       ENDIF
       IF MDPA1='C'
                @L,0 SAY '!'
                @L,1 SAY '1-Mode de payement :'
                @L,24 SAY 'CHEQUE Nø'
                @L,34 SAY NMCH1
                @L,45 SAY BNQE1
                @L,58 SAY 'MONT.' 
                @L,64 SAY MNTP1    PICTURE '@Z 999999.999'
                @L,79 SAY '!'
               L=L+1
            ENDIF
      IF MDPA1='E'
                @L,0 SAY '!'
                @L,1 SAY '1-Mode de payement :'
                @L,24 SAY 'Espece'
                @L,58  SAY 'MONT.' 
                @L,64 SAY MNTP1   PICTURE '@Z 999999.999'
                @L,79 SAY '!'
            L=L+1
    ENDIF
       IF MDPA2='N'
             @L,0 SAY '!'
             @L,1 SAY '2-Mode de payement: NON PAYER'
             @L,79 SAY '!'
         L=L+1
       ENDIF
       IF MDPA2='T' 
               @L,0 SAY '!'
               @L,1 SAY '2-Mode de payement:'
               @L,24 SAY 'TRAITE Nø'
               @L,34 SAY  NMCH2
               @L,43 SAY 'DATE :'
               @L,49 SAY DATT2
               @L,58  SAY 'MONT.' 
               @L,64 SAY MNTP2 PICTURE '@Z 999999.999'
             @L,79 SAY '!'
            L=L+1
       ENDIF
      IF MDPA2='C'
         @L,0 SAY '!'
        @L,1 SAY '2-Mode de payement:'
                @L,21 SAY 'CHEEQUE Nø'
                @L,31 SAY NMCH2
                @L,45 SAY BNQE2
                @L,58  SAY 'MONT.' 
                @L,64 SAY MNTP2  PICTURE '@Z 999999.999'
                @L,79 SAY '!' 
           L=L+1
        ENDIF
      IF MDPA2='E'
              @L,0 SAY '!'
              @L,1 SAY '2-Mode de payement:'
                @L,24 SAY 'Espece'
                 @L,58  SAY 'MONT.' 
                @L,64 SAY MNTP2   PICTURE  '@Z 999999.999'
                 @L,79 SAY '!' 
           L=L+1
       ENDIF
         IF MDPA3='N'
            @L,0 SAY '!'
            @L,1 SAY '3-Mode de payement : NON PAYER'
            @L,79 SAY '!' 
          L=L+1
         ENDIF
       IF MDPA3='T'
               @L,0 SAY '!'
               @L,1 SAY '3-Mode de payement:'
               @L,24 SAY 'TRAITE Nø'
               @L,33 SAY  NMCH3
               @L,43 SAY 'DATE :'
               @L,43 SAY DATT3
               @L,58  SAY 'MONT.' 
               @L,64 SAY MNTP3  PICTURE '@Z 999999.999'
                @L,79 SAY '!'
            L=L+1
       ENDIF
      IF MDPA3='C'
            @L,0 SAY '!'
                @L,1 SAY '3-Mode de payement:'
                @L,24 SAY 'CHEEQUE Nø'
                @L,34 SAY NMCH3
                @L,43 SAY BNQE3
                @L,58  SAY 'MONT.' 
                @L,64 SAY MNTP3  PICTURE '@Z 999999.999'
                @L,79 SAY '!' 
           L=L+1
       ENDIF
      IF MDPA3='E'
        @L,0 SAY '!'
        @L,1 SAY '3-Mode de payement:'
                @L,24 SAY 'Espece'
                @L,58  SAY 'MONT.' 
                @L,64 SAY MNTP3  PICTURE '@Z 999999.999'
                @L,79 SAY '!' 
                 L=L+1
      ENDIF
       @L,0 SAY '!'
       @L,1 SAY L1
       @L,79 SAY '!'  
         L=L+1
           @L,5 SAY 'LE RESPONSABLE'
           @L,60 SAY 'CLIENT'
           @L,60 SAY '       ' 
REPLACE ETAL WITH WZZ
	 IF WZ=2 
   EXIT
 ENDIF
IF EOF()
   EXIT
ENDIF
SKIP
WTOT = 0
ENDDO
     STORE .F. TO DEB
                  SET PRINT OFF
                  SET DEVICE TO SCREEN
ENDDO
SELECT 1
USE  
SELECT 3
USE  
SELECT 4
USE 
SELECT 5
USE 
RETURN
*
*
