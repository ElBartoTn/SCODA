SET TALK OFF
ZREP = ' '
@ 23,20 SAY 'Si Fin Consultation Taper (O) Sinon (ENTER) : '
@ 23,63 get zrep
read
@ 23,63 say zrep
@23,20
zrep=upper(zrep)
if zrep= 'O'
	store .t. to sbouc
	store .f. to lec
	use
	return
endif
	  L=7
	CA = 7
	@ 7,0 CLEAR
	STORE .T. TO CAD
	DO WHILE CAD
	IF CA <> 22
	  @ CA,3 SAY ':'
	  @ CA,79 SAY ':'
	  CA=CA+1
	  LOOP
	ENDIF
	STORE .F. TO CAD
	ENDDO
	@ 22,3 SAY L1
