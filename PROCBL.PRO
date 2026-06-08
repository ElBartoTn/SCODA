****debut procf**************fichier procedure facturation*******
procedure corbl
******debut correction bon de livraison******
store .t. to corr
do while corr
      clear
      @1,0 to 3,13
      @6,0 to 19,79 double
      @8,1 to 8,78
      @7,4 to 18,4
      @7,21 to 18,21
      @7,34 to 18,34
      @7,42 to 18,42
      @7,50 to 18,50
      @7,61 to 18,61
      @7,74 to 18,74
      @2,2 say date()
      @2,22 say 'ENREGISTREMENT des F A C T U R E S'
      @4,46 say 'Fc. Num:'
      @4,55 say gnmbl
      @5,0 say 'Code Client:'
      @5,13 say gcdcl
      @5,20 say gclcl
      @5,22 say 'Nom Client:'
      @5,35 say gnmcl
      @5,46 say 'Cm. Num:'
      @5,55 say ncom
      @5,66 say 'Date:'
      @5,72 say dtcom
      @7,1  say "Lig"
      @7,6  say 'Ref'
      @7,22 say 'Designation'
      @7,36 say 'Q.stk'
      @7,44 say 'Q.liv'
      @7,53 say 'P.unt'
      @7,64 say 'P.tot'
      @7,75 say 'Suit'
      @20,36 say 'T O T A L  G E N E R A L:'
      @20,64 say gpttg pict '@z 999999,999'
      l=8
      lec=0
      lecd=1
      lecf=1
      do while lec <= ecr
         lec=lec+1
         fin=0
         if lec > ecr
            lec = lec-1
            fin=1
         else
            l=l+1
         endif
         if l > 18 .or. fin=1
            lecf=lec
            rep =' '
            do while .not. rep $ 'ON'
               @ 23,0 say 'voulez vous corriger O/N' get rep
               read
               @ 23,0
               rep=upper(rep)
            enddo
            if rep = 'N' .and. fin = 1
               store .f. to corr
               exit
            endif
            if rep = 'N'
               l=8
               store .t. to eff
               do while eff
                  l=l+1
                  if l>18
                     l=9
                     lecd=lec
                     exit
                  endif
                  @l,1 say space(3)
                  @l,5 say space(16)
                  @l,22 say space(12)
                  @l,35 say space(6)
                  @l,43 say space(6)
                  @l,51 say space(9)
                  @l,64 say space(10)
                  @L,77 say ' '
               enddo while eff
            endif rep = 'N'
********si rep ='oui'*********
          if rep = 'O'
            num=0
            store .t. to mod
            do while mod
               @23,0 say 'Donnez le numero de ligne … corriger ou 0 (zero)' get num pict '@z 999'
               read
               @23,0
               if num = 0 .and. fin = 1
                  exit
               endif
               if num = 0
                  l=8
                  store .t. to eff
                  do while eff
                     l=l+1
                     if l>18
                        l=9
                        lecd=lec
                        exit
                     endif
                     @l,1 say space(3)
                     @l,5 say space(16)
                     @l,22 say space(12)
                     @l,35 say space(6)
                     @l,43 say space(6)
                     @l,51 say space(9)
                     @l,64 say space(10)
                     @L,77 say ' '
                  enddo while eff
               endif num = 0
               if num = 0
                  exit
               endif
               if num > lec .or. num > lecf .or. num < lecd
                  rep =' '
                  @23,0 say 'numero incorrecte' get rep
                  read
                  loop
               endif
               lecs=num
               do while num > 10
                  num=num-10
               enddo
               mlig=num+8
               select f
               goto lecs
               gliv=qlvt
               suit=cval
               gpnt=punt
               gstk=qskt
               if suit <> 'A'
                  gpttg=gpttg-pgnt
                  if ctvt = 1
                     tva1=tva1-pgnt*17/100
                  else
                     if ctvt = 2
			tva2=tva2-pgnt*29/100
		  else
		     if ctvt = 3
			tva3 = tva3-pgnt*6/100
		      endif
                     endif
                  endif
               endif
               do while  .t.
                  @mlig,43 get gliv pict '@z 999999'
                  read
                  @mlig,43 say gliv pict '@z 999999'
                  if gliv=0
                     @23,0 say 'Qte livr‚e doit exister'
                     loop
                  endif
                  if gliv < 0
                     @23,0 say 'Qte livr‚e doit etre > 0'
                     loop
                  endif
                  gptt=gliv*gpnt
                  if ctvt = 1
                     tva1=tva1+gptt*17/100
                     else
                        if ctvt = 2
			   tva2=tva2+gptt*29/100
		     else
			if ctvt = 3
			   tva3=tva3+gptt*6/100
			 endif
                        endif
                  endif
                  gpttg=gpttg+gptt
                  @mlig,64 say gptt pict '@z 999999,999'
                  sut=' '
                  do while .not. sut $ 'ACQS'
                     @mlig,77 get suit
                     @23,0 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite'
                     read
                     suit=upper(suit)
                     @mlig,77 say suit
                     @23,0
                     if lec=lecs .and. suit = 'F'
                        exit
                     endif
                     sut=suit
                  enddo
                  if suit = 'C'
                     gpttg=gpttg-gptt
                     if ctvt = 1
                        tva1=tva1-gptt*17/100
                     else
                        if ctvt = 2
			   tva2=tva2-gptt*29/100
		     else
			if ctvt = 3
			   tva3=tva3-gptt*6/100
			 endif
                        endif
                     endif
                     loop
                  endif
                  if suit = 'Q'
                     term=1
                     return
                  endif
                  select f
                  replace qlvt with gliv,pgnt with gptt,cval with suit
                  if suit = 'A'
                     gpttg=gpttg-gptt
                     if ctvt = 1
                        tva1=tva1-gptt*17/100
                     else
                        if ctvt = 2
			   tva2=tva2-gptt*29/100
		     else
			if ctvt = 3
			   tva3=tva3-gptt*6/100
			 endif
                        endif
                     endif
                  endif
                  @ 20,64 say gpttg pict '@z 999999,999'
                  exit
               enddo while .T.
***********debut ajout*************************************
               if lec=lecs .and. suit ='S'
                  lig=lecs+1
                  l=l+1
                  ind=0
                  gref=space(16)
                  gliv=0
                   if l=19
                      l=8
                      store .t. to eff
                   else
                      store .f. to eff
                   endif
                   do while eff
                      l=l+1
                      if l > 18
                         l=9
                         store .f. to eff
                         exit
                      endif
                      @l,1 say space(3)
                      @l,5 say space(16)
                      @l,22 say space(12)
                      @l,35 say space(6)
                      @l,43 say space(6)
                      @l,51 say space(9)
                      @l,64 say space(10)
                      @L,77 say ' '
                 enddo wile eff
                  do while l <=19
                     @l,1 say lig pict '@z 999'
                     @L,5 get gref
                     if ind=0
                        @23,0 say 'Tapez la reference demand‚e ou espaces pour quitter'
                     endif
                     read
                     ind=0
                     @23,0
                     @l,5 say gref
                     if len(trim(gref))=0
                        exit
                     endif
                     ind=1
                     err=0
                     cmp=0
                     select f
                     goto 1
                     do while lig > 1
                        select f
                        if gref=reft
                           @23,0 say 'reference deja saisie'
                           err=1
                           exit
                        endif
                        cmp=cmp+1
                        if cmp < ecr
                           skip
                           loop
                        endif
                        exit
                     enddo
                     if err=1
                        loop
                     endif
                     select d
                     seek gref
                     if .not. found()
                        @23,0 say 'reference erron‚e'
                        loop
                     endif
                     gdes=substr(desig,1,12)
                     gstk=qtestk
                     gpnt=prven
                     @l,22 say gdes
                     @l,35 say gstk picture '@z 999999'
                     @l,51 say gpnt picture '@z 99999,999'
                     @l,43 get gliv picture '@z 999999'
                     read
                     @L,43 say gliv pict '@z 999999'
                     if gliv=0
                        @23,0 say 'Qte livr‚e doit exister'
                        loop
                     endif
                     if gliv < 0
                        @23,0 say 'Qte livr‚e doit etre > 0'
                        loop
                     endif
                     gptt=gliv*gpnt
                     if ctva = 1
			tva1=tva1+gptt*17/100
			gptt17 = gptt17 + gptt
                     else
                        if ctva = 2
			   tva2=tva2+gptt*29/100
			gptt29 = gptt29 + gptt
		     else
			if ctva = 3
			   tva3=tva3+gptt*6/100
			   gptt06 = gptt06 + gptt
			 endif
                        endif
                     endif
                     gpttg=gpttg+gptt
                     @l,64 say gptt pict '@z 999999,999'
                     suit=' '
                     do while .not. suit $ 'ACQSF'
                        suit='S'
                        @l,77 get suit
                        @23,0 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite [F] =Fin'
                        read
                        suit=upper(suit)
                        @l,77 say suit
                        @23,0
                    enddo
                    if suit = 'C'
                       gpttg=gpttg-gptt
                       if ctva = 1
			  tva1=tva1-gptt*17/100
			  gptt17 = gptt17 - gptt
                       else
                          if ctva = 2
			     tva2=tva2-gptt*29/100
			     gptt29 = gptt29 - gptt
		       else
			  if ctva = 3
			     tva3 = tva3-gptt*6/100
			     gptt06 = gptt06 - gptt
			   endif
                          endif
                       endif
                       loop
                   endif
                   if suit = 'Q'
                      term=1
                      return
                   endif
                   select f
                   append blank
                   replace reft with gref,lbrt with d->desig,qskt with gstk,qlvt with gliv
                   replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva
                   ecr=ecr+1
                   if suit ='A'
                      gpttg=gpttg-gptt
                      if ctvt = 1
			 tva1=tva1-gptt*17/100
			 gptt17 = gptt17 - gptt
                      else
                         if ctvt = 2
			    tva2=tva2-gptt*29/100
			    gptt29 = gptt29 - gptt
		      else
			 if ctvt = 3
			    tva3=tva3-gptt*6/100
			    gptt06 = gptt06 - gptt
			  endif
                         endif
                      endif
                   endif
                   @ 20,64 say gpttg pict '@z 999999,999'
                   if suit ='F'
                      fin=1
                      exit
                   endif
                   l=l+1
                   lig=lig+1
                   gref=space(16)
                   gliv=0
                   if l=19
                      l=8
                      store .t. to eff
                   else
                      store .f. to eff
                   endif
                   do while eff
                      l=l+1
                      if l > 18
                         l=9
                         store .f. to eff
                         exit
                      endif
                      @l,1 say space(3)
                      @l,5 say space(16)
                      @l,22 say space(12)
                      @l,35 say space(6)
                      @l,43 say space(6)
                      @l,51 say space(9)
                      @l,64 say space(10)
                      @L,77 say ' '
                 enddo wile eff
              enddo
              if gpttg=0
                 term=1
                 return
              endif
              store .f. to corr
              exit
               endif lec=lecs .and. suit='S'
***********fin ajout***************************************
               num=0
               loop
            enddo while mod
          endif rep = 'O'
         endif l>18
****chargement de l'ecran****
         if fin=1
            store .f. to corr
            exit
         endif
         select f
         goto lec
         gref=f->reft
         gdes=substr(f->lbrt,1,12)
         gstk=f->qskt
         gliv=f->qlvt
         gpnt=f->punt
         gptt=f->pgnt
         suit=f->cval
         @l,1 say lec pict '@z 999'
         @l,5 say gref
         @l,22 say gdes
         @l,35 say gstk pict '@z 999999'
         @l,43 say gliv pict '@z 999999'
         @l,51 say gpnt pict '@z 99999,999'
         @l,64 say gptt pict '@z 999999,999'
         @l,77 say suit
      enddo while lec <= ecr
enddo while corr
return
******fin correction bon de livraison******
procedure finbl
******debut fin bon de livraison******
   @6,0 clear
   @7,1 say 'T O T A L  G E N E R A L:'
   @7,27 say gpttg pict '@z 999999,999'
   @9,0 to 18,79 double
   store .t. to trbl2
   do while trbl2
      @ 10,3 say 'Remise:' get grem pict '@Z 99.99'
      @ 10,16 say '%'
      read
      rep=' '
      @23,0 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
      read
      @23,0
      rep=upper(rep)
      if rep='C'
         loop
       else
        if rep='Q'
           term=1
           return
         endif
      endif
      @ 10,11 say grem pict '@z 99.99'
      if grem=0.00
         @10,20 get gmrem pict '@z 99999999'
         read
         if gmrem > gpttg
            @23,0 say 'erreur remise > total'
            loop
          endif
	  if gmrem > 0 .and. tva1 > 0 .and. tva2 > 0 .and. tva3 > 0
             @ 23,0 say 'procedure incorrecte il faut passer deux factures'
             loop
          endif
*          if tva1 > 0
*            if gmrem > tva1
*               @23,0 say 'remise > montant tva17%'
*               loop
*            endif
*          endif
*          if tva2 > 0
*             if gmrem > tva2
*                @23,0 say 'remise > montant tva29%'
*                loop
*             endif
*          endif
      else
         gmrem = gpttg*grem/100
         gmrem=round(gmrem,0)
      endif
      @10,20 say gmrem pict '@z 99 999,999'
      gpnt=gpttg-gmrem
      if grem > 0.00
         tva1s=tva1*grem/100
	 tva2s=tva2*grem/100
	 tva3s=tva3*grem/100
         if tva1 > 0
	    tva1=tva1-tva1s
	    gptt17 = gptt17 - ( gptt17 * ( grem/100 ))
         endif
         if tva2 > 0
	    tva2=tva2-tva2s
	 gptt29 = gptt29 - ( gptt29 * ( grem/100 ))
	 endif
	 if tva3 > 0
	    tva3=tva3-tva3s
	 gptt06 = gptt06 - ( gptt06 * ( grem/100 ))
	 endif
      else
         if gmrem > 0
            if tva1 > 0
               tva1s=gmrem*17/100
               tva1=gpnt*17/100
            endif
            if tva2 > 0
                tva2s=gmrem*29/100
               tva2=gpnt*29/100
	    endif
	    if tva3 > 0
		tva3s=gmrem*6/100
		tva3=gpnt*6/100
	    endif
         endif
      endif
      if cltva=0
         tva1=0
	 tva2=0
	 tva3=0
      endif
     tva1=round(tva1,0)
     tva2=round(tva2,0)
     tva3=round(tva3,0)
      gpnt=gpnt+tva1+tva2+tva3
      @ 11,03 say 'Tva06%:'
      @ 11,22 say 'Tva17%:'
      @ 11,42 say 'tva29%:'
      @ 11,11 say tva3 pict '@z 99 999,999'
      @ 11,30 say tva1 pict '@z 99 999,999'
      @ 11,50 say tva2 pict '@z 99 999,999'
      @ 13,03 say 'Net a payer:'
      @ 13,16 say  gpnt pict '@z 999 999,999'
      store .t. to cnpy
      do while  cnpy
         @ 14,3  say 'Mode de Payement:' get gmpy
         @ 15,3  say 'Pris par:        ' get pris
         read
         @ 23,0
         exit
      enddo
exit
enddo
return
******fin fin de bon de livraison******
procedure entete
*******entete facturation**************
?
?
?
?
?
?
?
?
?
?
?
?
*?space(55)
*?space(47)
?space(30)
@prow(),pcol() say chr(27)+"E"+"BON DE LIVRAISON Nø :"+chr(27)+"F"+"  "
@prow(),pcol() say a->numbf
?
?
?space(05)
??"CODE CLIENT : "
??a->cdclf
??" "
??gclcl
??space(22)
??a->nmclf
?space(05)
??"BON DE CDE  : "
*if len(trim(a->nmbcf)) > 0
   ??a->nmbcf
   ??space(20)
   ??c->adre
   ?space(05)
??"DATE   CDE  : "
   ??a->datcf
*endif
*??space(40)
*??c->adre
?space(49)
??c->vill
?space(49)
@prow(),pcol() say c->cpo pict '@z 9999'
?
?space(05)+"DATE  : "
??DATE()
?
?
?
?
?
?
*?space(7)
*??date()
*??space(6)
*??a->numbf
*??space(7)
*??a->cdclf
*??' '
*??gclcl
*??space(5)
*if len(trim(a->nmbcf)) > 0
*   ??a->nmbcf
*   ??space(8)
*   ??a->datcf
*endif
return
procedure majf
*******maj des fichiers facturation*******
dats=date()
indm=1
select b
replace nblpft with nblpft+1
select f
goto 1
select a
append blank
replace numbf with gnmbl,datef with date(),cdclf with gcdcl
replace clclf with gclcl,nmbcf with ncom
replace datcf with dtcom,nmclf with nprn,frtv1 with tva1,frtv2 with tva2
replace fremf with grem,mtrmf with gmrem,mttff with gpttg
replace mtntf with gpnt,mpayf with gmpy,mppar with pris,mtdpf with mntreg
replace nmblf with ecr,mtavr with 0,mtavc with mntreg
replace frtv3 with tva3
replace frtv0 with tva0
replace mtf17 with gptt17
replace mtf29 with gptt29
replace mtf06 with gptt06
select c
seek gcdcl
if eof()
   rep=' '
   @ 23,0 say 'ProblŠme Technique Client' get rep
   read
   term=1
   return
endif
replace chafec with chafec+gpnt
replace payep with payep-mntrep,payec with payec-mntrec+mntreg
store .t. to maj
do while maj
   if indm > ecr
      exit
   endif
   select f
   if cval='A'
      skip
      indm=indm+1
      loop
   endif
   select d
   seek f->reft
   if eof()
      rep=' '
      @23,0 say 'ProblŠme Technique Article' get rep
      read
      term=1
      return
   endif
   replace qtestk with qtestk-f->qlvt
   select e
   append blank
   replace numbf with gnmbl,natdf with 'F',refrf with f->reft
   replace qtevf with f->qlvt,prvef with f->punt
   if cltva=1
      replace ctvaf with f->ctvt
   else
      replace ctvaf with 0
   endif
   indm=indm+1
   if indm > ecr
      exit
   else
      select f
      skip
   endif
enddo
indm=1
sele b
use
use msfmvt
sele f
go top
store .t. to majm
do while majm
   if indm > ecr
      exit
   endif
   select f
   if cval='A'
      skip
      indm=indm+1
      loop
   endif
   select d
   seek f->reft
   if eof()
      rep=' '
      @23,0 say 'ProblŠme Technique Article' get rep
      read
      term=1
      return
   endif
xx=year(a->datef)
xx=str(xx)
xx=subs(xx,4,2)
xx=val(xx)
sele b
append blank
replace lg with 0,numb with space(8),numf with a->numbf
replace codp with 'S',numa9 with f->reft,jj with day(a->datef)
replace mm with month (a->datef),aa with xx
replace qte with f->qlvt,aprev with d->prrev,apven with d->prven
replace prev with d->prrev,pven with d->prven,sold with d->qtestk
sele f
skip
if eof()
   exit
endif
indm=indm+1
loop
enddo
sele b
use
use fichpft
return
procedure dcdcl
********decodification de chiffres en lettres********
select b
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
***************fin procf****************
