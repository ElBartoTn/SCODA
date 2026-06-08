*:*********************************************************************
*:
*:Fichier Proc‚dure: PREEDBL.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     11:28
*:
*:  Procs & Fncts: RENTE
*:               : RDCDCL
*:
*:   Document‚ le: 04/09/93 at 17:02               FoxDoc  version 1.0
*:*********************************************************************
****debut preedf**************fichier procedure reedition factures*******
*!*********************************************************************
*!
*!      Proc‚dure: RENTE
*!
*!     Appel‚ par: REEDF.PRG                     
*!
*!        Appelle: ?CHR()         (function  in ?)
*!               : CHR()          (function  in ?)
*!               : ?SPACE()       (function  in ?)
*!               : @PROW()        (function  in ?)
*!               : PCOL()         (function  in ?)
*!               : ??SPACE()      (function  in ?)
*!               : ??DATE()       (function  in ?)
*!               : REPLICATE()    (function  in ?)
*!
*!*********************************************************************
procedure rentejBL
*******entete facturation**************
*******entete facture**************
?chr(27)+"E"+chr(27)+"G"+chr(27)+chr(87)+"1"+chr(14)+" SCODA "+chr(27)+"H"+chr(27)+chr(87)+"0"+chr(20)+" SARL."+chr(27)+"F"
?" SOCIETE  DE  COMMERCE  DE  GROS     "
?"Route du Kef KM5-Rue 4267 Nø 25   "
?"       M.F : 046790/Q/P/M/000 "
?"RIB: 05106000068306651668 - AGE : BT. MANNOUBA"
?"T‚l: 647.054 - Fax: 647.196"
?space(27)
@prow(),pcol() say chr(27)+"E"+chr(27)+chr(87)+"1"+chr(14)+"B. LIVRAISON "
@prow(),pcol() say chr(27)+chr(87)+"0"+chr(20)+"No :"+chr(27)+"F"
@prow(),pcol() say a->numbf
?
?space(44)
??"DOIT :"
?space(05)+"CODE CLIENT : "
??a->cdclf
??"  "
??a->clclf
??space(22)
??a->nmclf
?space(05)+"BON DE CDE  : "
??a->nmbcf
??space(21)
??f->adre
?space(05)+"DATE   CDE  : "
??a->datcf
??space(23)
??f->vill
??"  "
@prow(),pcol() say f->cpo pict '@z 9999'

?space(05)+"MODE PAYEMENT "
??a->mpayf
?
?space(05)+"DATE  : "
??date()
*****??a->datef
?
l196=replicate(chr(033),80)
l197="+--------+----------------------------+-----+---------+---------+---------+---+"
l198="!  CODE  !   D E S I G N A T I O N    ! QTE ! P.U.H.T ! P.T.H.T ! P.V.DET !TVA!"
l199="+--------+----------------------------+-----+---------+---------+---------+---+"
@prow(),1 say l197
?
@prow(),1 say l198
?
@prow(),1 say l199
return
*!*********************************************************************
*!
*!      Proc‚dure: RENTE
*!
*!     Appel‚ par: REEDF.PRG                     
*!
*!        Appelle: ?CHR()         (function  in ?)
*!               : CHR()          (function  in ?)
*!               : ?SPACE()       (function  in ?)
*!               : @PROW()        (function  in ?)
*!               : PCOL()         (function  in ?)
*!               : ??SPACE()      (function  in ?)
*!               : ??DATE()       (function  in ?)
*!               : REPLICATE()    (function  in ?)
*!
*!*********************************************************************
procedure Xentredj
*******entete facturation**************
*******entete facture**************
?chr(27)+"E"+chr(27)+"G"+chr(27)+chr(87)+"1"+chr(14)+" SCODA "+chr(27)+"H"+chr(27)+chr(87)+"0"+chr(20)+" SARL."+chr(27)+"F"
?" SOCIETE  DE  COMMERCE  DE  GROS     "
?"Route du Kef KM5-Rue 4267 Nø 25   "
?"    M.F : 046790/Q/P/M/000 "
?"RIB: 05106000068306651668 - AGE : BT. MANNOUBA"
?"T‚l: 647.054 - Fax: 647.196"
?space(27)
@prow(),pcol() say chr(27)+"E"+chr(27)+chr(87)+"1"+chr(14)+"FACTURE "
@prow(),pcol() say chr(27)+chr(87)+"0"+chr(20)+"No :"+chr(27)+"F"
@prow(),pcol() say a->numbf
?
?space(44)
??"DOIT :"
?space(05)+"CODE CLIENT : "
??a->cdclf
??"  "
??a->clclf
??space(22)
??a->nmclf
?space(05)+"BON DE CDE  : "
??a->nmbcf
??space(21)
??f->adre
?space(05)+"DATE   CDE  : "
??a->datcf
??space(23)
??f->vill
??"  "
@prow(),pcol() say f->cpo pict '@z 9999'

?space(05)+"MODE PAYEMENT "
??a->mpayf
?
?space(05)+"DATE  : "
??date()
?
l196=replicate(chr(196),80)
l197="+--------+----------------------------+-----+---------+---------+---------+---+"
l198="!  CODE  !   D E S I G N A T I O N    ! QTE ! P.U.H.T ! P.T.H.T ! P.V.DET !TVA!"
l199="+--------+----------------------------+-----+---------+---------+---------+---+"
@prow(),1 say l197
?
@prow(),1 say l198
?
@prow(),1 say l199
return

*!*********************************************************************
*!
*!      Proc‚dure: RDCDCL
*!
*!     Appel‚ par: REEDF.PRG                     
*!
*!        Appelle: STR()          (function  in ?)
*!               : SUBSTR()       (function  in ?)
*!               : VAL()          (function  in ?)
*!               : UPPER()        (function  in ?)
*!               : TRIM()         (function  in ?)
*!
*!*********************************************************************
procedure rdcdcljX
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
*: EOF: PREEDF.PRG
