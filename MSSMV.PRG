

SET TALK OFF
SET SCORE OFF
CLEAR
        SET COLO TO /W
        @1,0 SAY SPACE(80)
        @24,0 SAY SPACE(80)
	@ 1,21 SAY "S U P P R E S S I O N   D ' U N   M O U V E M E N T"
        SET COLO TO W
	set colo to gr/r
        @0,0 SAY SPACE(80)
        @0,0 SAY "Patisserie Ben Tanfous"
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE


        @ 10,13 TO 12,66
	@ 11,16 SAY 'SI VOUS VOULLEZ SUPPRIMER UN MOUVEMENT IL FAUT'
        @ 12,19 TO 14,62
	@ 13,25 SAY 'LE RESAISIR AVEC UN CODE INVERSE'
        @12,19 SAY "                                           "
        @12,19 SAY "¿"
        @12,62 SAY "Ú"
	WAIT
