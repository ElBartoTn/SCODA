****** menustc.prg  *****
set date fren
clear
do while .t.
SET TALK OFF
SET SAFETY OFF
SET Score  OFF
nomst='S. T. P. C. M. (Sfax)'

today=DATE()
***********************************************


clear
today=date()
@ 1,9 TO 3,69
@ 4,1 TO 23,77 DOUBLE
@ 6,3 TO 12,37
@ 5,4 TO 7,20 DOUBLE
@ 6,5 SAY SPACE(15)
@ 6,41 TO 12,75
@ 5,42 TO 7,59 DOUBLE
@ 6,43 SAY SPACE(16)
@ 14,3 TO 21,37
@ 13,4 TO 15,20 DOUBLE
@ 14,5 SAY SPACE(15)
@ 14,41 TO 21,75
@ 13,42 TO 15,59 DOUBLE
@ 14,43 SAY SPACE(16)

@ 5,2 SAY CHR(176)+CHR(176)
@ 6,2 SAY CHR(176)
@ 7,2 SAY CHR(176)
@ 8,2 SAY CHR(176)
@ 9,2 SAY CHR(176)
@ 10,2 SAY CHR(176)
@ 11,2 SAY CHR(176)
@ 12,2 SAY CHR(176)
@ 13,2 SAY CHR(176)+CHR(176)
@ 14,2 SAY CHR(176)
@ 15,2 SAY CHR(176)
@ 16,2 SAY CHR(176)
@ 17,2 SAY CHR(176)
@ 18,2 SAY CHR(176)
@ 19,2 SAY CHR(176)
@ 20,2 SAY CHR(176)
@ 21,2 SAY CHR(176)
@ 22,2 SAY REPLICATE(CHR(176),75)
@ 21,76 SAY CHR(176)
@ 20,76 SAY CHR(176)
@ 19,76 SAY CHR(176)
@ 18,76 SAY CHR(176)
@ 17,76 SAY CHR(176)
@ 16,76 SAY CHR(176)
@ 15,76 SAY CHR(176)
@ 14,76 SAY CHR(176)
@ 13,60 SAY REPLICATE(CHR(176),17)
@ 12,76 SAY CHR(176)
@ 11,76 SAY CHR(176)
@ 10,76 SAY CHR(176)
@ 9,76 SAY CHR(176)
@ 8,76 SAY CHR(176)
@ 7,76 SAY CHR(176)
@ 6,76 SAY CHR(176)
@ 5,60 SAY REPLICATE(CHR(176),17)
@ 5,21 SAY REPLICATE(CHR(176),21)
@ 6,38 SAY REPLICATE(CHR(176),3)
@ 7,38 SAY REPLICATE(CHR(176),3)
@ 8,38 SAY REPLICATE(CHR(176),3)
@ 9,38 SAY REPLICATE(CHR(176),3)
@ 10,38 SAY REPLICATE(CHR(176),3)
@ 11,38 SAY REPLICATE(CHR(176),3)
@ 12,38 SAY REPLICATE(CHR(176),3)
@ 13,21 SAY REPLICATE(CHR(176),21)
@ 14,38 SAY REPLICATE(CHR(176),3)
@ 15,38 SAY REPLICATE(CHR(176),3)
@ 16,38 SAY REPLICATE(CHR(176),3)
@ 17,38 SAY REPLICATE(CHR(176),3)
@ 18,38 SAY REPLICATE(CHR(176),3)
@ 19,38 SAY REPLICATE(CHR(176),3)
@ 20,38 SAY REPLICATE(CHR(176),3)
@ 21,38 SAY REPLICATE(CHR(176),3)
set colo to gr/r
@ 0,0 SAY  nomst
SET COLO TO W
set color to /w
@ 2,16 SAY "     G E S T I O N     C O M M E R C I A L E      "
@ 6,6 SAY "   TENUE     "
@ 6,44 SAY " MOUVEMENTS   "
@ 14,6 SAY " DIVERS      "
@ 14,44 SAY " INFORMATION  "
set color to w
@ 8,7 SAY "[A].   Des articles      "
@ 9,7 SAY "       Des fiches clients"
@ 10,7 SAY "       Des fiches fournis"
@ 11,7 SAY "[I].   Demande de prix   "
@ 8,45 SAY "[B].  Bons d'appros        "
@ 9,45 SAY "      Bons de Livraisons "
@ 10,45 SAY "     Factures              "
@ 11,45 SAY "     Avoirs           "
@ 16,7 SAY "[C].   Editions ...     "
@ 17,7 SAY "       Consultations ...    "
* 18,7 SAY "[F].   Indexsation  fichiers"
* 19,7 SAY "[G].   Modif. No de Facture"
@ 20,7 SAY "[J].   Cumul des T.V.A"
@ 16,45 SAY "[D]. Sauvegarde & Archives ."
@ 17,45 SAY "[E].   Guide d'utilisation"
@ 18,49 SAY "Date           Heure"
@ 19,47 SAY today
@ 19,63 SAY TIME()
set color to /w
@ 22,14 SAY "Û Entrez votre choix (A - J, ou X pour quitter) [ ]Û"
set color to w

***********************************************
      i=0
      DO WHILE i=0
         i=INKEY()
         @ 19,63 SAY TIME()
         @ 22,63 SAY ""
         IF UPPER(CHR(i))$"ABCDEFGIJX"
            EXIT
         ENDIF
         i=0
      ENDDO

   DO CASE


      CASE CHR(i) $ "Xx"
	return

      CASE CHR(i) $ "Aa"
         DO stc01

      CASE CHR(i) $ "Bb"
         DO stc03

      CASE CHR(i) $ "Cc"
             DO stc02
      CASE CHR(i) $ "Dd"
        CLEAR
	r=" "
	@ 5,10 to 15,60 double
        @ 7,15 SAY "PHASE DE SAUVEGARDDE          "
        @ 9,15 SAY "MONTER LA DISQUETTE No 1 DU JOUR :"
        @ 9,50 SAY date()
        @ 11,15 SAY "SI VOUS ETES PRET TAPER  (O/N)  : " get r
	read
	if upper(r) = "O"
        RUN BACKUP *.DBF A:
        @ 22,10 say "SAUVEGARDE TERMINEE TAPER UNE TOUCHE POUR REVENIR AU MENU" get r
	read
        endif

      CASE CHR(i) $ "Ee"
             DO HELP1
 *    CASE CHR(i) $ "fF"
 *           DO etlntx
 *    CASE CHR(i) $ "fF"
 *           DO FACT
 *    CASE CHR(i) $ "gG"
 *           DO REEDF
 *    CASE CHR(i) $ "gG"
 *           DO fichier
      CASE CHR(i) $ "iI"
             DO msw
      CASE CHR(i) $ "Jj"
CLEAR
rp=space(1)
        SET COLO TO /W
        @1,0
        @24,0
	@ 1,0 SAY "       CUMULES     DES   T.V.A.   &   FACTURE  SANS T.V.A. "
        SET COLO TO W
	set colo to gr/r
        @0,0
        @0,0 SAY nomst
        @0,63 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
	@ 10,20 SAY 'Ecran Imprimante (E/I) '
	@ 10,45 get rp
	read
	@ 10,45 say rp
	if upper(rp) # 'E' .and. upper(rp) # 'I'
	loop
	endif
	if upper(rp) = 'I'
		do edtotva
	else
	         DO totva
	ENDIF

   ENDCASE
ENDDO
CLOS DATA
return
****
**


