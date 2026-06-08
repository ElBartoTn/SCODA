****debut proca**************fichier procedure avoirs*******
procedure corbla
******debut correction bon d'avoir******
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
      @2,22 say 'ENREGISTREMENT  des  A V O I R S'
      @4,46 say 'Av. Num:'
      @4,55 say gnmbl
      @5,0 say 'Code Client:'
      @5,13 say a->cdclf
      @5,20 say a->clclf
      @5,22 say 'Nom Client:'
      @5,35 say a->nmclf
      @5,46 say 'Fc. Num:'
      @5,55 say reff
      @5,66 say 'Date:'
      @5,72 say a->datef
      @7,1  say "Lig"
      @7,6  say 'Ref'
      @7,22 say 'Designation'
      @7,36 say 'Q.liv'
      @7,44 say 'Q.avr'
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
	       gavr=qlvt
	       suit=cval
	       gpnt=punt
	       gliv=qskt
	       if suit <> 'A'
		  gpttg=gpttg-pgnt
		  if ctvt = 1
                     tva1=tva1-pgnt*19/100
		  else
		     if ctvt = 2
                        tva2=tva2-pgnt*30/100
		  else
		     if ctvt=3
                        tva3=tva3-pgnt*7/100
		  else
		     if ctvt=4
                        tva4=tva4-pgnt*13/100

		  else
		     if ctvt=0
			tva0=0
		     endif
		   endif
		  endif
		 endif
		endif
	       endif
	       do while  .t.
		  @mlig,43 get gavr pict '@z 999999'
		  read
		  @mlig,43 say gavr pict '@z 999999'
		  if gavr=0
		     @23,0 say 'Qte avoir doit exister'
		     loop
		  endif
		  if gavr < 0
		     @23,0 say 'Qte avoir doit etre > 0'
		     loop
		  endif
		  if gavr > gliv
		     @23,0 say 'Qte avoir > Qte livr‚e'
		     loop
		  endif
		  gptt=gavr*gpnt
		  if ctvt = 1
                     tva1=tva1+gptt*19/100
		     gptt17 = gptt17 + gptt
		     else
			if ctvt = 2
                           tva2=tva2+gptt*30/100
		     gptt29 = gptt29 + gptt
		     else
			if ctvt=3
                           tva3=tva3+gptt*7/100
		     gptt06 = gptt06 + gptt
		     else
			if ctvt=4
                           tva4=tva4+gptt*13/100
		     gptt10 = gptt10 + gptt

		     else
			if ctvt=0
			   tva3=0
		    gptt00=gptt00+gptt
		    endif
		    endif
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
                        tva1=tva1-gptt*19/100
			gptt17=gptt17-gptt
		     else
			if ctvt = 2
                           tva2=tva2-gptt*30/100
		    gptt29=gptt29-gptt
		    else
			if ctvt=3
                            tva3=tva3-gptt*7/100
		    gptt06=gptt06-gptt
		    else
			if ctvt=4
                            tva4=tva4-gptt*13/100
		    gptt10=gptt10-gptt

		    else
			if ctvt=0
			    tva0=0
		    gptt00=gptt00-gptt
		    endif
		    endif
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
		  replace qlvt with gavr,pgnt with gptt,cval with suit
		  if suit = 'A'
		     gpttg=gpttg-gptt
		     if ctvt = 1
                        tva1=tva1-gptt*19/100
		     gptt17=gptt17-gptt
		     else
			if ctvt = 2
                           tva2=tva2-gptt*30/100
		     gptt29=gptt29-gptt
		     else
			if ctvt=3
                           tva3=tva3-gptt*7/100
		     gptt06=gptt06-gptt
		     else
			if ctvt=4
                           tva4=tva4-gptt*13/100
		     gptt10=gptt10-gptt
		      endif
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
		     refef=reff+'F'+gref
		     select e
		     set order to 2
		     seek refef
		     if .not. found()
			@23,0 say 'reference inexistante dans la facture'
			loop
		     endif
		     gliv=qtevf
		     gpnt=prvef
		     @l,22 say gdes
		     @l,35 say gliv picture '@z 999999'
		     @l,51 say gpnt picture '@z 99999,999'
		     @l,43 get gavr picture '@z 999999'
		     read
		     @L,43 say gavr pict '@z 999999'
		     if gavr=0
			@23,0 say 'Qte avoir doit exister'
			loop
		     endif
		     if gavr < 0
			@23,0 say 'Qte avoir doit etre > 0'
			loop
		     endif
		     if gavr > gliv
			@23,0 say 'Qte avoir > Qte livr‚e'
			loop
		     endif
		     gptt=gavr*gpnt
		     if d->ctva = 1
                        tva1=tva1+gptt*19/100
		     else
			if d->ctva = 2
                           tva2=tva2+gptt*30/100
		     else
			if d->ctva=3
                           tva3=tva3+gptt*7/100
		     else
			if d->ctva=4
                           tva4=tva4+gptt*13/100
		    endif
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
                          tva1=tva1-gptt*19/100
		       else
			  if ctva = 2
                             tva2=tva2-gptt*30/100
		       else
			  if ctva=3
                             tva3=tva3-gptt*7/100
		     else
			if ctva=4
                           tva4=tva4+gptt*13/100
			endif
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
		   replace reft with gref,lbrt with d->desig,qskt with gliv,qlvt with gavr
		   replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva
		   ecr=ecr+1
		   if suit ='A'
		      gpttg=gpttg-gptt
		      if ctvt = 1
                         tva1=tva1-gptt*19/100
		      else
			 if ctvt = 2
                            tva2=tva2-gptt*30/100
		      else
			 if ctvt=3
                            tva3=tva3-gptt*7/100
		     else
			if ctva=4
                           tva4=tva4+gptt*13/100
		       endif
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
	 gliv=f->qskt
	 gavr=f->qlvt
	 gpnt=f->punt
	 gptt=f->pgnt
	 suit=f->cval
	 @l,1 say lec pict '@z 999'
	 @l,5 say gref
	 @l,22 say gdes
	 @l,35 say gliv pict '@z 999999'
	 @l,43 say gavr pict '@z 999999'
	 @l,51 say gpnt pict '@z 99999,999'
	 @l,64 say gptt pict '@z 999999,999'
	 @l,77 say suit
      enddo while lec <= ecr
enddo while corr
return
******fin correction bon d'avoir******
procedure finbla
******debut fin bon d'avoir******
   @6,0 clear
   @7,1 say 'T O T A L  G E N E R A L:'
   @7,27 say gpttg pict '@z 999999,999'
   @9,0 to 20,79 double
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
	  if gmrem > 0 .and. tva1 > 0 .and. tva2 > 0
	     @ 23,0 say 'procedure incorrecte il faut passer deux avoirs'
	     loop
	  endif
*          if tva1 > 0
*             if gmrem > tva1
*                @23,0 say 'remise > montant tva17%'
*                loop
*             endif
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
	 tva4s=tva4*grem/100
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
	 if tva4 > 0
	    tva4=tva4-tva4s
	 gptt10 = gptt10 - ( gptt10 * ( grem/100 ))
	 endif

      else
	 if gmrem > 0
	    if tva1 > 0
               tva1s=gmrem*19/100
               tva1=gpnt*19/100
	    endif
	    if tva2 > 0
               tva2s=gmrem*30/100
               tva2=gpnt*30/100
	    endif
	    if tva3>0
               tva3s=gmrem*7/100
               tva3=gpnt*7/100
	    endif
	    if tva4>0
               tva4s=gmrem*13/100
               tva4=gpnt*13/100
	    endif

	 endif
      endif
      if extva=0
	  tva1=0
	  tva2=0
	  tva3=0
	  tva4=0
      endif
      tva1=round(tva1,0)
      tva2=round(tva2,0)
      tva3=round(tva3,0)
      tva4=round(tva4,0)
      gpnt=gpnt+tva1+tva2+tva3+tva4+timbres
   @ 11,03 say "Base H.T :"
   @ 12,03 say "Base  6% :"
   @ 13,03 say "Base 18% :"
   @ 14,03 say "Base 29% :"
   @ 15,03 say "Base 10% :"
   @ 12,30 say 'Tva06%:'
   @ 13,30 say 'Tva18%:'
   @ 14,30 say 'tva29%:'
   @ 15,30 say 'tva10%:'
   @ 12,53 say 'Tot.Tva----> :'
   @ 13,53 say 'Major Tva 25%:'
   @ 16,03 say "Timbres :"
   do color with "I"
   @ 12,38 say tva3 pict '@z 99 999,999'
   @ 13,38 say tva1 pict '@z 99 999,999'
   @ 14,38 say tva2 pict '@z 99 999,999'
   @ 15,38 say tva4 pict '@z 99 999,999'
   @ 11,15 say gptt00 pict '@z 99 999,999'
   @ 12,15 say gptt06 pict '@z 99 999,999'
   @ 13,15 say gptt17 pict '@z 99 999,999'
   @ 14,15 say gptt29 pict '@z 99 999,999'
   @ 15,15 say gptt10 pict '@z 99 999,999'
   @ 16,15 say timbres pict '@z 99 999,999'
   tottva=0
   tottva=tva1+tva2+tva3+tva4
   @ 12,68 say tottva pict '@z 99 999,999'
   waugtva=0
   if faugtva > 0
   waugtva = (tottva*25)/100
   waugtva=round(waugtva,0)
   gpnt=gpnt+waugtva
   endif
   @13,68 say waugtva pict '@z 99 999,999'
   @ 16,30 say 'Net A:'
   @ 16,38 say  gpnt pict '@z 999 999,999'
      store .t. to cnpy
      do while  cnpy
	 do color with "F"
	 @ 17,3  say 'Mode de Payement:'
	 @ 17,22 say gmpy
	 @ 18,3  say 'Mis par:         ' get pris
	 read
	 @ 23,0
	 exit
      enddo
exit
enddo
return
******fin fin de bon d'avoir******
procedure entetea
*******entete avoir**************
?
?chr(27)+"E"+chr(27)+"G"+chr(27)+chr(87)+"1"+chr(14)+" SCODA "+chr(27)+"H"+chr(27)+chr(87)+"0"+chr(20)+" SARL."+chr(27)+"F"
?" SOCIETE  DE  COMMERCE  DE  GROS     "
?"        M.F : 046790/Q"
?"Route du Kef KM5-Rue 4267 Nø 25   "
?"T‚l: 610.054 - Fax: 610.686 "
?space(27)
@PROW(),PCOL() SAY CHR(27)+"E"+"AVOIR NO :"+CHR(27)+"F"+" "
@PROW(),PCOL() SAY GNMBL
@PROW(),PCOL() SAY " / "
@PROW(),PCOL() SAY CHR(27)+"E"+"FACTURE NO :"+CHR(27)+"F"+" "
@PROW(),PCOL() SAY A->NUMBF
@PROW(),PCOL() SAY " "
?SPACE(44)
?
?SPACE(05)+"CODE CLIENT :"
??GCDCL
??"  "
??SPACE(25)
??NOMC
?SPACE(04)
??SPACE(40)
??VADRE
?SPACE(44)
??VVILL
?space(50)
@prow(),pcol() say vcpo pict '@z 9999'
?
?SPACE(10)
??DATE()
?
?
?
?
?
   l196=replicate(chr(196),80)
   l197="ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿"
   l198="³  CODE  ³      D E S I G N A T I O N    ³ QTE ³ P.U.H.T ³ P.T.H.T ³ P.V.DET ³"
   l199="ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ´"
      @prow(),1 say l197
      ?
      @prow(),1 say l198
      ?
      @prow(),1 say l199
return
procedure majfa
*******maj des fichiers avoir*******
dats=date()
indm=1
select b
use
use fichpft
goto 1
replace nbapft with nbapft+1
if nat = 'D'
   select f
   goto 1
else
   gpnt=totp
endif
select a
gcdcl=cdclf
nomc=nmclf
gmpy=mpayf
replace mtavr with gpnt
use
use favr index favr1,favr2,favr3
if nat = 'G'
   gpnt=totp
   gpttg=totp
   tva1=0
   tva2=0
endif
append blank
replace numba with gnmbl,numbf with reff,datea with date()
replace nmbla with ecr,mtnta with gpnt,mispa with pris
replace mttav with gpttg,frtv1 with tva1,frtv2 with tva2
replace frema with grem,mtrma with gmrem
replace frtv3 with tva3
replace frtv0 with tva0
replace frtv4 with tva4
replace mtf17 with gptt17
replace mtf29 with gptt29
replace mtf06 with gptt06
REPLACE MTF00 WITH GPTT00
replace mtf10 with gptt10
replace frtimbre with timbres
replace augtva with waugtva
select b
use msfcli index msfcli
seek gcdcl
if eof()
   rep=' '
   @ 23,0 say 'ProblŠme Technique Client' get rep
   read
   term=1
   return
endif
vadre=adre
vcpo=cpo
vvill=vill
replace avrec with avrec+gpnt
do while nat='D'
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
   replace qtestk with qtestk+f->qlvt
   select e
   append blank
   replace numbf with gnmbl,natdf with 'A',refrf with f->reft
   replace qtevf with f->qlvt,prvef with f->punt,ctvaf with f->ctvt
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
xx=year(a->datea)
xx=str(xx)
xx=subs(xx,4,2)
xx=val(xx)
sele b
append blank
replace lg with 0,numb with space(8),numf with a->numba
replace codp with 'E',numa9 with f->reft,jj with day(a->datea)
replace mm with month (a->datea),aa with xx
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
procedure dcdcla
********decodification de chiffres en lettres********
select b
use
use dcdcl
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
CMILL=SUBSTR(MF,7,1)
cmill1=VAL(cmill)
dmill=substr(mf,8,2)
dmill1=VAL(dmill)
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
     IF CMILL1 > 1
	 GOTO CMILL1
	 ZF1=UPPER(LNUMERO)
	 ZF =TRIM(ZF1)
	 LIB=LIB+" "+ZF+" CENTS"
     ELSE
	 LIB = LIB+" CENT"
     ENDIF


      IF DMILL1 > 1
	   GOTO DMILL1
	   ZF1=UPPER(LNUMERO)
	   ZF =TRIM(ZF1)
	   LIB=LIB+" "+ZF+" MILLIMES ./."
      ELSE
	   LIB=LIB+" MILLIMES ./."
      ENDIF
 ENDIF
libf=lib
***************fin procf****************
