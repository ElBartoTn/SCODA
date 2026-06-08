* Indentation du programme effectue le  1/ 1/1980
* Nom.....: GCOM.PRG
* But.....: Menu de liaison
* Date....: Le  1/ 1/1980
* Auteur..: dMENU III (Gnrateur automatique de menus)
SET TALK       OFF
SET HEADING    OFF
SET SCOREBOARD OFF
SET ESCAPE     OFF
DEBUT=SPACE(3)
DEBUT=0
DO WHILE DEBUT = 0
   SET CONSOLE ON
   SET COLOR TO 7/0,0/7,0
   CLEAR
   TEXT
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ            ษอออออออออออออออออออออออออออออออออออออออออออออออออออป            ณ
ณ            บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ  บ            ณ
ณ            บ  ÛÛฑ     ÛÛฑ     ÛÛฑ     ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑÛฑÛฑ  บ            ณ
ณ            บ  ÛÛฑÛÛÛฑ ÛÛÛÛฑ   ÛÛÛÛÛÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑÛฑÛฑ  บ            ณ
ณ            บ  ÛÛฑ ÛÛฑ ÛÛฑ         ÛÛฑ ÛÛฑ     ÛÛฑ ÛÛฑ ÛÛฑÛฑÛฑ  บ            ณ
ณ            บ  ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛÛÛÛÛฑ ÛÛฑÛฑÛฑ  บ            ณ
ณ            บ                                                   บ            ณ
ณ            ศอออออออออออออออออออออออออออออออออออออออออออออออออออผ            ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
                          ษอออออออออออออออมออออออออออออออออป
                          บ     SYSTEME   DE    GESTION    บ
                          บ      C O M M E R C I A L E     บ
                          ศออออออออออออออออออออออออออออออออผ
   ENDTEXT
   @ 22,19 SAY 'Û฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿Û'
   @ 23,19 SAY 'Û Votre  Mot  de  Passe  : ....... <ฤฤู Û'
   @ 24,19 SAY 'ÛÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÛ'
   PASSWD=SPACE(7)
   SUITE=0
   DEBUT=1
   cont=0
    DO WHILE SUITE = 0
      cont=cont+1
      SET COLOR TO N/N,N/N
      @ 23,46 GET PASSWD
      READ
             IF PASSWD = "GUETARI"
                 SET COLOR TO 0/7,7/0
                 SUITE=1
                 DO MENUSTC
                 DEBUT=0
             ENDIF
             if passwd = space(7)
                 IF CONT > 5
                 set color to 0/7,7/0
                 return
                 ENDIF
            endif
        passwd=space(7)
   ENDDO
   ENDDO