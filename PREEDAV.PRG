****debut preedav**************fichier procedure reedition avoirs*******
procedure rentea
*******entete avoir**************
l190="             +----------+----------+---------+---------+------------+"
l191="             ! Date Av. ! Nø Avoir !Code Cli.! Nø Fact !  Date Fac  !"
l192="             !----------!----------!---------!---------!------------!"
l193="             !__________!__________!_________!_________!____________!"
?chr(27)+"E"+chr(27)+"G"+chr(27)+chr(87)+"1"+chr(14)+" SCODA "+chr(27)+"H"+chr(27)+chr(87)+"0"+chr(20)+" SARL."+chr(27)+"F"
?" SOCIETE  DE  COMMERCE  DE  GROS     "
?"    M.F : 046790/Q/P/M/000 "
?"Route du Kef KM5-Rue 4267 Nø 25   "
?"T‚l: 610.054 - Fax: 610.686"
?space(27)
@prow(),pcol() say chr(27)+"E"+chr(27)+chr(87)+"1"+chr(14)+"AVOIR / FACTURE "
@prow(),pcol() say chr(27)+chr(87)+"0"+chr(27)+"F"
?space(47)
??nomc
?space(47)
??f->adre
?space(47)
??f->vill
?space(50)
@prow(),pcol() say f->cpo pict '@z 9999'
?
?l190
?l191
?l192
?space(13)
??"!"
*chr(179)
??date()                                                      
??"! "
*chr(179)
**??space(1)
??a->numba
??"!  "
**chr(179)
**??space(02)
??mcdclf
**??space(1)
??" !"
***chr(179)
??a->numbf
??"! "
**chr(179)
**??space(1)
??datf
??"! "
***space(1)
**??chr(179)
?l193
l199="!--------!-------------------------------!-----!---------!---------!---------!"
l200="!________!_______________________________!_____!_________!_________!_________+"
   l196=replicate(chr(196),80)
   l197="+----------------------------------------+-----+-------------------+---------+"
   l198="!  CODE  !      D E S I G N A T I O N    ! QTE ! P.U.H.T ! P.T.H.T ! P.V.DET !"
   l199="!--------!-------------------------------!-----!---------!---------!---------!"
      @prow(),1 say l197
      ?
      @prow(),1 say l198
      ?
      @prow(),1 say l199

*?space(7)
*??date()
*??space(6)
*??a->numba
*??space(4)
*??mcdclf
*??' '
*??gclcl
*??space(5)
*??a->numbf
*??space(8)
*??datf
return
procedure rdcdcla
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
   if mnmml > 0
      lib=lib+' et'
   endif
   lib=lib+' '+mil
   if np > 1
      lib=lib+' MILLIMES'
      else
         lib=lib+' MILLIME'
   endif 
endif
libf=lib
***************fin preedav****************
