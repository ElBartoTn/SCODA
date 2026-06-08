* Nom.....: confac.PRG
* But.....: Menu de liaison
* Date....: Le  1/ 1/1980
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
DO WHILE .T.
   SET CONSOLE ON
   SET COLOR TO 7/0,0/7,0
   CLEAR
   SET COLOR TO 14/1
   TEXT
   CBS                 s.a.r.l
   ---------------------------                                     FACTURATION
   Confection Bonneterie Sport

ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ    ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป    ณ
ณ    บ  ÜÜÜÜÜÜÜฟÜÜÜÜÜÜÜฟÜÜÜÜÜÜÜฟÜÜÜÜÜÜÜฟÜÜฟ  ÜÜฟÜÜÜฟ    ÜÜÜÜÜÜÜฟÜÜÜÜÜÜÜฟ บ    ณ
ณ    บ  ÜÜฺฤฤฤฤูÜÜฺฤฤÜÜณÜÜฺฤฤÜÜณÜÜฺฤฤฤฤูÜÜณ  ÜÜณÜÜÜณ    ภฤÜÜÜฺฤูÜÜฺฤฤÜÜณ บ    ณ
ณ    บ  ÜÜณ     ÜÜณ  ÜÜณÜÜณ  ÜÜณÜÜÜÜÜÜÜฟÜÜณ  ÜÜณÜÜÜณ      ÜÜÜณ  ÜÜÜÜÜÜÜณ บ    ณ
ณ    บ  ÜÜณ     ÜÜณ  ÜÜณÜÜณ  ÜÜณภฤฤฤฤÜÜณÜÜณ  ÜÜณÜÜÜณ      ÜÜÜณ  ÜÜฺฤฤÜÜณ บ    ณ
ณ    บ  ÜÜÜÜÜÜÜฟÜÜÜÜÜÜÜณÜÜณ  ÜÜณÜÜÜÜÜÜÜณÜÜÜÜÜÜÜณÜÜÜÜÜÜÜฟ  ÜÜÜณ  ÜÜณ  ÜÜณ บ    ณ
ณ    บ  ภฤฤฤฤฤฤูภฤฤฤฤฤฤูภฤู  ภฤูภฤฤฤฤฤฤูภฤฤฤฤฤฤูภฤฤฤฤฤฤู  ภฤฤู  ภฤู  ภฤู บ    ณ
ณ    ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ    ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   ENDTEXT
   SET COLOR TO 11/0,11/0
   TEXT
                   ษอออป  ษออออออออออออออออออออออออออออออออป
                   บ 1 ฬออน CONSULTA. DES RELEVES CLIENTS  บ
                   บ 2 ฬออน CONSULTA. DES NONS PAYES       บ
                   บ 3 ฬออน RETOUR AU MENU SUPPERIUER      บ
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
         DO MSCONS
      CASE reponse = '2'
         DO CONSNP      
      CASE reponse = '3'
         CLEAR
         RETURN
      OTHERWISE
         ?? CHR(7)
   ENDCASE
ENDDO
**
*
