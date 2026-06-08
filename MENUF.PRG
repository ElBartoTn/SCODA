* Nom.....: MENUF               .PRG
* But.....: Menu de liaison
* Date....: Le  6/10/1987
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
   ---------------------------                                     FACTURATION
   Confection Bonneterie Sport
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ        ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป        ณ
ณ        บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÜ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ  บ        ณ
ณ        บ  ÛÛฑ     ÛÛฑ ÛÛฑ   ÛÛฑ     ÛÛฑ     ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ  บ        ณ
ณ        บ  ÛÛÛÛฑ   ÛÛฑ ÛÛฑ   ÛÛฑ     ÛÛฑ     ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ  บ        ณ
ณ        บ  ÛÛฑ     ÛÛฑ ÛÛฑ   ÛÛฑ     ÛÛฑ     ÛÛฑ   ÛÛฑ ÛÛฑ ÛÛฑ ÛÛฑ  บ        ณ
ณ        บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛ฿  ÛÛÛÛÛÛฑ   ÛÛฑ   ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑ ÛÛฑ  บ        ณ
ณ        บ                                                           บ        ณ
ณ        ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ        ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR   TO 11/0,11/0
   TEXT
                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน EDITION DES BONS AVOIRS        บ
                   บ 2 ฬออน EDITION DES BONS DE LIVRAISON  บ
                   บ 3 ฬออน EDITION DES FACTURES           บ
                   บ 4 ฬออน EDITION DES RELEVES CLIENTS    บ
                   บ 5 ฬออน EDITION DES ETATS DE CAISSE    บ
                   บ 6 ฬออน ETATS DES NON PAYER            บ
                   บ 7 ฬออน RETOUR AU MENU SUPPERIEUR      บ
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
   SET COLOR TO 7/0,0/7
   DO CASE
      CASE reponse = '1'
         DO msedav
      CASE reponse = '2'
         DO msedblir
      CASE reponse = '3'
         DO msedfac  
      CASE reponse = '4'
         DO MSEDCLIC
      CASE reponse = '5'
         DO EDFCAJ
      CASE reponse = '6'
         DO msednp
      CASE reponse = '7'
         return  
      OTHERWISE
         ?? CHR(7)
   ENDCASE
CLEAR
ENDDO
