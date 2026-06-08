****CONSULTATION DES MVTS PAR ARTICLE ****
***MSCON3.PRG
set talk off
set date french
SET SCORE OFF
ZZ=0
L = 6
K=0
TJ=0
TM=0
TA=0
K=0
	LNU = SPACE (16)
	REP1 = SPACE (1)
do color with "F"
clea
USE MSFMVT
        @1,0 SAY SPACE(80)
	@24,0 SAY SPACE(80)
	do color with "B"
	@ 2,11 SAY "C O N S U L T A T I O N     D E S       M O U V E M E N T S"
        @0,0 SAY SPACE(80)
        @0,0 SAY nomst
        @0,64 SAY "Gestion De Stock"
        @3,1 TO 21,78 DOUBLE
STORE .T. TO SBOUC
DO WHILE SBOUC
	STORE .T. TO COD
	DO WHILE COD
	do color with "J"
	@ 12,10 SAY 'DONNER LE NUMERO ARTICLE :  '
	@ 12,40 GET LNU
	READ
	@ 12,40 SAY LNU
	IF LNU = '                '
	STORE .F. TO SBOUC
	  K=1 
	  EXIT
	ENDIF
	STORE .F. TO COD
	ENDDO
 IF K=1
   EXIT
 ENDIF
	do color with "J"
	@ 12,10
        @3,21 TO 20,21
        @3,30 TO 20,30
        @3,36 TO 20,36
        @3,42 TO 20,42 
        @3,48 TO 20,48 
        @3,58 TO 20,58
        @3,67 TO 20,67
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
        @3,58 SAY "Ñ"
        @5,58 SAY "Å"
        @3,67 SAY "Ñ"
        @5,67 SAY "Å"

	@21,21 SAY "Ï"
	@21,30 SAY "Ï"
	@21,36 SAY "Ï"
	@21,42 SAY "Ï"
	@21,48 SAY "Ï"
	@21,58 SAY "Ï"
	@21,67 SAY "Ï"
	STORE .T. TO SBOUC
	STORE .T. TO LEC
	REP = SPACE (1)
      STORE ' ' TO ZREP
	do color with "I"
	@ 04,04 SAY '     Num.Art    '
	@ 04,22 SAY 'Date.Mvt'
	@ 04,31 SAY 'Q/Ent'
	@ 04,37 SAY 'Q/Sor'
	@ 04,43 SAY  'Solde'
	@ 04,49 SAY  'Num. F/A'
	@ 04,59 SAY  'Num. Ach'
	@ 04,68 SAY 'P. Revient'
        set filter to numa9 = lnu
	DO WHILE .NOT. EOF()
	do color with "F"
	ZZ=ZZ+1
	@ 23,65 SAY ZZ
	IF NUMA9 <> LNU
         SKIP
	  LOOP
	ENDIF
	@ L,02 SAY NUMA9
	@ L,22 SAY JJ
	@ L,24 SAY '/'
	@ L,25 SAY MM
	@ L,27 SAY '/'
	@ L,28 SAY AA pict '@z 99'
        replace qte with 0
	if upper(codp) = 'E'
	@ L,31 SAY QTE pict '@z 99999'
	else
	@ L,37 SAY QTE pict '@z 99999'
	endif
	@ L,43 SAY sold pict '@z 99999'
	@ L,49 SAY NUMF
	@ L,59 SAY NUMB
	@ L,68 SAY prev pict '@z 99 999,999'
	SKIP
	IF L = 20
	ZREP = ' '
        @24,0 SAY SPACE(80)
     @ 24,20 SAY 'Vouslez-vous Continuer La  Consultation   (O/N)  '
     @ 24,78  GET ZREP
     READ
        SET COLO TO W
     ZREP=UPPER(ZREP)
     IF ZREP = "N"
        STORE .F. TO SBOUC
        STORE .F. TO LEC
	K=1
        exit
     ENDIF
	  L=20
   do while .not. l<6
        wnuma9=space(16)
        wjj=0
        wmm=0
        waa=0
        wqte=0
        wsold=0
        wnumb=SPAC(8)
        wnumF=SPAC(9)
	wprev=0
	do color with "F"
	@ L,02 SAY wNUMA9
	@ L,21 SAY wJJ pict '@z 999'
	@ L,24 SAY wMM pict '@z 999'
	@ L,27 SAY wAA pict '@z 999'
	@ L,31 SAY wQTE pict '@z 99999'
	@ L,37 SAY wQTE pict '@z 99999'
	@ L,43 SAY wsold pict '@z 99999'
	@ L,49 SAY wNUMF
	@ L,59 SAY wNUMB
	@ L,68 SAY wprev pict '@z 99 999,999'
	l=l-1
   enddo
	ENDIF
	L=L+1
   ENDDO
 IF K=1
   EXIT
 ENDIF
     STORE .F. TO SBOUC
        @24,0 SAY SPACE(80)
	@ 24,10 SAY 'Fin Fichier Taper (RETURN)'
	@ 24,36 GET REP1
	READ
   ENDDO
close data
set filt to
return
**
*
