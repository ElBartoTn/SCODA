set scor off
SET TALK OFF
PAGE=0
A=SPACE(1)
totpr = 0
totpv = 0
NART=SPACE(8)
L=66
S=0
sele a
USE MSFMVT index msfmvt
sele b
USE MSFART index msfart
sele a
CLEAR
        SET COLO TO /W

        @1,0              
        @24,0
	@ 1,12 SAY "E T A T    D ' E D I T I O N   D ' U N   B O N   D ' A C H A T "
        SET COLO TO W
	set colo to gr/r
        @0,0              
        @0,0 SAY nomst
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @11,17 TO 13,70
        @ 10,16 TO 14,71 DOUBLE 


D1='---------------------------------------------------------------------------------------------------------'
D2=':   Nø LG :     Ref. Art   :        Designation                : Quantite : Prix Revient :  Prix Vente  :'  

STORE .T. TO BOUC
DO WHILE BOUC
SET CONF ON
   @12,51 SAY SPACE(16) 
   NART="        "
	@ 12,19 SAY " DONNER LE No DU BON D'ACHAT : "
	@ 12,51 GET NART
	READ
        @12,51 SAY NART
SET CONF OFF
IF NART="        "
   @12,51 SAY SPACE(8) 
	EXIT
ENDIF
seek nart
SET FILTER TO NUMB=NART
  if numb#nart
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
	  @ 1,84 SAY "GESTION DE STOCK"
	  @ 2,37 SAY "ETAT D'UN BON D'ACHAT"
	  @ 2,89 SAY "PAGE : "
	  @ 2,95 SAY PAGE PICTURE '@Z 9999'
	  @ 3,06 say 'Date : '
	  @ 3,13 say jj pict '@z 99'
	  @ 3,15 say  '/'
	  @ 3,16 say mm pict '@z 99'
	  @ 3,18 say '/'
	  @ 3,19 say aa pict '@z 99'
	  @ 3,35 say 'No FACTURE : '
	  @ 3,49 say NUMF
	  @ 3,60 say "No BON D'ACHAT : "
	  @ 3,77 say NUMB
	  @4,05 SAY D1
	  @5,05 SAY D2
	  @6,05 SAY D1
	  L=7
	ENDIF
	@ L,05 SAY ':'
	@ L,07 SAY lg
	@ L,15 SAY ':'
	@ L,16 SAY NUMA9
	@ L,32 SAY ':'
num =numa9
sele b
seek num
wdes= desig
        @ L,33 SAY wdes
sele a
        @ L,68 SAY ':'
	@ L,70 SAY qte
	@ L,79 SAY ':'
	@ L,81 SAY prev pict '@z 999 999,999'
	@ L,94 SAY ':'
	@ L,97 SAY pven pict '@z 999 999,999'
	@ L,109 SAY ':'
	totpr =totpr + prev * qte
	totpv =totpv + pven * qte
	L=L+1
   IF L>56
      @ L,05 SAY D1
      S=2
   ENDIF
   SKIP
   IF EOF()
      @ L,05 SAY D1 
EXIT
   ENDIF
   IF S=0
      @ L,05 SAY D1
   ENDIF
	L=L+1
ENDDO
SET FILT TO
	l=l+1
	@ L,81 SAY totpr pict '@z 999 999,999'
	@ L,94 SAY ':'
	@ L,97 SAY totpv pict '@z 999 999,999'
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