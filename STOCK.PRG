* Nom.....: STOCK               .PRG
* But.....: Menu de liaison
* Date....: Le 14/ 9/1987
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
set procedure to procs
SET DATE FRENCH
DO WHILE .T.
   SET CONSOLE ON
   SET COLOR   TO 7/0
   CLEAR
   SET COLOR   TO 14/1
   TEXT
   CBS                 s.a.r.l
   ---------------------------                                 GESTION DE STOCK
   Confection Bonneterie Sport

ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ                ษอออออออออออออออออออออออออออออออออออออออออออป                ณ
ณ                บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑÛÛฑ   บ                ณ
ณ                บ  ÛÛฑ       ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ     ÛÛฑÛÛฑ   บ                ณ
ณ                บ  ÛÛÛÛÛÛฑ   ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ     ÛÛÛÛÛÛฑ  บ                ณ
ณ                บ      ÛÛฑ   ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ  บ                ณ
ณ                บ  ÛÛÛÛÛÛฑ   ÛÛฑ   ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ  บ                ณ
ณ                ศอออออออออออออออออออออออออออออออออออออออออออผ                ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR   TO 11/0,11/0
   TEXT
                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน MISE A JOUR DES ARTICLES       บ
                   บ 2 ฬออน MISE A JOUR DES MOUVEMENTS     บ
                   บ 3 ฬออน MISE A JOUR DES FICHES CLIENTS บ
                   บ 4 ฬออน MISE A JOUR DES FICHES FOURNIS บ
                   บ 5 ฬออน EDITION                        บ
                   บ 6 ฬออน CONSULTATION                   บ
                   บ 7 ฬออน FIN DE TRAVAIL                 บ
                   ศอออผ  ศออออออออออออออออออออออออออออออออผ
   ENDTEXT
   @ 22,19 SAY 'Û฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿Û'
   @ 23,19 SAY 'Û Pressez la touche de votre choix:  Û  Û'
   @ 24,19 SAY 'ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ'
   DO WHILE .T.
      @ 23,56 SAY 'Û'
      STORE INKEY() TO reponse
      IF reponse < 49 .OR. reponse > 57
         @ 23,56 SAY 'þ'
      ELSE
         EXIT
      ENDIF
   ENDDO
   SET COLOR   TO 7/0
   STORE CHR(reponse) TO reponse
   @ 23,56 SAY reponse
   DO CASE
      CASE reponse = '1'
         DO msmaja  
      CASE reponse = '2'
         DO msmajm  
      CASE reponse = '3'
         DO msmajc  
      CASE reponse = '4'
         DO msmajf  
      CASE reponse = '5'
         DO mseds   
      CASE reponse = '6'
         DO mscos   
      CASE reponse = '7'
         return
      OTHERWISE
         ?? CHR(7)
   ENDCASE
ENDDO
