   CLEAR
   CLEAR ALL
   SET SAFETY OFF
   SET SCOREBOARD OFF
   set procedure to bqfich
   do misjour 
   SET STATUS OFF
   SET DATE FRENCH
   set decimal to 5
   set bell off
   SET COLOR TO W/B
   PUBLIC HORLOGE,MDATE,MNATURE,MNUMCHEQU1,MNUMCHEQU2,MAGENCERECE
   PUBLIC MAGENCEPRES,MMONTANT,REP,MNUMCHEQUE,COL,L,AG
   HORLOGE="Tunis le "+CDOW(DATE())+" "+STR(DAY(DATE()),2,0)+" ";
+CMONTH(DATE())+" "+STR(YEAR(DATE()),4,0)+" "+SUBSTR(TIME(),1,2)+" hr "+SUBSTR(TIME(),4,2)+" min"
   MDATE=DATE()
   MENUS=0
DO WHILE MENUS<>5
   @ 0,12 SAY HORLOGE
   @ 3,23 SAY "COMPENSATION COMPTOIR DE TUNIS"
   @ 5,28 SAY "JOURNEE DU"
   @ 5,40 SAY MDATE
   @ 7,25 TO 19,55 DOUBLE
   @ 8,37 SAY "CHOIX"   
   @ 10,28 SAY "1 =COMPENSATION SUR PLACE"
   @ 12,28 SAY "2 =COMPENSATION DEPLACE"
   @ 14,28 SAY "3 =COPIE DISQUETTE"
   @ 16,28 SAY "4 =IMPRESSION"
   @ 18,28 SAY "5 =SORTIE          "
   @ 20,27 SAY "TAPEZ UN NUMERO DE 1 A 5 "
   @ 21,20 SAY "DONNEZ VOTRE CHOIX "
   @ 21,40 GET MENUS PICTURE "9" RANGE 1,5
   READ
DO CASE
CASE MENUS=1
   clear
   set procedure to bqfich
   do ducomp1 
   clear
   close database
CASE MENUS=2
   clear
   set procedure to bqfich1
   do ducomp1
   CLOSE DATABASE
CASE MENUS=3
   set procedure to bqfich
   CLEAR
   USE DUCOMP4
   ZAP
   APPEND FROM DUCOMP1
   APPEND FROM DUCOMP2
  * APPEND FROM DUCOMP3
   APPEND FROM DUCOMP5
   APPEND FROM DUCOMP6
  * APPEND FROM DUCOMP7
   DO COPIAGE
   CLOSE DATABASE
   USE DUCOMP
   COPY TO DUCOMP SDF
   COPY FILE c:\comp\DUCOMP.TXT TO c:\DUCOMP.TXT
   SET DEFAULT TO C:
CASE MENUS=4
   clear
   set procedure to bqfich
   do decharge 
   set procedure to
CASE MENUS=5
   EXIT
ENDCASE
   MENUS=0
*   CLEAR
ENDDO
   CLEAR
RETURN


