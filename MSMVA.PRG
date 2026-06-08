set scor off
SET TALK OFF
PAGE=0
A=SPACE(1)
NART=SPACE(16)
L=66
S=0
USE MSFMVT
CLEAR
        SET COLO TO /W

        @1,0              
        @24,0
	@ 1,12 SAY "E T A T    D E S  M O U V E M E N T S   P A R   A R T I C L E"
        SET COLO TO W
	set colo to gr/r
        @0,0              
        @0,0 SAY nomst
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @11,17 TO 13,70
        @ 10,16 TO 14,71 DOUBLE 


D1='-------------------------------------------------------------------------------------------------'
D2=':   Nø ARTICLE    : Nø B.ACHAT: Nø FAC/AVO :   DATE   :QT.ET :QT.SR : PR. VEN.  :    PRIX REV   :'  

STORE .T. TO BOUC
DO WHILE BOUC
SET CONF ON
   @12,51 SAY SPACE(16) 
   NART="                "
	@ 12,19 SAY ' DONNER LE NUMERO ARTICLE   : '
	@ 12,51 GET NART
	READ
        @12,51 SAY NART
SET CONF OFF
IF NART="                "
   @12,51 SAY SPACE(16) 
	EXIT
ENDIF
SET FILTER TO NUMA9=NART
  if numa9#nart
	skip
  endif

SET PRINT ON
SET DEVICE TO PRINT
@0,0 SAY CHR(15)
DO WHILE .NOT. EOF()
S=0
	IF L > 56
	  PAGE=PAGE+1
	  @ 1,12 SAY NOMST
	  @ 1,89 SAY 'GESTION DE STOCK'
	  @ 2,37 SAY 'ETAT DES MOUVEMENTS PAR ARTICLE'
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
        @ L,79 SAY PVEN PICT '@Z 999 999,999'
        @ L, 90 SAY ':'
	@ L,94 SAY PREV  PICT '@Z 999 999,999'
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
SET FILT TO
	@ L,0 SAY '  '
@0,0 SAY CHR(18)
SET PRINT OFF
SET DEVICE TO SCREEN
ENDDO
close data
return
**
*
