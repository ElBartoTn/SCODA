  

clea
SET CONF ON
set talk off
set date french
SET SCORE OFF
sele 1
USE MSFART INDEX MSFART
*sele 2
*use fwork
sele 1
znumart=space(6)
zqtestk =0
qte =0
c=0
S=0
LCODEF1=SPACE(9)
LFAM=SPACE(7)
        SET COLO TO /W
        @1,0 
        @24,0 
	@ 1,15 SAY "C O N S U L T A T I O N   D E S  A R T I C L E S "
        SET COLO TO W
	set colo to gr/r
        @0,0 
        @0,0 SAY "  T. E. T."
        @0,64 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @11,22 TO 13,60
	SET COLO TO GR/R
	@9,20 TO 15,62	
	SET COLO TO W
        REPE = ' '
	STORE .T. TO NN
	DO WHILE NN
	b=" "
	@ 12,24 SAY 'Imprimante / Ecran   [I/E] :  ' get b
	read
	if upper(b)#'I' .AND. UPPER(B)#'E'
	   loop
	endif
	store .f. to nn 
	enddo

@ 9,20 SAY '                                                  '        
@10,20 SAY '                                                  '        
@11,20 SAY '                                                  '        
@12,20 SAY '                                                  '        
@13,20 SAY '                                                  '        
@14,20 SAY '                                                  '        
@15,20 SAY '                                                  '        
*@8,18 TO 16,65 DOUBLE
ZZ=0
	L = 6
	ZWV = 0
	REP1 = SPACE (1)
IF UPPER(B)='E'
CLEAR
SET COLO TO /W
        @1,0               
        @24,0                
	@ 1,15 SAY " C O N S U L T A T I O N     D E S       A R T I C L E S"
        SET COLO TO W
	set colo to gr/r
        @0,0              
        @0,0 SAY " T. E. T"    
        @0,63 SAY "Gestion De Stock"
	set colo to w	
        @3,17 TO 21,17 
        @3,39 TO 21,39
        @3,50 TO 21,50
        @3,64 TO 21,64

        @5,1 TO 5,78 
        @3,0 TO 21,79 DOUBLE

        @3,17 SAY "Ñ"
        @3,39 SAY "Ñ"
        @3,50 SAY "Ñ"
        @3,64 SAY "Ñ"
        
        @21,17 SAY "Ï"
        @21,39 SAY "Ï"
        @21,50 SAY "Ï"
        @21,64 SAY "Ï"
        
        @5,17 SAY "Å"
        @5,39 SAY "Å"
        @5,50 SAY "Å"
        @5,64 SAY "Å"

WNUMART=SPACE(16)
WDESIG=SPACE(30)


STORE .T. TO SBOUC
DO WHILE SBOUC
	REP = SPACE (1)

	@ 04,02 SAY '  REFERENCE'
	@ 04,19 SAY 'DESIGNATION'
	@ 04,40 SAY 'QTE. STOCK'
	@ 04,51 SAY 'PRIX REVIENT'
	@ 04,67 SAY 'VALEUR'

DO WHILE .NOT. EOF()

	ZZ=ZZ+1
	@ 23,2 SAY ZZ
	@ L,01 GET WNUMART
	READ
	@ L,01 SAY WNUMART

IF WNUMART #"                "
WNUMART=NUMART
SELE 1
SEEK NUMART
IF EOF()
close data 
return
endif

*	@ L,18 GET SUBSTR(DESIG,1,20)
	*READ
	@ L,18 SAY SUBSTR(DESIG,1,20)
	@ L,42 SAY QTESTK pict '999 999'
	@ L,54 SAY PRREV pict '@z 9 999,999'
	WVAL = PRREV 
	WVAL = WVAL * QTESTK
	ZWV = ZWV + WVAL
	@ L,65 SAY WVAL pict '@z 9 999 999,999'
IF L < 20
l=l+1
WNUMART=SPACE(16)
*SKIP
LOOP
ENDIF
*sele 2
*go top
*do while .not. eof()
*qte=wqtestk
*num=wnumart

	*@ L,42 get QTE pict '999 999'
	*read
	*@ L,42 SAY QTE pict '999 999'
       *replace wqtestk with qte
*sele 1
*seek num
 *      replace qtestk with qte

*sele 2

	*l=l+1
*
*if eof()
  *exit
*endif

	
*skip
*enddo

*zap
*sele 1
	REP = ' '
        SET COLO TO /W
        DO WHILE .NOT.  REP$"OoNn"
	@ 24,0              
	@ 24,10 SAY 'Voulez-vous  Continuer la Consultation  [O/N] :' GET REP PICT "!"
	READ
        ENDDO
        SET COLO TO W
	IF REP = 'N'
	  S=1
          EXIT
	ENDIF
         l=6
         do while l<21
        @ L,01 SAY '                '
	@ L,18 SAY Space(21)
	@ L,42 SAY '       '
	@ L,54 SAY '         '
	@ L,65 SAY '              '
        l=l+1
	 enddo
	l=5
ENDIF
	L=L+1
ENDDO
  IF S=1
    EXIT
  ENDIF

*l=6
*sele 2
*go top
*do while .not. eof()
*qte=wqtestk
*num=wnumart
*
	*@ L,42 get QTE pict '999 999'
	*read
	*@ L,42 SAY QTE pict '999 999'
       
*replace wqtestk with qte
*sele 1
*seek num
       *replace qtestk with qte
*sele 2
*
	*l=l+1
*
*if eof()
  *zap
  *exit
*endif
*
	*skip

*enddo
*zap

sele 1
        SET COLO TO /W
	@ 24,0             
	@ 24,5 SAY 'Fin fichier tapez (ENTER)  '
         SET COLO TO W
	@23,0
	@ 23,42 SAY 'TOT. DE LA VALEUR'
	@ 23,64 SAY ZWV pict '@z 99 999 999,999'
	@ 24,36 GET REP1
	READ

STORE .F. TO SBOUC
ENDDO

else
do msedar
endif
SET FILTER TO
SET CONF OFF
close data
return
****
***
**
*
