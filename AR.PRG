****** menustc.prg  *****
CLEAR ALL
SET DELIMITER TO '<>'
SET DATE FRENCH
SET ESCAPE ON
SET DELETED ON
set date fren
clear
set procedure to procs
*do while .t.
SET TALK OFF
SET SAFETY OFF
SET Score  OFF
nomst='AUTOMATISME & REGULATION'
today=DATE()
OP=1
DO WHILE (op !=0)
CLEAR
do color with "F"
clear
today=date()
@ 1,16 SAY "     G E S T I O N     C O M M E R C I A L E      "
@ 3,20 SAY  nomst
@ 5,5 to 13,30 double
@ 6,7 prompt "  TENUE DES FICHIERS "
@ 7,7 prompt "  MOUVEMENTS "
@ 8,7 prompt "  CONSULTATIONS  "
@ 9,7 prompt "  EDITIONS "
@10,7 prompt "  SAUVEGARDES "
@11,7 prompt "  RETOUR AU DOS "
menu to op
do case
case op=1
     do tenfic.prg
case op=2
     loop
case op=3
     loop
case op=4
     loop
case op=5
     loop
case op=6
     close database
     clear
     return
endcase
enddo
************************************************