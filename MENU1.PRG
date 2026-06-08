* D‚sindentation du programme par dBOUTILS III PLU****** menu1.prg  *****
set date fren
nomst='C. M. R.'
clear
do while .t.
SET TALK OFF
SET SAFETY OFF
SET Score  OFF
nomst='C. M. R.'

today=DATE()
***********************************************

set color to
clear
today=date()
set colo to g+/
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
set colo to b+/w+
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
set colo to gr+/r
@ 0,0 SAY  nomst
SET COLO TO W
set color to /w
@ 2,16 SAY "     G E S T I O N        D O S S I E R S         "
set colo to w+/r
@ 6,6 SAY " CONSULTATION"
@ 6,44 SAY " O F F R E    "
@ 14,6 SAY " COMMANDE    "
@ 14,44 SAY " INFORMATION  "
set color to w
@ 8,7 SAY "[A].  MAJ Consultation   "
@ 9,7 SAY "[B].  MAJ Rep.fournisseur"
@ 10,7 SAY "[C]. Consult. periodique"
@ 11,7 SAY "[D]. Consult.par dossier"
@ 8,45 SAY "[E]. MAJ Off. four. cli."
@ 9,45 SAY "[F]. MAJ Off. CMR Client"
@ 10,45 SAY "[G]. Consult. periodique"
@ 11,45 SAY "[H]. Consult.par dossier"
@ 16,7 SAY "[I].   Commande client  "
@ 17,7 SAY "[J].   M. A. J. commande "
@ 18,7 SAY "[K].   Consult. commande"
@ 16,45 SAY "[L].  F A C T U R A T I O N "
@ 17,45 SAY "[M].  Paiement commission   "
@ 18,45 SAY "[N].  Paiement sur facture  "
@ 19,45 SAY "[O].  S T A T I S T I Q U E "
set colo to gr+/
@ 20,7 say "[P]. Validations "
set color to /w
@ 22,14 SAY "Û Entrez votre choix (A - P, ou X pour quitter) [ ]Û"
set color to w

***********************************************
i=0
DO WHILE i=0
i=INKEY()
@ 22,63 SAY ""
IF UPPER(CHR(i))$"HABCDEFGIJKLMNOPX"
EXIT
ENDIF
i=0
ENDDO 

DO CASE


CASE CHR(i) $ "Xx"
return

CASE CHR(i) $ "Aa"
*         DO CONST
do habib2
CASE CHR(i) $ "Bb"
* DO REPFOU
do habib31
CASE CHR(i) $ "Cc"
DO CONSULTP 
CASE CHR(i) $ "Dd"
do consultd
CASE CHR(i) $ "Ee"
* DO OFFRE1 
do habib41
CASE CHR(i) $ "fF"
*             DO OFFRE2
do habib4
CASE CHR(i) $ "gG"
*             DO CONOFF
CASE CHR(i) $ "Hh"
*	do CONOFFDO
CASE CHR(i) $ "iI"
DO GESCOM
CASE CHR(i) $ "Jj"
DO majcom
CASE CHR(i) $ "Kk"
DO conscom
CASE CHR(i) $ "Pp"
set color to /w
@ 22,14 SAY "Û                                    Votre Choix[ ]Û"
set colo to b+/w
@22,15 say "[1]Consultatø [2]Offre [3]Commande" 
set colo to r+/w
@22,15 say "[ ]"
@22,29 say "[ ]"
@22,38 say "[ ]"
set colo to bg+*/w
@22,16 say "1"
@22,30 say "2"
@22,39 say "3"
set colo to w
do whil .t.
set cons off
wait to op
set cons on
if op="1" 
do valcon
exit
else
if op="2" 
do valof
exit
else
if op="3"
do valcom
exit
else
loop
endif
endif
endif
enddo
ENDCASE
ENDDO
CLOS DATA
return
****
**


