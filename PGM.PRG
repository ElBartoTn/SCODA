CLEAR ALL
SET DELIMITER TO '<>'
SET DATE FRENCH
SET ESCAPE ON
SET DELETED ON
ANE=YEAR(DATE())
ANC=SUBSTR(STR(ANE,4),3,2)
AN=val(anc)
voi=space(11)
rep=space(11)
set talk off
store "C:\AN"+ANC to REP
SET PATH TO &REP
SET DEFAULT TO &REP
public VOI,REP,AN,ANC
***********
IF .NOT.FILE("BCOM.NTX")
DO INDEX
ELSE
SELECT A
USE BCOM INDEX BCOM
SELECT B
USE FOURNIS INDEX FOURNIS,NOMFO
SELECT C
USE ARTICLE INDEX ARTICLE,NOMART
SELECT D
USE ARTCOM INDEX ARTCOM,NARTCO
ENDIF
***************************
SET PROCEDURE TO PROCS
SET MESSAGE TO 24
OP=1
DO WHILE (op !=0)
DO COLOR WITH "F"
CLEAR
@ 3,1 to 23,79 double
@ 8,4 say  "             CLUB MEDITERRANEE"
@ 10,4 SAY "SYSTEME FOURNISSEURS - ARTICLES - BON DE COMMANDE"
@ 12,4 SAY "            SERVICE ACHATS TUNIS"
@ 15,21 SAY DATE()
@ 2,54 to 19,78 double
@ 3,55 say  "                       "
M1="Gestion des Articles"
m2="Gestion des fournisseurs, Chiffre d'affaire fournisseur"
m3="Gestion des bons de commande"
m4="Recherche sur les articles commandes"
m5="Montant des achats par village, Evolution des achats"
m6="Sauvegarde, Indexation, Preparation d'une nouvelle saison"
@ 7,60  PROMPT " ARTICLES " MESSAGE  M1
@ 8,59  PROMPT " FOURNISSEUR "  MESSAGE M2
@ 9,57  PROMPT " BON DE COMMANDE "  MESSAGE M3
@ 10,60 PROMPT " RECHERCHE "        MESSAGE M4
@ 11,56 PROMPT " MONTANT DES ACHATS " MESSAGE M5
@ 12,59 PROMPT " UTILITAIRE " MESSAGE M6
@ 13,58 PROMPT " RETOUR AU DOS "
MENU TO OP
DO CASE
   CASE OP =1
     DO GEST_ART
   CASE OP =2
     DO FOURNIS
   CASE OP =3
     DO MENU_COM
   CASE OP =4
     DO RECHER.PRG
   CASE OP =5
     DO ACHAT.PRG
   CASE OP =6
     CLEAR
     DO MAINT.PRG
   case op =7
     clear
     CLOSE DATABASES
     quit
   ENDCASE
ENDDO
CLEAR
RETURN
******************************