
        @ L,04 GET LNUMART
        READ
        @ L,04 SAY LNUMART

        DO WHILE .NOT. CST$"MmDd" 
	@ L,73 GET CST
	READ
	@ L,73 SAY CST
        ENDO
	*CST=UPPER(CST)
         CLEART=LNUMART+CST
         SEEK CLEART
         IF EOF()
            SET COLO TO /W
            @24,0
            @ 24,30 SAY "ARTICLE N 'EXISTE PAS !!! "
            READ
            @24,0
            SET COLO TO W
            LOOP
         ENDIF  
          
	DO WHILE .NOT. LCODE$"EeSs"
	@ L,15 GET LCODE
	READ
	@ L,15 SAY LCODE
        ENDDO


	@ L,31 GET LQTE PICT '@z 999 999'
	READ
	@ L,31 SAY LQTE PICT '@z 999 999'
        
	IF LCODE = 'E'
	  LQTESTK = LQTESTK + LQTE
	ELSE
	   IF LQTESTK >= LQTE
	      LQTESTK=LQTESTK-LQTE
	   ELSE
	      SET COLO TO /W
              @24,0
	      @ 24,1 SAY "La Quantite en Stock est Inferieure a La Quantite Sortie ³QTE en Stock =        )"
	      @ 24,73 SAY LQTESTK
              READ
              @24,0
              SET COLO TO W
	      LOOP
	   ENDIF
	ENDIF

        DO WHILE .NOT. LNUMB #0
	@ L,47 GET LNUMB
	READ
	@ L,47 SAY LNUMB
        ENDDO
        LOOP
