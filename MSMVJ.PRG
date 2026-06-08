seT TALK OFF
SET SCOR OFF
SET DATE FREN
REP=SPACE(1)
LJJ=0
LMM=0
LAA=0
LJJF=0
LMMF=0
LAAF=0
PAGE=0
S=0
L=66
USE MSFMVT
CLEAR
        SET COLO TO /W
        @1,0              
        @24,0              
	@ 1,15 SAY "E T A T    D E S   M O U V E M E N T S   P A R   J O U R"
        SET COLO TO W
	set colo to gr/r
        @0,0              
        @0,0 SAY nomst
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @8,17 TO 14,70

D1='-------------------------------------------------------------------------------------------------'
D2=':   Nø ARTICLE    : Nø B.ACHAT: Nø FAC/AVO :   DATE   :QT.ET :QT.SR :  SOLDE    :    PRIX REV   :' 

STORE .T. TO WAR
DO WHILE WAR 

	@ 10,10 SAY 'DONNER LA DATE DEBUT SOUS/F JJ/MM/AA : '
	@ 12,10 SAY 'DONNER LA DATE FIN SOUS/F JJ/MM/AA : '
	@ 10,48 GET LJJ PICTURE '99' RANGE 1,31
	READ
	@ 10,48 SAY LJJ PICTURE '99'
	IF LJJ = 0
          STORE .F. TO SBOUC
	   k=1
	  CLOSE DATA
	  RETURN
	ENDIF
	@ 10,50 SAY '/'
	@ 10,51 GET LMM PICTURE '99' RANGE 1,12
	READ
	@ 10,51 SAY LMM PICTURE '99'
	@ 10,53 SAY '/'
	@ 10,54 GET LAA PICTURE '99'
	READ
	@ 10,54 SAY LAA PICTURE '99'
	@ 12,46 GET LJJF PICTURE '99' RANGE 1,31
	READ
	@ 12,46 SAY LJJF PICTURE '99'
	@ 12,48 SAY '/'
	@ 12,49 GET LMMF PICTURE '99' RANGE 1,12
	READ
	@ 12,49 SAY LMMF PICTURE '99'
	@ 12,51 SAY '/'
	@ 12,52 GET LAAF PICTURE '99'
	READ
	@ 12,52 SAY LAAF PICTURE '99'
	@ 10,5 SAY SPACE(65)
	@ 12,5 SAY SPACE(65)

STORE .F. TO WAR
ENDDO

SET PRINT ON
SET DEVICE TO PRINT
@0,0 SAY CHR(15)
	DAT=STR(LAA,2)+STR(LMM,2)+STR(LJJ,2)
	DATF=STR(LAAF,2)+STR(LMMF,2)+STR(LJJF,2)
	DO WHILE .NOT. EOF()
	FDAT=STR(AA,2)+STR(MM,2)+STR(JJ,2)
	IF FDAT < DAT
         SKIP
	  LOOP
	ENDIF
	IF FDAT > DATF
         SKIP
	  LOOP
	ENDIF
        S=0
	IF L > 56
	  PAGE=PAGE+1
	  @ 1,12 SAY nomst
	  @ 1,89 SAY 'GESTION DE STOCK'
	  @ 2,37 SAY 'ETAT DES MOUVEMENTS DU :  '
	  @ 2,63 SAY Ljj
	  @ 2,65 SAY '/'                          
	  @ 2,66 SAY Lmm
    	  @ 2,68 SAY '/'                          
	  @ 2,69 SAY Laa
	  @ 2,94 SAY 'PAGE : '
	  @ 2,100 SAY PAGE PICTURE '@Z 9999'
	  @3,10 SAY D1
	  @4,10 SAY D2
	  @5,10 SAY D1
	  L=6
	ENDIF

	@ L,10 SAY ':'
	@ L,12 SAY NUMA9
	@ L,28 SAY ':'
	@ L,31 SAY NUMB
	@ L,40 SAY ':'
        @ L,44 SAY NUMF
        @ L,53 SAY ':'
	@ L,55 SAY JJ PICTURE '@Z 99'
	@ L,57 SAY '/'
	@ L,58 SAY MM PICTURE '@Z 99'
	@ L,60 SAY '/'
	@ L,61 SAY AA PICTURE '@Z 99'
	@ L,64 SAY ':'
	@ L,71 SAY ':'
	if upper(codp) = 'E'
        @ L, 65 SAY QTE
	else
        @ L, 72 SAY QTE
	endif
        @ L,78 SAY ':'
        @ L,83 SAY SOLD
        @ L, 90 SAY ':'
	@ L,96 SAY PREV      
	@ L,106 SAY ':'
	L=L+1

   IF L>56
      @ L,10 SAY D1
      S=2
   ENDIF
       SKIP
   IF EOF()
      @ L,10 SAY D1
      EXIT
   ENDIF
   IF S=0
      @ L,10 SAY D1
   ENDIF
	L=L+1

	ENDDO
@L,0 SAY CHR(18)
SET PRINT OFF
SET DEVICE TO SCREEN
close data
return
**
*

