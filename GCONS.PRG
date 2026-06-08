* GCONS.FMT
@ 1,0 SAY "C. B. S.            s.a.r.l"
@ 2,0 SAY "---------------------------"
@ 3,0 SAY "Confection Bonneterie Sport"
@ 1,60 SAY "Du   /  /  "
@ 1,63 SAY JJ PICTURE "@Z 99"
@ 1,66 SAY MM PICTURE '@Z 99'
@ 1,69 SAY AA PICTURE '@Z 99'
IF JP = 'P'
@ 3,60 SAY "Au   /  /  "
@ 3,63 SAY J1 PICTURE "@Z 99"
@ 3,66 SAY M1 PICTURE '@Z 99'
@ 3,69 SAY A1 PICTURE '@Z 99'
ENDIF
@ 5,27 SAY "C O N S U L T A T I O N"
@ 6,0 SAY "Client:"
@ 6,8 SAY GCLIE
@ 6,39 SAY "Chiffre d'affaire:"
@ 6,59 SAY GCHAF
@ 7,0 SAY "TEL :"
@ 7,7 SAY GNTEL
@ 7,15 SAY "Adresse:"
@ 7,24 SAY GADRE
@ 8,1 SAY "_______________________________________________________"
@ 8,56 SAY "_______________________"
@ 9,0 SAY "|     |        |                       |"
@ 9,58 SAY "|                    |"
@ 10,0 SAY "|DATE |B(L A F):   Libelle operation   | debit ou Credi"
@ 10,55 SAY "t  |S.Debit ou S.Credit |"
@ 11,0 SAY "|_____|________|_______________________|_______________"
@ 11,55 SAY "___|____________________|"
