**************************
l=l+1
ZREP=" "
ljj=wjj
lmm=wmm
laa=waa
lnumf=wnumf
lnumb=wnumb
lgn=wlg
LCODE="E"
STORE .T. TO SBOUC
DO WHILE SBOUC
   STORE .T. TO LEC
   DO WHILE LEC
sele 2
	LGN=LGN+1
IF L = 22
       DO WHILE  L > 6
      @ L,02 SAY '  '
      @ L,05 SAY '                '
            	@ L,22 SAY '                '
            	@ L,39 SAY '       '
         	@ L,47 say '       '
         	@ L,56 SAY '          '
         	@ L,67 SAY '           '
      L=L-1
	ENDDO
**LGN = 1
l=7
ENDIF
       
      @ L,02 SAY LGN PICT '@Z 99'
      @ L,05 GET LNUMART
      READ
      @ L,05 SAY LNUMART
      IF LNUMART = '                '

         SET COLO TO /W
         @24,0
         	    B = ' '
         DO WHILE .NOT. B$"OoNn"
         @ 24,30 SAY "Voulez-vous Continuer La Saisie  (O/N)  :  " GET B pict "!"
         READ
         @24,0
	 enddo
         SET COLO TO W
		if upper(B)="O"
		LGN=LGN-1
		         LOOP
		endif

         STORE .F. TO LEC
         	       STORE .F. TO SBOUC
         	       K=1
         	       EXIT
      ENDIF
      SEEK LNUMART
      IF EOF()
         SET COLO TO /W
         @24,0
         	    B = ' '
         @ 24,30 SAY "ARTICLE N 'EXISTE PAS !!! " GET B
         READ
         @24,0
         SET COLO TO W
         	    LNUMART ='                '
	 	   lgn=lgn-1
         @L,5 SAY SPACE(16)
         LOOP
      ENDIF
      	LNUMA9 = lnumart
      	LDESIG = DESIG
      	LSTOCMIN = STOCMIN
      	LQTESTK = QTESTK
      	LCODEF1 = CODEF1
      IF ZREP # "C"
      	Lprrev = prrev
      	Lprven = prven
      ENDIF
         	@ L,22 SAY SUBSTR(LDESIG,1,16)
         	@ L,39 SAY LQTESTK PICT '@Z 999 999'
      STORE .T. TO NAR
      DO WHILE NAR
         
         	@ L,47 GET LQTE PICT '@z 999 999'
         	READ
         	@ L,47 SAY LQTE PICT '@z 999 999'
         
         
         IF LQTE<=0
            LOOP
         ENDIF
               STORE .F. TO NAR
         	ENDDO
         
         	@ L,56 GET Lprrev PICT '@z 99 999,999'
         	READ
         	@ L,56 SAY Lprrev PICT '@z 99 999,999'
 
         	@ L,67 GET Lprven PICT '@z 99 999,999'
         	READ
         	@ L,67 SAY Lprven PICT '@z 99 999,999'

	LVAL = LQTE * LPRREV
	LVALT = LVALT + LVAL
	LVAL1= LQTE * LPRVEN
	LVALT1= LVALT1+ LVAL1

         	@ 23,67 SAY LVALT1 PICT '@z 999 999,999'
         	@ 23,30 SAY LVALT PICT '@z 999 999,999'
         
         SET COLO TO /W
         ZREP=" "
         DO WHILE .NOT. ZREP$"RrCcVv"
            @ 24,0 SAY '  (C)ORRIGER   ³  (V)alider + Autre Saisie  ³   (R)etour au Menu + Validation' GET ZREP PICT "!"
            READ
            @ 24,0
         ENDDO
         SET COLO TO W
         ZREP=UPPER(ZREP)
         IF ZREP="R"
       	      K=1
    	 ENDIF
          
            IF ZREP = "R" .OR. ZREP="V"
               	  LQTESTK = LQTESTK + LQTE
            
		WPRREV = PRREV
		WPRVEN = PRVEN
                REPLACE QTESTK WITH LQTESTK
                REPLACE PRREV WITH LPRREV
                REPLACE PRVEN WITH LPRVEN
                REPLACE NUMA WITH LNUMB
		sele 1
            APPEND BLANK
            	LNUMA9 = LNUMART
            	LNUMA9=UPPER(LNUMA9)
            	REPLACE NUMA9 WITH LNUMA9
            	REPLACE NUMB WITH LNUMB
            	REPLACE NUMF WITH LNUMF
            	REPLACE codp WITH Lcode
            	REPLACE JJ WITH LJJ
            	REPLACE MM WITH LMM
            	REPLACE AA WITH LAA
            	REPLACE QTE WITH LQTE
            	REPLACE LG WITH LGN
                REPLACE PREV WITH LPRREV
                REPLACE PVEN WITH LPRVEN
                REPLACE APREV WITH WPRREV
                REPLACE APVEN WITH WPRVEN
                REPLACE sold WITH Lqtestk
		ZZ=1
            
         IF K=1
            
            STORE .F. TO LEC
            EXIT
         ENDIF
         L=L+1
IF ZZ=1
LNUMART="                "
	LQTE = 0
*LNUMB="         "

ZZ=0
LOOP
ENDIF
         LOOP
         
      ENDIF
      IF ZREP="C"
		LGN=LGN-1
		LVALT=LVALT - LVAL
		LVAL=0
		LVALT1=LVALT1 - LVAL1
		LVAL1=0
        	LOOP
      ENDIF
      
      
      
      ***********VALIDATION*********
      	  L=7
      DO WHILE L< 22
         @L,1 SAY SPACE(9)
         @L,12 SAY SPACE(7)
         @L,21 SAY SPACE(7)
         @L,39 SAY SPACE(30)
         @L,70 SAY SPACE(8)
         L=L+1
      ENDDO
      STORE .F. TO LEC
   ENDDO
   IF K=1
      EXIT
   ENDIF
   STORE .F. TO SBOUC
ENDDO
close data
return

**
*
