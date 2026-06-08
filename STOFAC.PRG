* Nom.....: STOFAC              .PRG
* But.....: Menu de liaison
* Date....: Le 19/10/1987
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
SET DATE FRENCH
DO WHILE .T.
   SET CONSOLE ON
   SET COLOR   TO 7/0
   CLEAR
   SET COLOR   TO 14/1
   TEXT
   C B S               s.a.r.l
   ---------------------------                                     FACTURATION
   Confection Bonneterie Sport

ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ                ษอออออออออออออออออออออออออออออออออออออออออออป                ณ
ณ                บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ  บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ      บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑÛÛÛฑ  บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ  บ                ณ
ณ                บ  ÛÛฑÛฑÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ  บ                ณ
ณ                บ                                           บ                ณ
ณ                ศอออออออออออออออออออออออออออออออออออออออออออผ                ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR   TO 11/0,11/0
   TEXT

                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน GESTION DE STOCK               บ
                   บ 2 ฬออน FACTURATION                    บ
                   บ 3 ฬออน FIN DE TRAVAIL                 บ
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
         DO stock   
      CASE reponse = '2'
         DO msfact  
      CASE reponse = '3'
         DO gfin    
      OTHERWISE
         ?? CHR(7)
   ENDCASE
ENDDO
