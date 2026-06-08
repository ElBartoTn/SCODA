* Nom.....: MSMAJF              .PRG
* But.....: Menu de liaison
* Date....: Le 14/ 9/1987
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
DO WHILE .T.
   SET CONSOLE ON
   SET COLOR   TO 7/0
   CLEAR
   SET COLOR   TO 14/1
   TEXT
   CBS                 s.a.r.l
   ---------------------------                                GESTION DE STOCK
   Confection Bonneterie Sport

ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ                ษอออออออออออออออออออออออออออออออออออออออออออป                ณ
ณ                บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ  บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛฑ ÛÛฑ   ÛÛฑ   ÛÛฑ     ÛÛฑ ÛÛฑ  บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛÛÛÛÛฑ   ÛÛฑ   ÛÛÛÛฑ   ÛÛÛÛÛÛฑ  บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛฑ ÛÛฑ   ÛÛฑ   ÛÛฑ     ÛÛฑÛÛฑ   บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛฑ ÛÛฑ ÛÛÛÛฑ   ÛÛฑ     ÛÛฑÛÛฑ   บ                ณ
ณ                บ                                           บ                ณ
ณ                ศอออออออออออออออออออออออออออออออออออออออออออผ                ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR   TO 11/0,11/0
   TEXT
                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน CREATION D'UNE FICHE FOURNIS.  บ
                   บ 2 ฬออน MODIFIC. D'UNE FICHE FOURNIS.  บ
                   บ 3 ฬออน SUPRESS. D'UNE FICHE FOURNIS.  บ
                   บ 4 ฬออน CONSULTA. DES FICHES FOURNIS.  บ
                   บ 5 ฬออน RETOUR AU MENU SUPERIEUR       บ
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
         DO mscrfr  
      CASE reponse = '2'
         DO msmofr  
      CASE reponse = '3'
         DO mssufr  
      CASE reponse = '4'
         DO mscofr
      CASE reponse = '5'
	    return
      OTHERWISE
         ?? CHR(7)
   ENDCASE
ENDDO
