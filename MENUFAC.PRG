***gram.: menufac
set date fren
do while .T.
clear  
SET TALK OFF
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
set color to /w
@ 2,12 SAY "      T E N U E    D E S    M O U V E M E N T S       "
@ 6,5 SAY " E N T R E E S "
@ 6,44 SAY " A V O I R S "
@ 14,5 SAY " E D I T I O N "
@ 14,44 SAY "INFORMATION"
set color to w
*@ 8,9 SAY "[A].  Tenue des Bons d'achat"
*@ 9,9 SAY "[B].  Modification de Bons  "
*@ 10,9 SAY "[C].  Consultation des Bons"
*@ 11,9 SAY "[D].  Suppression  des Bons"
@ 8,47 SAY "[D].  Facturation          "
@ 9,47 SAY "[E].  Avoir                "
@ 10,47 SAY "[F].  Payement Des Factures"
@ 11,47 SAY "[G].  Avance Client        "
@ 16,9 SAY "[H].  Facture Impayees    "
@ 17,9 SAY "[I].  Releve Client        "
@ 18,9 SAY "[J].  Balance Client       "
@ 16,47 SAY "[K].  Guide d'utilisation"
@ 18,49 SAY "DATE           HEURE"
@ 19,47 SAY today
@ 19,63 SAY TIME()
@ 22,16 SAY "Û Entrez votre choix (A - K, ou X pour quitter) [ ] Û"
      i=0
      DO WHILE i=0
         i=INKEY()
         @ 19,63 SAY TIME()
         @ 22,65 SAY ""
         if upper(CHR(i))$"ABCDEFJX"
            EXIT
         ENDIF
         i=0
      ENDDO 

   DO CASE


      CASE CHR(i) $ "Xx"
	return

 *     CASE CHR(i) $ "Aa"
 *       DO MSMVTS
 *     CASE CHR(i) $ "Bb"
 *        DO MSMVTM
 *     CASE CHR(i) $ "Cc"
 *        DO MSMVTC
      CASE CHR(i) $ "Dd"
         DO FACT
      CASE CHR(i) $ "eE"
         DO AVOIR
      CASE CHR(i) $ "fF"
         DO PAYEM
      CASE CHR(i) $ "Jj"
         DO HELP3
   ENDCASE
ENDDO

close data
return
**
*
