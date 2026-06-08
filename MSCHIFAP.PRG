*:*********************************************************************
*:
*:      Programme: MSCHIFA.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     11:24
*:
*:     Appel‚ par: AUTOR.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : CHR()          (function  in ?)
*:               : DATE()         (function  in ?)
*:               : EOF()          (function  in ?)
*:
*:        Utilise: FFACT.DBF      
*:
*:   Document‚ le: 04/09/93 at 16:52               FoxDoc  version 1.0
*:*********************************************************************
set talk off
set scor off
set date fren
rep=space(1)
nomst="STE SCODA  "
l1=chr(27)+chr(87)+"1"+chr(14)+" STE SCODA   "+chr(27)+chr(87)+"0"+chr(20)
l2="                             "
l3="                    "
l4="ETAT CHIFFRE D'AFFAIRES DES BL  DU:            AU: "
l5="---------------------------------------------------------------------------------------------------------------------"
l6="!  Date  !            C L I E N T                        !  Tot.H.T   ! TVA  6%  !  TVA 17% ! TVA 29%  !  Tot.TTC   !"
l7="!________!_______________________________________________!____________!__________!__________!__________!____________!"
l8="!        !              TOTAL CHIFFRE D'AFFAIRES         !"
totht=0
tot06=0
tot17=0
tot29=0
tottc=0

ljj=0
lmm=0
laa=0
ljjf=0
lmmf=0
laaf=0
page=0
datd=date()
datf=date()
s=0
l=66
use ffactP
do color with "F"
clear
@1,0
@24,0
@ 1,30 say "ETAT  DES   CHIFFRES   D'AFFAIRES "
@0,0
@0,0 say nomst
@0,64 say "Gestion De Stock"
@3,0 to 22,79 double
@8,17 to 14,70
store .t. to war
do while war
   do color with "Y"
   @ 10,20 say 'DONNER LA DATE DEBUT SOUS/F JJ/MM/AA : '
   @ 12,20 say 'DONNER LA DATE FIN SOUS/F JJ/MM/AA : '
   @ 10,58 get datd
   read
   @ 12,58 get datf
   read
   *    @ 10,58 GET LJJ PICTURE '99' RANGE 1,31
   *    READ
   *    @ 10,58 SAY LJJ PICTURE '99'
   *    IF LJJ = 0
   *       STORE .F. TO SBOUC
   *       k=1
   *      CLOSE DATA
   *      RETURN
   *    ENDIF
   *    @ 10,60 SAY '/'
   *    @ 10,61 GET LMM PICTURE '99' RANGE 1,12
   *    READ
   *    @ 10,61 SAY LMM PICTURE '99'
   *    @ 10,63 SAY '/'
   *    @ 10,64 GET LAA PICTURE '99'
   *    READ
   *    @ 10,64 SAY LAA PICTURE '99'
   *    @ 12,56 GET LJJF PICTURE '99' RANGE 1,31
   *    READ
   *    @ 12,56 SAY LJJF PICTURE '99'
   *    @ 12,58 SAY '/'
   *    @ 12,59 GET LMMF PICTURE '99' RANGE 1,12
   *    READ
   *    @ 12,59 SAY LMMF PICTURE '99'
   *    @ 12,61 SAY '/'
   *    @ 12,62 GET LAAF PICTURE '99'
   *    READ
   *    @ 12,62 SAY LAAF PICTURE '99'
   store .f. to war
enddo
set print on
set device to print
do while .not. eof()
   if datef < datd 
      skip
      loop
   endif
   if datef > datf
      skip
      loop
   endif
   s=0
   if l > 56
      
      page=page+1
      @ 1,2 say l1
      @ 2,2 say l2
      @ 3,2 say l3
      @ 4,25 say l4
      @ 4,55 say datd pict "  /  /  "
      @ 4,71 say datf pict "  /  /  "
      @ 4,100 say 'PAGE : '
      @ 4,107 say page picture '@Z 9999'
      @ 6,1 say l5
      @ 7,1 say l6
      @ 8,1 say l7
      l=9
   endif
   
   @ l,1 say '!'
   @ l,2 say datef pict "  /  /  "
   @ l,10 say "!"
*** @ l,11 say numbf
***   @ l,20 say "!"
   @ l,21 say cdclf
   @ l,28 say nmclf
   @ l,58 say "!"
   @ l,59 say mttff pict "@z 9999 999,999"
   @ l,71 say "!"
   @ l,72 say frtv3 pict "@z 99 999,999"
   @ l,82 say "!"
   @ l,83 say frtv1 pict "@z 99 999,999"
   @ l,93 say "!"
   @ l,94 say frtv2 pict "@z 99 999,999"
   @ l,104 say "!"
   @ l,105 say mtntf pict "@z 9999 999,999"
   @ l,117 say "!"
   totht=totht+mttff
   tot06=tot06+frtv3
   tot17=tot17+frtv1
   tot29=tot29+frtv2
   tottc=tottc+mtntf
   l=l+1
   if l>50
      @ l,1 say l7
      eject
      s=2
   endif
   skip
   if eof()
      @ l,1 say l7
      l=l+1
      @ l,1 say l8
      @ l,59 say totht pict "@z 9999 999,999"
      @ l,71 say "!"
      @ l,72 say tot06 pict "@z 99 999,999"
      @ l,82 say "!"
      @ l,83 say tot17 pict "@z 99 999,999"
      @ l,93 say "!"
      @ l,94 say tot29 pict "@z 99 999,999"
      @ l,104 say "!"
      @ l,105 say tottc pict "@z 9999 999,999"
      @ l,117 say "!"

      l=l+1
      @ l,1 say l7
      eject
      exit
   endif
   *   IF S=0
   *      @ L,1 SAY l7
   *   ENDIF
   
   
enddo
set print off
set device to screen

close data
return
**
*
*: EOF: MSCHIFA.PRG
