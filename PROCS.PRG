*:*********************************************************************
*:
*:Fichier Proc‚dure: PROCS.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     16:43
*:
*:  Procs & Fncts: CADRE
*:               : MESSAGE1()
*:               : MESSAGE
*:               : COLOR
*:               : IMPRESSION()
*:               : CENTRE
*:
*:   Document‚ le: 04/09/93 at 16:50               FoxDoc  version 1.0
*:*********************************************************************
*!*********************************************************************
*!
*!      Proc‚dure: CADRE
*!
*!        Appelle: COLOR          (procedure in PROCS.PRG)
*!
*!*********************************************************************
procedure cadre
parameters x,y,w,z,t1,t2
do color with "I"
@ x,y clear to w,z
@ x+1,y+2 to w-1,z-2
@ x+5,y+3 to x+5,z-3
@ x+3,y+4 say t1
@ x+4,y+4 say t2
return
******************
*!*********************************************************************
*!
*!       Fonction: MESSAGE1()
*!
*!        Appelle: COLOR          (procedure in PROCS.PRG)
*!               : INKEY()        (function  in ?)
*!               : RETURN()       (function  in ?)
*!
*!*********************************************************************
function message1
parameters mess
@ 0,0 say ""
*TONE(300,4)
*tone(400,6)
*tone(350,4)
do color with "N"
@ 24,0
do color with "F"
@ 24,0 say "MM> "+mess
@ 24,66 say " M< Poursuivre"
do color with "N"
store 0 to key
do while key=0
   key=inkey()
enddo
if key=82
   return(.t.)
endif
return(.f.)

*********************
*!*********************************************************************
*!
*!      Proc‚dure: MESSAGE
*!
*!     Appel‚ par: AUTOR.PRG                     
*!               : IMPRESSION()   (function  in PROCS.PRG)
*!
*!        Appelle: COLOR          (procedure in PROCS.PRG)
*!               : INKEY()        (function  in ?)
*!
*!*********************************************************************
procedure  message
parameters mess

*  IF ISPRINTER()
*     SET DEVICE TO SCREEN
*  ENDIF
@ 0,0 say ""
*TONE(350,8)
*tone(450,5)
*tone(350,8)
do color with "N"
@ 24,0
do color with "F"
@ 24,0 say "MM> "+mess
@ 24,66 say " M< Poursuivre"
do color with "N"
store 0 to key
do while key=0
   key=inkey()
enddo
@ 24,0
return
*********************
*!*********************************************************************
*!
*!      Proc‚dure: COLOR
*!
*!     Appel‚ par: AUTOR.PRG                     
*!               : CADRE          (procedure in PROCS.PRG)
*!               : MESSAGE1()     (function  in PROCS.PRG)
*!               : MESSAGE        (procedure in PROCS.PRG)
*!               : IMPRESSION()   (function  in PROCS.PRG)
*!               : CENTRE         (procedure in PROCS.PRG)
*!               : STC01.PRG                     
*!
*!        Appelle: ISCOLOR()      (function  in ?)
*!
*!*********************************************************************
procedure color
parameters type
if iscolor()
   if type="N"
      store "W/B,R/W,GB" to colo
   endif
   if type="F"
	    store "GR+/B,W+/R+,GB+" to colo
*      store "RB+/B,R/W,G" to colo
   endif
   if type="Z"
	  store "B/GR+,W+/R,GB+" to colo
   endif
   if type="C"
      store "GR+*/B,R/W,GB" to colo
   endif
   if type="I"
      store "W+/BG+,R/W,GB" to colo
   endif
   if type="J"
      store "W+/B,R/W,GB" to colo
   endif
   if type="B"
     store "G/B+" to colo
   endif
   if type="M"
   store "GR+" to colo
   endif
   if type="R"
   store "R+*" to colo
   endif
   if type="X"
   store "BG+/B" to colo
   endif
   if type="Y"
   store "G+/B" to colo
   endif
else
   if type="N"
      store "" to colo
   endif
   if type="F"
      store "GR+" to colo
   endif
   if type="C"
      store "GR+*" to colo
   endif
   if type="I"
      store "GR+" to colo
   endif
   if type="J"
      store "W+/B,R/W,GB" to colo
   endif
endif
set color to
set color to &colo
return
******************
*!*********************************************************************
*!
*!       Fonction: IMPRESSION()
*!
*!        Appelle: COLOR          (procedure in PROCS.PRG)
*!               : CENTRE         (procedure in PROCS.PRG)
*!               : MESSAGE        (procedure in PROCS.PRG)
*!               : RETURN()       (function  in ?)
*!
*!*********************************************************************
function impression
parameters mess

do color with "N"
clear
do centre with 12," Demande Impression Enrigistree ",1
if pathi="LPT2"
   do centre with 18,"Impression sur le SERVEUR",0
endif
do centre with 4,mess,1
store 0 to key
do message with "Positionner le Papier...."
if key=27
   return(.f.)
endif
do centre with 12," ESC pour Annuler l'impression  ",1
if pathi="LPT1"
   set device to print
else
   do message with "Imprimante Deconnectee.."
   return(.f.)
endif
return(.t.)

***********************
*!*********************************************************************
*!
*!      Proc‚dure: CENTRE
*!
*!     Appel‚ par: IMPRESSION()   (function  in PROCS.PRG)
*!
*!        Appelle: COLOR          (procedure in PROCS.PRG)
*!               : LEN()          (function  in ?)
*!
*!*********************************************************************
procedure centre
parameters lig,aff,cadre

@ lig,0
do color with "F"
store (80-len(aff))/2 to col
@ lig,col say aff
if cadre=1
   @ lig-1,col-8 to lig+1,col+len(aff)+8
endif
do color with "N"
return
procedure rdcdclj
********decodification de chiffres en lettres********
select e
lib=' '
mf=str(np)
mf=substr(mf,2,9)
mnmmla=substr(mf,1,6)
mnmml=val(mnmmla)
mia=substr(mf,1,3)
mi=val(mia)
mi1a=substr(mf,1,1)
mi1=val(mi1a)
mi2a=substr(mf,2,2)
mi2=val(mi2a)
dia=substr(mf,4,3)
di=val(dia)
di1a=substr(mf,4,1)
di1=val(di1a)
di2a=substr(mf,5,2)
di2=val(di2a)
mila=substr(mf,7,3)
miln=val(mila)
mil=str(miln,3)
cmill=substr(mf,7,1)
cmill1=val(cmill)
dmill=substr(mf,8,2)
dmill1=val(dmill)
if mi > 0
   if mi1 > 0
      if mi1=1
         lib=lib+' CENT'
      else
         goto mi1
         zf1=upper(lnumero)
         zf=trim(zf1)
         lib=lib+' '+zf+ ' CENTS'
      endif
   endif
   if mi2 > 1
      goto mi2
      zf1=upper(lnumero)
      zf=trim(zf1)
      lib=lib+' '+zf
   endif
   if di=0
      lib=lib+' MILLE DINARS'
   else
      lib=lib+' MILLE'
   endif
endif
if di > 0
   if di1 > 0
      if di1 = 1
         lib=lib+' CENT'
      else
         goto di1
         zf1=upper(lnumero)
         zf=trim(zf1)
         lib=lib+' '+zf+' CENTS'
      endif
   endif
   if di2 > 0
      goto di2
      zf1=upper(lnumero)
      zf=trim(zf1)
      lib=lib+' '+zf
   endif
   if di = 1
      lib=lib+' DINAR'
   else
      lib=lib+' DINARS'
   endif
endif
if miln > 0
   if cmill1 > 0
      if cmill1 > 1
         goto cmill1
         zf1=upper(lnumero)
         zf=trim(zf1)
         lib=lib+" "+zf+" CENTS"
      else
         lib=lib+" CENT"
      endif
   endif
   if dmill1 > 1
      goto dmill1
      zf1=upper(lnumero)
      zf=trim(zf1)
      lib=lib+" "+zf+" MILLIMES ./."
   else
      lib=lib+" MILLIMES ./."
   endif
endif
libf=lib
return
***************fin preedf****************

*: EOF: PROCS.PRG
