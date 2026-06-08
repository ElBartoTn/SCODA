* Nom.....: MSCOS               .PRG
* But.....: Menu de liaison
* Date....: Le  9/ 9/1987
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
IND = 0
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
ณ        ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป        ณ
ณ        บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ     ÛÛÛÛÛÛฑ  บ        ณ
ณ        บ  ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ       ÛÛฑ    บ        ณ
ณ        บ  ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ       ÛÛฑ    บ        ณ
ณ        บ  ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ       ÛÛฑ    บ        ณ
ณ        บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ   ÛÛฑ    บ        ณ
ณ        บ                                                           บ        ณ
ณ        ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ        ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR   TO 11/0,11/0
   TEXT
                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน CONSULTATION DES MVTS PAR JOUR บ
                   บ 2 ฬออน CONSULTATION DES MVTS/PERIODE  บ
                   บ 3 ฬออน CONSULTATION DES MVTS PAR MOIS บ
                   บ 4 ฬออน CONSULTATION DES MVTS/ARTICLE  บ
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
         IND = 1
	 DO mscon   
      CASE reponse = '2'
         DO mscon1  
      CASE reponse = '3'
	 IND = 2
         DO mscon  
      CASE reponse = '4'
         DO mscon3  
      CASE reponse = '5'
         RETURN
      OTHERWISE
         ?? CHR(7)
   ENDCASE
ENDDO
