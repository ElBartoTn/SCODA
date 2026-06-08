CLEA
set talk off
set date french
SET SCORE OFF
ZZ=0
L = 6
K=0
REP1 = SPACE (1)
LJJ=00
LMM=00
LAA=00
USE MSFMVT
        SET COLO TO /W
        @2,0 
        @24,0 
	@ 2,11 SAY "C O N S U L T A T I O N     D E S       M O U V E M E N T S"
        SET COLO TO W
	set colo to gr/r
        @0,0 
        @0,1 SAY " E. T. E. L. "
        @0,63 SAY "Gestion De Stock"
	set colo to	
        @3,1 TO 21,78 DOUBLE
STORE .T. TO SBOUC
DO WHILE SBOUC
	IF IND = 1
        SET COLO TO RB/
        @8,16 TO 12,69
        SET COLO TO
	@ 10,19 SAY 'DONNER LA DATE SOUS/F JJ/MM/AA : '
	@ 10,51 GET LJJ PICTURE '99' RANGE 1,31
	READ
	@ 10,51 SAY LJJ PICTURE '99'
	@ 10,53 SAY '/'
		IF LJJ = 0
		   STORE .F. TO SBOUC
		   k=1
		   exit
        	ENDIF
	ENDIF


	IF IND = 2
	@ 10,19 SAY 'DONNER LA DATE SOUS/F MM/AA : '
	   FDAT=STR(MM,2)+STR(AA,2)
	ENDIF
	@ 10,54 GET LMM PICTURE '99' RANGE 1,12
	READ
	@ 10,54 SAY LMM PICTURE '99'
	IF LMM = 0
	   STORE .F. TO SBOUC
	   k=1
	   exit
	ENDIF
	@ 10,56 SAY '/'
	@ 10,57 GET LAA PICTURE '99'
	READ
	@ 10,57 SAY LAA PICTURE '99'
	@ 8,16 SAY SPACE(60)
	@ 9,16 SAY SPACE(60)
	@ 10,16 SAY SPACE(60)
	@ 11,16 SAY SPACE(60)
	@ 12,16 SAY SPACE(60)



        @3,21 TO 20,21
        @3,30 TO 20,30
        @3,36 TO 20,36
        @3,42 TO 20,42 
        @3,48 TO 20,48 
        @3,57 TO 20,57
        @3,66 TO 20,66

        @3,1 TO 21,78 DOUBLE

        @5,2 TO 5,77 
        @3,21 SAY "Ñ"
        @5,21 SAY "Å"
        @3,30 SAY "Ñ"
        @5,30 SAY "Å"
        @3,36 SAY "Ñ"
        @5,36 SAY "Å"
        @3,42 SAY "Ñ"
        @5,42 SAY "Å"
        @3,48 SAY "Ñ"
        @5,48 SAY "Å"
        @3,57 SAY "Ñ"
        @5,57 SAY "Å"
        @3,66 SAY "Ñ"
        @5,66 SAY "Å"

	@21,21 SAY "Ï"
	@21,30 SAY "Ï"
	@21,36 SAY "Ï"
	@21,42 SAY "Ï"
	@21,48 SAY "Ï"
	@21,57 SAY "Ï"
	@21,66 SAY "Ï"

	STORE .T. TO SBOUC
	STORE .T. TO LEC
	REP = SPACE (1)
        STORE ' ' TO ZREP
	@ 04,04 SAY '     Num.Art    '
	@ 04,22 SAY 'Date.Mvt'
	@ 04,31 SAY 'Q/Ent'
	@ 04,37 SAY 'Q/Sor'
	@ 04,43 SAY  'Solde'
	@ 04,49 SAY  'Num. Fac'
	@ 04,58 SAY  'Num. Ach'
	@ 04,67 SAY 'Pr. Revient'
	IF IND = 1
	    DAT=STR(LJJ,2)+STR(LMM,2)+STR(LAA,2)
	ENDIF
	IF IND = 2
	  DAT=STR(LMM,2)+STR(LAA,2)
	ENDIF
	DO WHILE .NOT. EOF()
	ZZ=ZZ+1
	@ 23,65 SAY ZZ
	IF IND = 1
	   FDAT=STR(JJ,2)+STR(MM,2)+STR(AA,2)
	ENDIF
	IF IND = 2
	   FDAT=STR(MM,2)+STR(AA,2)
	ENDIF
	IF DAT <> FDAT
         SKIP
	  LOOP
	ENDIF
	@ L,02 SAY NUMA9
	@ L,22 SAY JJ
	@ L,24 SAY '/'
	@ L,25 SAY MM
	@ L,27 SAY '/'
	@ L,28 SAY AA
	@ L,31 SAY QTE pict '@z 99999'
	@ L,43 SAY sold pict '@z 99999'
	@ L,49 SAY NUMF
	@ L,58 SAY NUMB
	@ L,68 SAY prev pict '@z 99 999,999'
	SKIP
    IF L = 20
	ZREP = ' '
        SET COLO TO /W
        @24,0  
        @24,20 SAY 'Vouslez-vous Continuer La  Consultation   (O/N)  '  GET ZREP
        READ
        @24,0
        SET COLO TO W
        ZREP=UPPER(ZREP)
        IF ZREP = "N"
        STORE .F. TO SBOUC
        STORE .F. TO LEC
        exit
     ENDIF
	  L=20
	CA = 7
   do while .not. l<6
        wnuma9=space(16)
        wjj=0
        wmm=0
        waa=0
        wqte=0
        wsold=0
        wnumb=SPACE(8)
        wnumF=SPAC(8)
	wprev=0
	@ L,02 SAY wNUMA9
	@ L,22 SAY wJJ pict '@z 999'
	@ L,24 SAY wMM pict '@z 999'
	@ L,27 SAY wAA pict '@z 999'
	@ L,31 SAY wQTE pict '@z 99999'
	@ L,43 SAY wsold pict '@z 99999'
	@ L,49 SAY wNUMF
	@ L,58 SAY wNUMB
	@ L,68 SAY wprev pict '@z 99 999,999'
	l=l-1
   enddo
     ENDIF
	L=L+1
   ENDDO
 if k=1
   exit
 endif
     STORE .F. TO SBOUC
        SET COLO TO /W
        @24,0 SAY SPACE(80)
	@ 24,10 SAY 'Fin Fichier Taper (RETURN)'
	@ 24,36 GET REP1
	READ
        SET COLO TO W
   ENDDO
close data
return
**
*
