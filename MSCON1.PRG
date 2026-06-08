***** MSCON1.PRG ***
set talk off
set date french
set century on
SET SCORE OFF
ZZ=0
K=0
L = 6
	REP1 = SPACE (1)
LJJ=0
LMM=0
LAA=0
LJJF=0
LMMF=0
LAAF=0
do color with "F"
clea
USE MSFMVT
        @1,0 SAY SPACE(80)
        @24,0 SAY SPACE(80)
	@ 2,11 SAY "C O N S U L T A T I O N     D E S       M O U V E M E N T S"
        @0,0 SAY SPACE(80)
        @0,0 SAY nomst
        @0,63 SAY "Gestion De Stock"
        @3,1 TO 21,78 DOUBLE

STORE .T. TO SBOUC
DO WHILE SBOUC
	do color with "B"
	@ 10,10 SAY 'DONNER LA DATE DEBUT SOUS/F JJ/MM/AA : '
	@ 12,10 SAY 'DONNER LA DATE FIN   SOUS/F JJ/MM/AA : '
	do color with "F"
	@ 10,48 GET LJJ PICTURE '99' RANGE 1,31
	READ
	@ 10,48 SAY LJJ PICTURE '99'
	IF LJJ = 0
          STORE .F. TO SBOUC
	   k=1
	   exit
	ENDIF
	@ 10,50 SAY '/'
	@ 10,51 GET LMM PICTURE '99' RANGE 1,12
	READ
	@ 10,51 SAY LMM PICTURE '99'
	@ 10,53 SAY '/'
        @ 10,54 GET LAA PICTURE '9999'
	READ
        @ 10,54 SAY LAA PICTURE '9999'
	@ 12,48 GET LJJF PICTURE '99' RANGE 1,31
	READ
	@ 12,48 SAY LJJF PICTURE '99'
	@ 12,50 SAY '/'
	@ 12,51 GET LMMF PICTURE '99' RANGE 1,12
	READ
	@ 12,51 SAY LMMF PICTURE '99'
	@ 12,53 SAY '/'
        @ 12,54 GET LAAF PICTURE '9999'
	READ
        @ 12,54 SAY LAAF PICTURE '9999'
	@ 10,5 SAY SPACE(65)
	@ 12,5 SAY SPACE(65)
	do color with "J"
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
	do color with "F"
        FDAT=STR(AA,4)+STR(MM,2)+STR(JJ,2)
        DAT=STR(LAA,4)+STR(LMM,2)+STR(LJJ,2)
        DATF=STR(LAAF,4)+STR(LMMF,2)+STR(LJJF,2)
        set filt to str(laa,4)+str(lmm,2)+str(ljj,2) <= str(aa,4)+str(mm,2)+str(jj,2) .and. str(laaf,4)+str(lmmf,2)+str(ljjf,2) >= str(aa,4)+str(mm,2)+str(jj,2)
	IF FDAT < DAT
         SKIP
	ENDIF
	IF FDAT > DATF
         SKIP
	ENDIF
	DO WHILE .NOT. EOF()
	ZZ=ZZ+1
	@ 23,65 SAY ZZ
	@ L,02 SAY NUMA9
	@ L,22 SAY JJ
	@ L,24 SAY '/'
	@ L,25 SAY MM
	@ L,27 SAY '/'
	@ L,28 SAY AA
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
     ZREP=UPPER(ZREP)
     IF ZREP = "N"
        STORE .F. TO SBOUC
        STORE .F. TO LEC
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
	@ L,02 SAY wNUMA9
	@ L,22 SAY wJJ pict '@z 999'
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
 if k=1
  exit
 endif
     STORE .F. TO SBOUC
        @24,0 SAY SPACE(80)
	@ 24,10 SAY 'Fin Fichier Taper (RETURN)'
	@ 24,36 GET REP1
	READ
   ENDDO
set filt to
return
****
**
