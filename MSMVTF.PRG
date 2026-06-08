* Indentation du programme effectu‚e le 12/ 5/1988
*****  MSMVTC.PRG  ****
SET TALK OFF
SET SCORE OFF
SET DATE FRENCH
sele 1
use msfmvt index msfmvt1,msfmvt
sele 2
use msfart index msfart
	ZZ=1
	L = 7
	LJJ = 0
	LMM = 0
	LAA = 0
zz=1
K=0
LGN=0
wnumb=space(8)
	LNUMART = SPACE(16)
	LNUMA9 = SPACE(16)
	LNUMB = SPACE(8)
	LNUMF = SPACE(8)
	LQTE = 0
	LVAL = 0
	LVALT = 0
	LVAL1 = 0
	LVALT1 = 0
	TVAL = 0
	TVALT = 0
	TVAL1 = 0
	TVALT1 = 0

CLEAR
*************************************************
**********           GRILLE         *************
store .T. to znum
do while znum
   CLEA
   
   SET COLO TO /W
   @1,0 SAY SPACE(80)
   @24,0 SAY SPACE(80)
   	@ 1,07 SAY "C O N S U L T A T I O N    T O T A L    D E S   B O N    D' A C H A T"
   SET COLO TO W
   	set colo to gr/r
   @0,0 SAY SPACE(80)
   @0,0 SAY NOMST
   @0,64 SAY "Gestion De Stock"
   	set colo to w	
   @4,0 TO 22,79 doUBLE
   
   sele 1
   @ 10,10 SAY SPACE (65)
   
   
   *************************************************
   **********  SAISIE  DE  LA  GRILLE   ************
   
   	STORE .T. TO SBOUC
   	STORE .T. TO LEC
   	@ 05,02 SAY 'No BON ACHAT  '
   	@ 05,21 SAY '³'
   	@ 05,24 SAY '  Fournisseur'
   	@ 05,40 SAY '³'
   	@ 05,41 SAY '  Date  '
   	@ 05,49 SAY '³'
   	@ 05,50 SAY 'T. Prix R '
   	@ 05,63 SAY '³'
   	@ 05,66 SAY 'T. Prix V'
	@ 23,48 SAY 'TOTAL G. P V : '
	@ 23,15 SAY 'TOTAL G. P R : '
   @6,1 TO 6, 78
  * 	@ 06,4 SAY  'Å'
   	@ 06,21 SAY  'Å'
   	@ 06,40 SAY 'Å'
   	@ 06,49 SAY  'Å'
   	@ 06,63 SAY   'Å'
   
 *  	@ 04,4 SAY  'Ñ'
   	@ 04,21 SAY  'Ñ'
   	@ 04,40 SAY 'Ñ'
   	@ 04,49 SAY  'Ñ'
   	@ 04,63 SAY   'Ñ'
   
   @6,0 SAY "Ç"
   @6,79 SAY   "¶"
   
   L=7
   do WHILE L< 22
*      @L,4 SAY "³"
      @L,21 SAY "³"
      @L,40 SAY "³"
      @L,49 SAY "³"
      @L,63 SAY "³"
      L=L+1
   ENDdo
*   @22,4 SAY "Ï"
   @22,21 SAY "Ï"
   @22,40 SAY "Ï"
   @22,49 SAY "Ï"
   @22,63 SAY "Ï"
   
   
   
   SET COLO TO /W
   rep=" "
   set colo to w

   LCODE=" "
   L=6
SET FILT TO UPPER(codp) = 'E'
if upper(codp) = 'S'
	skip
endif
   do while .NOT. EOF()
**if upper(codp) = 'S'
**	skip
**	loop
**endif
if LG = 0
	skip
	loop
endif
      L=L+1
      IF L > 21
         do WHILE  L > 7
            L=L-1
            @ L,02 SAY '  '
            @ L,05 SAY '                '
            	@ L,22 SAY '                 '
            	@ L,41 say '        '
            	@ L,50 SAY '            '
            	@ L,64 SAY '              '
            	ENDdo
            l=7
         ENDIF
         
         @ L,05 SAY NUMB
	znumb=numb
	
         nart=numa9
         sele 2
         seek nart
         	Lcodef1 = codef1
         	@ L,22 SAY LCODEF1
               if lcodef1 # wcodf
                 sele 1
                 SKIP
                 loop
               endif
	sele 1
         
     ****    	@ L,47 say DATE PICT '@z 999 999'
   	@ L,41 SAY JJ PICTURE '@z 99'
   	@ L,43 SAY '/'
   	@ L,44 SAY MM PICTURE '@z 99'
   	@ L,46 SAY '/'
   	@ L,47 SAY AA PICTURE '@z 99'
         
	IF ZZ=1         
         	@ L,51 SAY prev PICT '@z 99 999,999'
         	@ L,65 SAY pven PICT '@z 99 999,999'
		ZZ=0
	ENDIF
         DO WHILE  .NOT. ZNUMB #NUMB
         	TVAL = QTE * PREV
         	TVALT = TVALT + TVAL
         	TVAL1 = QTE * PVEN
         	TVALT1 = TVALT1 + TVAL1
         
         	LVAL = QTE * PREV
         	LVALT = LVALT + LVAL
         	LVAL1 = QTE * PVEN
         	LVALT1 = LVALT1 + LVAL1
		skip
	ENDDO
*if znumb = numb
*loop
*endif
	znumb =numb
         	@ L,51 SAY LVALT PICT '@z 999 999,999'
         	@ L,65 SAY LVALT1 PICT '@z 999 999,999'
         	@ 23,63 SAY TVALT1 PICT '@z 99 999 999,999'
         	@ 23,30 SAY TVALT PICT '@z 99 999 999,999'
         lvalt = 0
	 lvalt1 = 0
         if l = 21
            SET COLO TO /W
            ZREP=" "
            do WHILE .NOT. ZREP$"oOnN"
               @ 24,0 SAY '  Pour  Continuer La Consultation  Taper (O) Sinon (N) ' get zrep
               READ
               @ 24,0
            ENDdo
            SET COLO TO W
            ZREP=UPPER(ZREP)
            IF ZREP="O"
            	 loop
            else
                 close data
                 return
            ENDIF
            endif
         ENDdo
   *      SET FILT TO
         SET COLO TO /W
         ZREP=" "
         do WHILE .NOT. ZREP$"oO"
            @ 24,0 SAY '  Fin De Fichier   Taper (O)ui  ' get zrep
            READ
            @ 24,0
         ENDdo
         SET COLO TO W
store .f. to znum
enddo
SET FILT TO
         close data
	 return
         **
         ****
