
SET SCOR OFF
SET TALK OFF  
SP = ''
WJJ=0
WMM=0
WAA=0
L=66
USE MSFART INDEX MSFART
CLEA

        SET COLO TO /W
        @1,0
        @24,0
	@ 1,15 SAY "E T A T  DU   S T O C K   M I N I M U M"

        SET COLO TO W
	set colo to gr/r
        @0,0 
        @0,0 SAY " E. T. E. L."
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @ 5,1 TO 5,78 DOUBLE
@ 3,18 SAY 'Ñ'
@ 3,37 SAY 'Ñ'
@ 3,47 SAY 'Ñ'
@ 3,59 SAY 'Ñ'
@ 3,68 SAY 'Ñ'

@ 22,18 SAY 'Ï'
@ 22,37 SAY 'Ï'
@ 22,47 SAY 'Ï'
@ 22,59 SAY 'Ï'
@ 22,68 SAY 'Ï'

@ 5,18 SAY 'Ø'
@ 5,37 SAY 'Ø'
@ 5,47 SAY 'Ø'
@ 5,59 SAY 'Ø'
@ 5,68 SAY 'Ø'

L=6
DO WHILE L<=21
      @ L,18 SAY '³'
      @ L,37 SAY '³'
      @ L,47 SAY '³'
      @ L,59 SAY '³'
      @ L,68 SAY '³'
      L=L+1
ENDDO
	@ 4,01 SAY '  No ARTICLE'
	@ 4,18 SAY '³'
	@ 4,21 SAY ' DESIGNATION'
	@ 4,37 SAY '³'
	@ 4,39 SAY 'QTE STC'
	@ 4,47 SAY '³'
	@ 4,49 SAY 'PRIX REV'
	@ 4,59 SAY '³'
        @ 4,60 SAY 'STC MIN'
        @ 4,68 SAY '³' 
        @ 4,70 SAY 'QTE … REL'
L=6
     DO WHILE .NOT. EOF()
	  IF QTESTK > STOCMIN
	     SKIP
	     LOOP
	  ENDIF
	IF L <=21
	@ L,02 SAY NUMART
	@ L,19 SAY SUBS(DESIG,1,18)
	@ L,39 SAY QTESTK PICT '@Z 999 999'
	@ L,48 SAY PRREV PICT '@Z 999 999,999'
	@ L,61 SAY STOCMIN PICT '@Z 999 999'
	VAR = STOCMIN
	VAR = VAR - QTESTK
	@ L,71 SAY VAR PICT '@Z 999 999'
	L=L+1
  SKIP
  LOOP
       ENDIF
AZ=" "
DO WHILE .NOT. AZ$"OoNn"
AZ=" "
SET COLO TO /W
@ 24,0 SAY '    VOULEZ VOUS CONTINUER A CONSULTER  [O/N]  :' GET AZ PICT '!'
READ
@24,0
ENDDO
SET COLO TO W
IF AZ ='O'
   L=21
   DO WHILE .NOT. L<=6

	@ L,02 SAY SPACE(16)
	@ L,19 SAY SPACE(18)
	@ L,39 SAY SPACE(7)
	@ L,48 SAY SPACE(11)
	@ L,61 SAY SPACE(7)
	@ L,71 SAY SPACE(7)
        L=L-1
   ENDDO
L=6
SKIP
LOOP
ENDIF

IF AZ='N'
   EXIT
ENDIF
ENDDO
SET COLO TO /W
@24,0
b=" "
@ 24,0 SAY '[ FIN FICHIER ]          TAPEZ SUR UNE TOUCHE POUR RETOURNER AU MENU ' get b
READ
SET COLO TO W
close data
return
**
*
