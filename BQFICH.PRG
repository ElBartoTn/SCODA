PROCEDURE TABLEAU3
   @ L,0 SAY "NU"
   @ L,3 SAY CHR(179)
   @ L,4 SAY "NAT"
   @ L,7 SAY CHR(179)
   @ L,8 SAY "BQ PRES"
   @ L,14 SAY CHR(179)
   @ L,15 SAY "BQ TIRE"
   @ L,22 SAY CHR(179)
   @ L,24 SAY "A B R"
   @ L,31 SAY CHR(179)
   @ L,32 SAY "NB REMIS"
   @ L,40 SAY CHR(179)
   @ L,41 SAY "MONTANT REMIS"
   @ L,55 SAY CHR(179)
   @ L,56 SAY "NB RENDUS"
   @ L,65 SAY CHR(179)
   @ L,66 SAY "MONTANT RENDUS" 
RETURN
****************************************
PROCEDURE SAISIE
   CLEAR
   MMENUS=0
DO WHILE MMENUS<>3
   @ 0,12 SAY HORLOGE
   @ 5,23 SAY "COMPENSATION COMPTOIR DE TUNIS"
   @ 8,28 SAY "JOURNEE DU"
   @ 8,40 SAY MDATE
   @ 9,19 TO 17,60 DOUBLE
   @ 10,32 SAY "CHOIX"
   @ 12,21 SAY "1 =SAISIE CHEQUES SUR PLACE "
   @ 14,21 SAY "2 =SAISIE EFFETS SUR PLACE  "
   @ 16,21 SAY "3 =SORTIE         "
   @ 18,27 SAY "TAPEZ UN NUMERO DE 1 A 3 "
   @ 19,20 SAY "DONNEZ VOTRE CHOIX " ;
   GET MMENUS PICTURE "9" RANGE 1,3
   READ
DO CASE
CASE MMENUS=1
   MNATURE="TABLEAU DE SAISIE DES CHEQUES SUR PLACE"
   CLEAR
   USE DUCOMP1
   DO COSAISIE 
   MMENUS=0
   CLEAR
   CLOSE DATABASE
CASE MMENUS=2
   MNATURE="TABLEAU DE SAISIE DES EFFETS SUR PLACE"
   CLEAR
   USE DUCOMP2
   DO COSAISIE 
   MMENUS=0
   CLEAR
   CLOSE DATABASE
CASE MMENUS=3
   CLEAR 
   MMENUS=0
   EXIT
ENDCASE
ENDDO
   RETURN
***************************************
PROCEDURE CONSULTA
   CLEAR
   WMENUS=0
DO WHILE WMENUS<>3
   @ 0,12 SAY HORLOGE
   @ 5,23 SAY "COMPENSATION COMPTOIR DE TUNIS"
   @ 8,28 SAY "JOURNEE DU"
   @ 8,40 SAY MDATE
   @ 9,19 TO 17,60 DOUBLE
   @ 10,32 SAY "CHOIX"
   @ 12,21 SAY "1 =CONSULTATION CHEQUES SUR PLACE"
   @ 14,21 SAY "2 =CONSULTATION EFFETS SUR PLACE"
   @ 16,21 SAY "3 =SORTIE         "
   @ 18,27 SAY "TAPEZ UN NUMERO DE 1 A 3 "
   @ 19,20 SAY "DONNEZ VOTRE CHOIX "
   @ 19,40 GET WMENUS PICTURE "9" RANGE 1,3
   READ
DO CASE
CASE WMENUS=1
   MNATURE="TABLEAU DE CONSULTATION DES CHEQUES SUR PLACE"
   CLEAR
   USE DUCOMP1
   DO COCONSUL
   CLEAR
   CLOSE DATABASE
CASE WMENUS=2
   MNATURE="TABLEAU DE CONSULTATION DES EFFETS SUR PLACE"
   CLEAR
   USE DUCOMP2
   DO COCONSUL
   CLEAR
   CLOSE DATABASE
CASE WMENUS=3
   CLEAR 
   EXIT
ENDCASE
ENDDO
   RETURN
***************************************
PROCEDURE MODIFICA
   CLEAR
   XMENUS=0
DO WHILE XMENUS<>3
   @ 0,12 SAY HORLOGE
   @ 5,23 SAY "COMPENSATION COMPTOIR DE TUNIS"
   @ 8,28 SAY "JOURNEE DU"
   @ 8,40 SAY MDATE
   @ 9,19 TO 17,60 DOUBLE
   @ 10,32 SAY "CHOIX"
   @ 12,21 SAY "1 =MODIFICATION CHEQUES SUR PLACE"
   @ 14,21 SAY "2 =MODIFICATION EFFETS SUR PLACE"
   @ 16,21 SAY "3 =SORTIE         "
   @ 18,27 SAY "TAPEZ UN NUMERO DE 1 A 3 "
   @ 19,20 SAY "DONNEZ VOTRE CHOIX "
   @ 19,40 GET XMENUS PICTURE "9" RANGE 1,3
   READ
DO CASE
CASE XMENUS=1
   MNATURE="TABLEAU DE MODIFICATION DES CHEQUES SUR PLACE"
   CLEAR
   USE DUCOMP1
   DO COMODIFI
   CLEAR
   CLOSE DATABASE
CASE XMENUS=2
   MNATURE="TABLEAU DE MODIFICATION DES EFFETS SUR PLACE"
   CLEAR
   USE DUCOMP2
   DO COMODIFI
   CLEAR
   CLOSE DATABASE
CASE XMENUS=3
   CLEAR 
   EXIT
ENDCASE
ENDDO
   RETURN
***************************************
PROCEDURE EDITION
   CLEAR
   ZMENUS=0
DO WHILE ZMENUS<>4
   @ 0,12 SAY HORLOGE
   @ 5,23 SAY "COMPENSATION COMPTOIR DE TUNIS"
   @ 8,28 SAY "JOURNEE DU"
   @ 8,40 SAY MDATE
   @ 9,19 TO 17,60 DOUBLE
   @ 10,32 SAY "CHOIX"
   @ 12,21 SAY "1 =IMPRESSION CHEQUES SUR PLACE"
   @ 14,21 SAY "2 =IMPRESSION EFFETS SUR PLACE"
   @ 16,21 SAY "3 =SORTIE         "
   @ 18,27 SAY "TAPEZ UN NUMERO DE 1 A 3 "
   @ 19,20 SAY "DONNEZ VOTRE CHOIX "
   @ 19,40 GET ZMENUS PICTURE "9" RANGE 1,3
   READ
DO CASE
CASE ZMENUS=1
   MNATURE="TABLEAU D'IMPRESSION DES CHEQUES SUR PLACE"
   CLEAR
   USE DUCOMP1
   DO COIMPRES
   CLEAR
   CLOSE DATABASE
CASE ZMENUS=2
   MNATURE="TABLEAU D'IMPRESSION DES EFFETS SUR PLACE"
   CLEAR
   USE DUCOMP2
   DO COIMPRES
   CLEAR
   CLOSE DATABASE
CASE ZMENUS=3
   CLEAR 
   EXIT
ENDCASE
ENDDO
   RETURN
***************************************
PROCEDURE COSAISIE
   CLEAR
   @ 0,12 SAY HORLOGE
   COL=(80-LEN(MNATURE))/2
   @ 2,COL SAY MNATURE
   L=4 
DO TABLEAU3   
   L=L+1
   N=1
**** DO WHILE N<24
DO WHILE N<25
   @ L,0 SAY LTRIM(TRIM(STR(RECNO())))
   @ L,3 SAY CHR(179)
   @ L,4 SAY NAT_ENR
   @ L,7 SAY CHR(179)
   @ L,11 SAY BQ_PRESENT
   @ L,14 SAY CHR(179)
   @ L,18 SAY BQ_RECEPTR
   @ L,22 SAY CHR(179)
   @ L,23 SAY BANQUE
   @ L,31 SAY CHR(179)
   @ L,35 SAY "       "
   @ L,40 SAY CHR(179)
   @ L,41 SAY "              "
   @ L,55 SAY CHR(179)
   @ L,59 SAY "    "
   @ L,65 SAY CHR(179)
   @ L,66 SAY "              " 
   MNB_REMIS=0
   @ L,35 GET MNB_REMIS PICTURE "####"
   @ L,40 SAY CHR(179)
   MMONT_REMIS=0
   @ L,41 GET MMONT_REMIS PICTURE "##,###,###,###"
   @ L,55 SAY CHR(179)
   MNB_RENDUS=0
   @ L,59 GET MNB_RENDUS PICTURE "####"
   @ L,65 SAY CHR(179)
   MMONT_RENDU=0
   @ L,66 GET MMONT_RENDU PICTURE "##,###,###,###"
   READ
   REPLACE NB_REMIS WITH MNB_REMIS
   REPLACE MONT_REMIS WITH MMONT_REMIS
   REPLACE NB_RENDUS WITH MNB_RENDUS
   REPLACE MONT_RENDU WITH MMONT_RENDU
SKIP
N=N+1
ENDDO
   N=1
   MNB_REMIS=0
   MMONT_REMIS=0
   MNB_RENDUS=0
   MMONT_RENDU=0
   GO TOP
***DO WHILE N<24
DO WHILE N<25
   MNB_REMIS=MNB_REMIS+NB_REMIS
   MMONT_REMIS=MMONT_REMIS+MONT_REMIS
   MNB_RENDUS=MNB_RENDUS+NB_RENDUS
   MMONT_RENDU=MMONT_RENDU+MONT_RENDU
   SKIP
   N=N+1
ENDDO
GO 25
   REPLACE NB_REMIS WITH MNB_REMIS
   REPLACE MONT_REMIS WITH MMONT_REMIS
   REPLACE NB_RENDUS WITH MNB_RENDUS
   REPLACE MONT_RENDU WITH MMONT_RENDU
   CLEAR
RETURN
****************************************
PROCEDURE COMODIFI
   CLEAR
   @ 0,12 SAY HORLOGE
   COL=(80-LEN(MNATURE))/2
   @ 2,COL SAY MNATURE
   NB=0
   @ 10,5 SAY "TAPER LE Nø DE L'ENREGISTREMENT A MODIFIER"
   @ 10,50 GET NB PICTURE "##" RANGE 1,24
   READ
   CLEAR
   L=4 
   DO TABLEAU3   
   L=L+1
GO NB
   @ L,0 SAY LTRIM(TRIM(STR(RECNO())))
   @ L,3 SAY CHR(179)
   @ L,4 SAY NAT_ENR
   @ L,7 SAY CHR(179)
   @ L,11 SAY BQ_PRESENT
   @ L,14 SAY CHR(179)
   @ L,18 SAY BQ_RECEPTR
   @ L,22 SAY CHR(179)
   @ L,23 SAY BANQUE
   @ L,31 SAY CHR(179)
   @ L,35 SAY NB_REMIS PICTURE "####"
   @ L,35 GET NB_REMIS PICTURE "####"
   @ L,40 SAY CHR(179)
   @ L,41 SAY MONT_REMIS PICTURE "##,###,###,###"
   @ L,41 GET MONT_REMIS PICTURE "##,###,###,###"
   @ L,55 SAY CHR(179)
   @ L,59 SAY NB_RENDUS PICTURE "####"
   @ L,59 GET NB_RENDUS PICTURE "####"
   @ L,65 SAY CHR(179)
   @ L,66 SAY MONT_RENDU PICTURE "##,###,###,###"
   @ L,66 GET MONT_RENDU PICTURE "##,###,###,###"
   READ
   REPLACE NB_REMIS WITH NB_REMIS
   REPLACE MONT_REMIS WITH MONT_REMIS
   REPLACE NB_RENDUS WITH NB_RENDUS
   REPLACE MONT_RENDU WITH MONT_RENDU
   N=1
   MNB_REMIS=0
   MMONT_REMIS=0
   MNB_RENDUS=0
   MMONT_RENDU=0
   GO TOP
****DO WHILE N<24
DO WHILE N<25
   MNB_REMIS=MNB_REMIS+NB_REMIS
   MMONT_REMIS=MMONT_REMIS+MONT_REMIS
   MNB_RENDUS=MNB_RENDUS+NB_RENDUS
   MMONT_RENDU=MMONT_RENDU+MONT_RENDU
   SKIP
   N=N+1
ENDDO
GO 25
   REPLACE NB_REMIS WITH MNB_REMIS
   REPLACE MONT_REMIS WITH MMONT_REMIS
   REPLACE NB_RENDUS WITH MNB_RENDUS
   REPLACE MONT_RENDU WITH MMONT_RENDU
   CLEAR
RETURN
*****************************************
PROCEDURE COCONSUL
   CLEAR
   L=0 
DO TABLEAU3   
   L=L+1
   N=1
DO WHILE .NOT. EOF()
   IF L<25 
   @ L,0 SAY LTRIM(TRIM(STR(RECNO())))
   @ L,3 SAY CHR(179)
   @ L,4 SAY NAT_ENR
   @ L,7 SAY CHR(179)
   @ L,11 SAY BQ_PRESENT
   @ L,14 SAY CHR(179)
   @ L,18 SAY BQ_RECEPTR
   @ L,22 SAY CHR(179)
   @ L,23 SAY BANQUE
   @ L,31 SAY CHR(179)
   @ L,35 SAY NB_REMIS PICTURE "####"
   @ L,40 SAY CHR(179)
   @ L,41 SAY MONT_REMIS PICTURE "##,###,###,###"
   @ L,55 SAY CHR(179)
   @ L,59 SAY NB_RENDUS PICTURE "####"
   @ L,65 SAY CHR(179)
   @ L,66 SAY MONT_RENDU PICTURE "##,###,###,###"
   ENDIF
SKIP
L=L+1
ENDDO
   WAIT
   CLEAR
RETURN
****************************************
PROCEDURE COIMPRES
   CLEAR
do imprim
IF UPPER(REP)="Q" 
   RETURN
endif
   HOR="TUNIS LE  "+DTOC(MDATE)
   COL=(80-LEN(HOR))/2
   @ 6,COL SAY HOR
   COL=(80-LEN(MNATURE))/2
   @ 8,COL SAY MNATURE
   L=10
DO TABLEAU3   
   L=L+1
DO WHILE .NOT. EOF()
   @ L,0 SAY LTRIM(TRIM(STR(RECNO())))
   @ L,3 SAY CHR(179)
   @ L,4 SAY NAT_ENR
   @ L,7 SAY CHR(179)
   @ L,11 SAY BQ_PRESENT
   @ L,14 SAY CHR(179)
   @ L,18 SAY BQ_RECEPTR
   @ L,22 SAY CHR(179)
   @ L,23 SAY BANQUE
   @ L,31 SAY CHR(179)
   @ L,35 SAY NB_REMIS PICTURE "####"
   @ L,40 SAY CHR(179)
   @ L,41 SAY MONT_REMIS PICTURE "##,###,###,###"
   @ L,55 SAY CHR(179)
   @ L,59 SAY NB_RENDUS PICTURE "####"
   @ L,65 SAY CHR(179)
   @ L,66 SAY MONT_RENDU PICTURE "##,###,###,###"
SKIP
L=L+1
ENDDO
   eject
   SET PRINT OFF
   SET DEVICE TO SCREEN
RETURN
*******************
PROCEDURE IMPRIM
DO WHILE .T.
   REP=SPACE(1)
   SET PRINT OFF
   SET DEVICE TO SCREEN
   CLEAR
   @ 0,10 SAY HORLOGE
   SET COLOR TO /R
   @ 10,24 SAY "VERIFIEZ VOTRE IMPRIMANTE"
   @ 12,16 SAY "TAPEZ  (C) POUR CONTINUER  (Q) POUR QUITTER"
   SET COLOR TO B
   SET CONSOLE OFF
   SET INTENSITY OFF
   @ 14,1 GET REP PICTURE "!"
   READ
   SET INTENSITY ON
   SET COLOR TO W/B
   SET CONSOLE ON
IF UPPER(REP)="C" .OR. UPPER(REP)="Q" 
   EXIT
ENDIF
ENDDO
   CLEAR
IF UPPER(REP)="Q" 
   RETURN
ELSE
   SET PRINT ON
   SET DEVICE TO PRINTER
ENDIF
RETURN  
***************************
PROCEDURE COPIAGE
   CLEAR
   SELECT A
   USE DUCOMP4
   SELECT B
   USE DUCOMP
   N=1
DO WHILE N<97
   SELECT A
   GO N
   MNB_REMIS=LTRIM(TRIM(STR(NB_REMIS)))
   Z="0000"
   Z=SUBSTR(Z,1,(LEN(Z)-LEN(MNB_REMIS)))
   MNB_REMIS=Z+MNB_REMIS

   MMONT_REMIS=LTRIM(TRIM(STR(MONT_REMIS,13)))
   Z="0000000000000"
   Z=SUBSTR(Z,1,(LEN(Z)-LEN(MMONT_REMIS)))
   MMONT_REMIS=Z+MMONT_REMIS

   MNB_RENDUS=LTRIM(TRIM(STR(NB_RENDUS)))
   Z="0000"
   Z=SUBSTR(Z,1,(LEN(Z)-LEN(MNB_RENDUS)))
   MNB_RENDUS=Z+MNB_RENDUS

   MMONT_RENDUS=LTRIM(TRIM(STR(MONT_RENDUS)))
   Z="0000000000000"
   Z=SUBSTR(Z,1,(LEN(Z)-LEN(MMONT_RENDUS)))
   MMONT_RENDUS=Z+MMONT_RENDUS
   SELECT B
   GO N
   REPLACE NB_REMIS WITH MNB_REMIS
   REPLACE MONT_REMIS WITH MMONT_REMIS
   REPLACE NB_RENDUS WITH MNB_RENDUS
   REPLACE MONT_RENDU WITH MMONT_RENDU
   N=N+1
ENDDO
RETURN
********************************
procedure effac
DO WHILE .not. eof()
   REPLACE NB_REMIS WITH 0
   REPLACE MONT_REMIS WITH 0
   REPLACE NB_RENDUS WITH 0
   REPLACE MONT_RENDU WITH 0
SKIP
ENDDO
return
*********************************
procedure misjour
     RESTORE FROM comp ADDITIVE
   IF MCODE2=DATE()
     RETURN
   ENDIF      
    USE DUCOMP1
   do effac
   USE DUCOMP2
   do effac
   USE DUCOMP5
   do effac
   USE DUCOMP6
   do effac
   USE DUCOMP8
   do effac
   USE DUCOMP9
   do effac
   MCODE2=DATE()
   SAVE TO comp ALL LIKE MCODE2
     RETURN
*****************************************
procedure decharge
   do SAISIE1
   do IMPRIM
IF UPPER(REP)="Q" 
   set print off
   set device to screen
   return
ENDIF
do verif
*use ducomp4
   use ducomp1
   copy to temp
   use temp
   append from ducomp8
*  append from ducomp3
   append from ducomp5
   append from ducomp9
*  append from ducomp7
   use temp
sort on bq_receptr,nat_enr to temp1
use temp1
delete all for nat_enr="91" or nat_enr="92" or nat_enr="93" or nat_enr="95" or nat_enr="96" or nat_enr="97" 
pack
index on bq_receptr to bq_receptr
bq="00"
seek bq
if found()
 banque="BANQUE CENTRALE DE TUNISIE"
 do etat
endif 
bq="01"
seek bq
if found()
   banque="ARAB TUNISIAN BANK"
 do etat
endif 
bq="02"
seek bq
if found()
 banque="BANQUE FRANCO-TUNISIENNE"
 do etat
endif 
bq="03"
seek bq
if found()
   banque="BANQUE NATIONALE AGRICOLE"
 do etat
endif 
bq="04"
seek bq
if found()
   banque="BANQUE DU SUD"
 do etat
endif 
bq="05"
seek bq
if found()
   banque="BANQUE DE TUNISIE"
 do etat
endif 
bq="07"
seek bq
if found()
   banque="AMEN BANK"
 do etat
endif 
bq="08"
seek bq
if found()
   banque="BANQUE INTERNATIONALE ARABE DE TUNISIE"
 do etat
endif 
bq="10"
seek bq
if found()
   banque="SOCIETE TUNISIENNE DE BANQUE"
 do etat
endif 
bq="11"
seek bq
if found()
   banque="UNION BANCAIRE POUR LE COMMERCE ET L'INDUSTRIE"
 do etat
endif 
bq="14"
seek bq
if found()
   banque="BANQUE DE L'HABITAT"
 do etat
endif 
bq="16"
seek bq
if found()
   banque="C B N K"
 do etat
endif 
bq="17"
seek bq
if found()
   banque="CENTRE DES CHEQUES POSTAUX"
 do etat
endif 
bq="20"
seek bq
if found()
   banque="BANQUE TUNISO-KOWEITIENNE DE DEVELOPPEMENT"
 do etat
endif 
bq="21"
seek bq
if found()
   banque="S T U S I D"
 do etat
endif 
bq="23"
seek bq
if found()
   banque="B T Q I"
 do etat
endif
bq="24"
seek bq
if found()
   banque="B T E"
 do etat
endif 

bq="26"
seek bq
if found()
   banque="B T L"
 do etat
endif 
bq="27"
seek bq
if found()
   banque="B T S"
 do etat
endif 
bq="28"
seek bq
if found()
   banque="A B C"
 do etat
endif 
bq="32"
seek bq
if found()
   banque="B E S T BANK"
 do etat
endif 
bq="33"
seek bq
if found()
   banque="N A I B"
 do etat
endif 
bq="73"
seek bq
if found()
   banque="T I B"
 do etat
endif 
set print off
set device to screen

return
*******************
procedure etat
     z="BORDEREAU DE REMISE"
 	 col=(80-len(z))/2
  	 @ 1,col say z
     @ 2,col say "==================="
     l=5
     @ l,3 say "UNION INTERNATIONALE DE BANQUES"
     @ l,50 say "TUNIS LE "
     @ l,60 say date()
     l=l+1
     @ l,2 say "DIRECTION CENTRALE DE LA TRESORERIE"
     l=l+1
     @ l,5 say "S/D DES TRAITEMENTS"
     l=l+2
     Z=banque
 	 col=(80-len(z))/2
  	 @ l,col say z
  	 l=l+1
  	 @ l,col say REPLICATE('=',len(z))
     l=l+2
     @ l,18 say "VALEURS REMISES"
     @ l,48 say "VALEURS RENDUES"
     l=l+2
do while bq_receptr=bq
  do case
   case nat_enr="01"
     nat="CHEQUES PLACE"
   case nat_enr="02"
     nat="EFFETS PLACE"
   case nat_enr="05"
     nat="CHEQUES H.PLACE"
   case nat_enr="06"
     nat="EFFETS H.PLACE"
  endcase   
     @ l,3 say nat
	 @ l,21 say mont_remis picture "##,###,###,###"
	 @ l,48 say mont_rendu picture "##,###,###,###"
	 l=l+2
	 skip
enddo
     l=l+5
     @ l,4 say "POUR LA BONNE REGLE  ET COMME PREVU PAR L'ART 30"
     l=l+1
     @ l,3 say "DE LA CIRC BCT Nø 85/21 DU 15/05/85 , PRIERE NOUS"
     l=l+1
     @ l,3 say "EN ACCUSER RECEPTION SUR LE DOUBLE DE LA PRESENTE"
     l=l+2
     @ l,40 say "CACHET ET SIGNATURE"
  	 @ 48,0 say " "
	 return
****************
procedure verif
   use ducomp1
   copy to temp
   use temp
   append from ducomp2
*  append from ducomp3
   append from ducomp5
   append from ducomp6
 *append from ducomp7
   use temp
*   do ximprime
     l=3
     @ l,3 say "UNION INTERNATIONALE DE BANQUES"
     @ l,50 say "TUNIS LE "
     @ l,60 say date()
     l=l+1
     @ l,2 say "DIRECTION CENTRALE DE LA TRESORERIE"
     l=l+1
     @ l,5 say "S/D DES TRAITEMENTS"
     l=l+2
   
*   @ L,0 SAY "NU"
*   @ L,3 SAY CHR(179)
   @ L,4 SAY "NAT"
   @ L,7 SAY CHR(179)
   @ L,8 SAY "BQ PRES"
   @ L,14 SAY CHR(179)
   @ L,15 SAY "BQ TIRE"
   @ L,22 SAY CHR(179)
   @ L,24 SAY "A B R"
   @ L,31 SAY CHR(179)
   @ L,32 SAY "NB REMIS"
   @ L,40 SAY CHR(179)
   @ L,41 SAY "MONTANT REMIS"
   @ L,55 SAY CHR(179)
   @ L,56 SAY "NB RENDUS"
   @ L,65 SAY CHR(179)
   @ L,66 SAY "MONTANT RENDUS" 
   L=L+1
 *  @ L,3 SAY CHR(179)
   @ L,7 SAY CHR(179)
   @ L,14 SAY CHR(179)
   @ L,22 SAY CHR(179)
   @ L,31 SAY CHR(179)
   @ L,40 SAY CHR(179)
   @ L,55 SAY CHR(179)
   @ L,65 SAY CHR(179)
   L=L+1
DO WHILE .NOT. EOF()
  * @ L,0 SAY LTRIM(TRIM(STR(RECNO())))
  * @ L,3 SAY CHR(179)
   @ L,4 SAY NAT_ENR
   @ L,7 SAY CHR(179)
   @ L,11 SAY BQ_PRESENT
   @ L,14 SAY CHR(179)
   @ L,18 SAY BQ_RECEPTR
   @ L,22 SAY CHR(179)
   @ L,23 SAY BANQUE
   @ L,31 SAY CHR(179)
   @ L,35 SAY NB_REMIS PICTURE "####"
   @ L,40 SAY CHR(179)
   @ L,41 SAY MONT_REMIS PICTURE "##,###,###,###"
   @ L,55 SAY CHR(179)
   @ L,59 SAY NB_RENDUS PICTURE "####"
   @ L,65 SAY CHR(179)
   @ L,66 SAY MONT_RENDU PICTURE "##,###,###,###"
SKIP
   if l>45
    @ 48,0 say " "
    l=3
   endif  
L=L+1
ENDDO
@ 48,0 say " "
return
****************************************
PROCEDURE SAISIE1
   CLEAR
   MMENUS=0
DO WHILE MMENUS<>3
   @ 0,12 SAY HORLOGE
   @ 5,23 SAY "PRESENTATION DES EFFETS"
   @ 8,28 SAY "JOURNEE DU"
   @ 8,40 SAY MDATE
   @ 9,19 TO 19,60 DOUBLE
   @ 10,32 SAY "CHOIX"
   @ 12,21 SAY "1 =SAISIE EFFETS SUR PLACE  "
   @ 14,21 SAY "2 =SAISIE EFFETS HORS PLACE  "
   @ 16,21 SAY "3 =SORTIE         "
   @ 18,27 SAY "TAPEZ UN NUMERO DE 1 A 3 "
   @ 20,20 SAY "DONNEZ VOTRE CHOIX " ;
   GET MMENUS PICTURE "9" RANGE 1,3
   READ
DO CASE
CASE MMENUS=1
   MNATURE="TABLEAU DE SAISIE DES CHEQUES SUR PLACE"
   CLEAR
   USE DUCOMP8
   DO COSAISIE 
   MMENUS=0
   CLEAR
   CLOSE DATABASE
CASE MMENUS=2
   MNATURE="TABLEAU DE SAISIE DES EFFETS SUR PLACE"
   CLEAR
   USE DUCOMP9
   DO COSAISIE 
   MMENUS=0
   CLEAR
   CLOSE DATABASE
CASE MMENUS=3
   CLEAR 
   MMENUS=0
   EXIT
ENDCASE
ENDDO
   RETURN
***************************************
	 
