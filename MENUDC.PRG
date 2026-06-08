   CLEAR
   CLEAR ALL
*   SET SAFETY OFF
*   SET SCOREBOARD OFF
*   SET STATUS OFF
   SET DATE FRENCH
   set decimal to 5
*   set procedure to procs
   ***********************************************
   do color with "X"
   clear
   set bell off
   PUBLIC HORLOGE,MDATE,MNATURE,MNUMCHEQU1,MNUMCHEQU2,MAGENCERECE,ddeb,dfin
   PUBLIC MAGENCEPRES,MMONTANT,REP,MNUMCHEQUE,COL,L,AG
   HORLOGE="Tunis le "+CDOW(DATE())+" "+STR(DAY(DATE()),2,0)+" ";
+CMONTH(DATE())+" "+STR(YEAR(DATE()),4,0)
   MDATE=DATE()
   MENUS=0
   ddeb= ctod('  /  /    ')
   dfin= ctod('  /  /    ')
   menus=0

DO WHILE MENUS<>5
   @ 1,02 SAY HORLOGE
   @ 3,23 SAY "MENU DROITS A LA CONSOMMATION 1%"
   @ 5,28 SAY "JOURNEE DU"
   @ 5,40 SAY MDATE
   @ 7,10 TO 19,70 DOUBLE
   @ 8,37 SAY "CHOIX"   
   @ 10,15 SAY "1 =CONSULTATION DES RETENUES SUR FACTURES"
   @ 12,15 SAY "2 =EDITION ETAT DES RETENUES CLIENT"
   @ 14,15 SAY "3 =MISE A JOUR ANNEE FACTURATION"
   @ 16,15 SAY "4 =CHIFFRE DAFFAIRE DC"
   @ 18,15 SAY "5 =SORTIE          "
   @ 20,15 SAY "TAPEZ UN NUMERO DE 1 A 5 "
   @ 21,15 SAY "DONNEZ VOTRE CHOIX "
   @ 21,40 GET MENUS PICTURE "9" RANGE 1,5
   READ
do case
CASE MENUS=1
@0,0    clear
   do menudcc
*   @ 1,02 SAY HORLOGE
*   @ 3,15 SAY "CONSULTATION DES RETENUES DC1% SUR FACTURES CLIENTS"
*   @ 4,1 TO 6,80
*   @ 5,5 say "Journ‚e d‚but :                 Journ‚e Fin :"
*   @ 5,22 say ddeb
*   @ 5,22 get ddeb
*   close database
    clear
case menus=5
   EXIT
ENDCASE
   MENUS=0
ENDDO


