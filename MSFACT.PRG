* Nom.....: MSFACT.PRG
* But.....: Menu de liaison
* Date....: Le 27/12/1987
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
SET DATE FRENCH
DO WHILE .T.
   SET CONSOLE ON
   SET COLOR TO 7/0,0/7,0
   CLEAR
   SET COLOR TO 14/1
   TEXT
   C B S               s.a.r.l
   ---------------------------                                     FACTURATION
   Confection Bonneterie Sport
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ    ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป    ณ
ณ    บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ  บ    ณ
ณ    บ  ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ       ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ   ÛÛฑ    บ    ณ
ณ    บ  ÛÛÛÛฑ   ÛÛÛÛÛÛฑ ÛÛฑ       ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ   ÛÛฑ    บ    ณ
ณ    บ  ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ       ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑÛÛฑ  ÛÛฑ ÛÛฑ   ÛÛฑ    บ    ณ
ณ    บ  ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ   ÛÛฑ   ÛÛÛÛÛÛฑ ÛÛฑÛÛฑ  ÛÛฑ ÛÛฑ   ÛÛฑ    บ    ณ
ณ    บ                                                                   บ    ณ
ณ    ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ    ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR TO 11/0,11/0
   TEXT
                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน SAISIE DES PAYEMENTS           บ
                   บ 2 ฬออน M A J DES BONS DE LIVRAISONS   บ
                   บ 3 ฬออน EDITIONS                       บ
                   บ 4 ฬออน GESTION DES AVOIRS             บ
                   บ 5 ฬออน CONSULTATION                   บ
                   บ 6 ฬออน RETOUR AU MENU SUPERIEUR       บ
                   ศอออผ  ศออออออออออออออออออออออออออออออออผ
   ENDTEXT
   @ 22,19 SAY 'Û฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿Û'
   @ 23,19 SAY 'Û Pressez la touche de votre choix:  Û  Û'
   @ 24,19 SAY 'ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ'
   SET COLOR TO 15/0
   DO WHILE .T.
      STORE INKEY() TO reponse
      IF reponse < 49 .OR. reponse > 57
         @ 00,71 SAY TIME()
      ELSE
         EXIT
      ENDIF
   ENDDO
   SET COLOR TO 7/0
   STORE CHR(reponse) TO reponse
   @ 23,56 SAY reponse
   DO CASE
      CASE reponse = '1'
         CLEAR ALL
         DO msfpay  
      CASE reponse = '2'
         DO crabl   
      CASE reponse = '3'
         DO menuf   
      CASE reponse = '4'
         DO gesav   
      CASE reponse = '5'
         DO confac  
      CASE reponse = '6'
         RETURN
      OTHERWISE
         ?? CHR(7)
   ENDCASE
ENDDO
