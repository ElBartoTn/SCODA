*********************************
* enregistrements des avoirs    *
* nom du programme avoir        *
* date 22/09/1988               *
*********************************
set procedure to proca
select a
use ffact index fnfact,fdfact,fcfact
select d
use msfart index msfart
select e
use fmact index fmact1,fmact2
select f
use ftrav
store .t. to trait
do while trait
   select b
   use fichpft
   select f
   delete all
   pack
   gclcl=' '
   gcdcl=0
   totp=0
   ecr=0
   pris=space(30)
   libf=space(75)
   nomc=space(30)
   vadre=space(30)
   vvill=space(15)
   vcpo=0
   numf=0
   annf=0
   spc='/'
   mis=space(30)
   gmrem=0
   grem=0.00
   term=0
   EXTVA=0
   timbres=0
   faugtva=0
   waugtva=0
   gmpy=space(30)
   clear
   @5,0 to 16,79 double
   @ 7,22 say 'REEDITION    DES   A V O I R S'
   @ 10,11 say 'Avoir / Facture Numero : '
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
   store .t. to excli
   do while excli
	@ 10,41 get numf pict '@z 999999'
	@ 10,47 say spc
	@ 10,48 get annf pict '@z 99'
	clear gets
	@ 10,41 get numf pict '@z 999999'
	read
	@ 23,0
	if numf=0
	   close data
	   return
	endif
	@ 10,48 get annf pict '@z 99'
	read
	@ 23,00
	@ 10,41 say numf pict '@z 999999'
	@ 10,48 say annf pict '@z 99'
	gnum=str(numf)
	numfa=substr(gnum,5,6)
	gannf=str(annf)
	annfa=substr(gannf,9,2)
	reff=numfa+spc+annfa
	select a
	seek reff
	if .not. found()
	   @ 23,0 say 'facture inexistante'
	   loop
	endif
        if mtavr = 0
           @23,0 say 'avoir sur cette facture inexistant'
	   loop
	endif

	gmpy=mpayf
	grem=fremf
	gcdcl=cdclf
	gclcl=clclf
	mntf=mtntF
	datf=dateF
	timbres=frtimbre
	faugtva=augtva
        use
   use msfcli index msfcli
   seek a->cdclf
   if .not. found()
      @23,0 say 'probleme tech. client'
      close data
      close proc
      return
   endif


	rep=' '
	@ 23,0 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
	 read
	     @23,0
	     rep=upper(rep)
	     if rep='C'
		loop
	     endif
	     if rep='Q'
		close data
		return
	     endif
	     nats=' '
	     nat='D'
	     do while .not. nats $ 'dD'
		@ 11,11 say 'Nature avoir:' get nat
		@ 23,0 say 'D  =  Detaill‚'
		read
		@ 23,0
		nat=upper(nat)
		nats=nat
	     enddo
	     if nat = 'D'
		@ 12,11 say '                                      '
	     endif
	     do while nat = 'G'
		@ 12,11 say 'Montant:' get totp pict '@z 999 999,999'
		read
		@ 23,0
		exit
	     enddo   
	     rep=' '
	     @ 23,0 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
	     read
	     @23,0
	     rep=upper(rep)
	     if rep='C'
		loop
	     endif
	     if rep='Q'
		close data
		return
	     endif
	     if nat = 'G'
		if totp > mntf
		   @ 23,0 say 'Montant Avoir > Montant Facture'
		   @ 23,33 say 'Montant facture ='
		   @ 23,51 say mntf pict '@z 999 999,999'
		   loop
		endif
	     endif
	     exit
	    enddo excli
   gnmbl1= b->nbapft+1
   gnmbl=str(gnmbl1,6)+substr(b->annpft,1,3)
   select b
   use
   use msfcli index msfcli
   seek a->cdclf
   if .not. found()
      @23,0 say 'probleme tech. client'
      close data
      close proc
      return
   endif
   extva=tva
   if nat = 'D'
   clear
   @1,0 to 3,13
   @6,0 to 23,79 double
   @19,0  SAY CHR(204)+REPLICATE(CHR(205),78)+CHR(185)
   @21,0  SAY CHR(204)+REPLICATE(CHR(205),78)+CHR(185)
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
   @5,0 say 'Client :'
   @5,13 say a->cdclf
   @5,20 say a->clclf
   @5,22 say 'R.Social  :'
   @5,35 say a->nmclf
   @5,47 say 'F.Num:'
   @5,56 say reff
   @5,67 say 'Date:'
   @5,72 say a->datef
   @7,1  say "Lig"
   @7,6  say 'Ref'
   @7,22 say 'Designation'
   @7,36 say 'Q.liv'
   @7,44 say 'Q.avr'
   @7,53 say 'P.unt'
   @7,64 say 'P.tot'
   @7,75 say 'Suit'
   @22,36 say 'T O T A L  G E N E R A L:'
   l=9
   ecr=0
   fin=0
   gref=space(16)
   gavr=0
   gpttg=0
   tva0=0
   tva1=0
   tva2=0
   tva3=0
   tva4=0
   tva0s=0
   tva1s=0
   tva2s=0
   tva3s=0
   tva4s=0
   gptt17=0
   gptt29=0
   gptt06=0
   gptt00=0
   gptt10=0
   tva1=0
   tva2=0
   tva1s=0
   tva2s=0
   tva3s=0
   tva4s=0
   ind=0
   lig=1
   select f
do while l <=19
      @l,1 say lig pict '@z 999'
      @L,5 get gref
      if ind=0
	 @24,0 say 'Tapez la reference demand‚e ou espaces pour quitter'
      endif
      read
      ind=0
      @24,0
      @l,5 say gref
      if len(trim(gref))=0
	 exit
      endif
      ind=1
      err=0
      cmp=0
      if lig > 1
	 select f
	 goto 1
      endif
      do while lig > 1
	 if gref=reft
	    @24,0 say 'reference deja saisie'
	    err=1
	    exit
	 endif
	 cmp=cmp+1
	 if cmp < ecr
	    skip
	    loop
	 endif
	 exit
      enddo lig>1
      if err=1
	 loop
      endif
      select d
      seek gref
      if .not. found()
	  @24,0 say 'reference erron‚e'
	  loop
      endif
      LIB1=SPACE(30)
      gdes=substr(desig,1,12)
      LIB1=DESIG
      @20,05 SAY "Lib. Article : "
      @20,22 SAY LIB1
      refef=reff+'F'+gref
      select e
      set order to 2
      seek refef
      if .not. found()
	 @24,0 say 'reference inexistante dans la facture'
	 loop
      endif
      gliv=qtevf
      gpnt=prvef
      @l,22 say gdes
      @20,05 SAY "Lib. Article : "
      @20,22 SAY LIB1
      @l,35 say gliv picture '@z 999999'
      @l,51 say gpnt picture '@z 99999,999'
      @l,43 get gavr picture '@z 999999'

      read
      @L,43 say gavr pict '@z 999999'
      if gavr=0
	 @24,0 say 'Qte avoir doit exister'
	 loop
      endif
      if gavr < 0
	 @24,0 say 'Qte avoir doit etre > 0'
	 loop
      endif
      if gavr > gliv
	 @24,0 say 'Qte avoir > Qte livr‚e'
	 loop
      endif
      gptt=gavr*gpnt
      if ctvaf = 1
	 tva1=tva1+gptt*18/100
	 gptt17=gptt17+gptt
      else
	 if ctvaf = 2
	    tva2=tva2+gptt*29/100
	    gptt29=gptt29+gptt
      else
	 if ctvaf = 3
	    tva3=tva3+gptt*6/100
	    gptt06=gptt06+gptt
      else
	 if ctvaf = 4
	    tva4=tva4+gptt*10/100
	    gptt10=gptt10+gptt

      else
	 if ctvaf = 0
	     tva0=0
	gptt00=gptt00+gptt
	endif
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
	 @24,0 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite [F] =Fin'
	 read
	 suit=upper(suit)
	 @l,77 say suit
	 @24,0
      enddo while .not. suit $ 'ACQSF'
	 if suit = 'C'
	    gpttg=gpttg-gptt
	    if ctvaf = 1
	       tva1=tva1-gptt*18/100
	       gptt17=gptt17-gptt
	    else
	       if ctvaf = 2
		  tva2=tva2-gptt*29/100
		  gptt29=gptt29-gptt
	    else
	       if ctvaf = 3
		  tva3=tva3-gptt*6/100
		  gptt06=gptt06-gptt
	    else
	       if ctvaf = 4
		  tva4=tva4-gptt*10/100
		  gptt10=gptt10-gptt

	    else
	       if ctvaf = 0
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
	    exit
	 endif
	 select f
	 append blank
	 replace reft with gref,lbrt with d->desig,qskt with gliv,qlvt with gavr
	 replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with e->ctvaf
	 ecr=ecr+1
	 if suit ='A'
	    gpttg=gpttg-gptt
	    if ctvt = 1
	       tva1=tva1-gptt*18/100
	       gptt17=gptt17-gptt
	    else
	       if ctvt = 2
		  tva2=tva2-gptt*29/100
	       gptt29=gptt29-gptt
	    else
	       if ctvt = 3
		  tva3=tva3-gptt*6/100
	       gptt06=gptt06-gptt
	    else
	       if ctvt = 4
		  tva4=tva4-gptt*10/100
	       gptt10=gptt10-gptt

	    else
	       if ctvt = 0
		  tva0=0
	       gptt00=gptt00-gptt
	    endif
	   endif
	  endif
	 endif
	endif
       endif
	 @ 22,64 say gpttg pict '@z 999999,999'
	 if suit ='F'
	    fin=1
	    exit
	 endif
	 l=l+1
	 lig=lig+1
	 gref=space(16)
	 gavr=0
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
	 enddo while eff
   enddo l<=19
   if gpttg=0
      term=1
   endif
   if term=1
      loop
   endif
store .t. to majbl
do while majbl
   do finbla
   if term=1
      exit
   endif
   rep=' '
   @ 24,0 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
   read
   @24,0
   rep=upper(rep)
   if rep = 'C'
      gpnt=gpttg-gmrem
      if tva1 > 0
	 tva1=tva1-tva1s
      endif
      if tva2 > 0
	 tva2=tva2-tva2s

      endif
      if tva3>0
	 tva3=tva3-tva3s
      endif
      if tva4>0
	 tva4=tva4-tva4s
      endif

      do corbla
      if term = 1
	 exit
      endif
      loop
   endif
   if rep ='Q'
      term=1
      exit
   endif
   np=gpnt
   do dcdcla
   do majfa
   exit
enddo majbl
endif nat = 'D'
if nat = 'G'
   np=totp
   do dcdcla
   do majfa
endif
clear
if term = 0
 store .t. to edit
 do while edit
   clear
   @10,17 say '****************************************************'
   @11,17 say '*                                                  *'
   @12,17 say '*       s.v.p. alimentez votre imprimante          *'
   @13,17 say '*                                                  *'
   @14,17 say '* en cas de problŠme tapez [A] pour annuler        *'
   @15,17 say '*                                                  *'
   @16,17 say '****************************************************'
   rep=' '
   @14,62 get rep
   read
   rep=upper(rep)
   if rep = 'A'
      exit
   endif
   clear
   @10,17 say '****************************************************'
   @11,17 say '*                                                  *'
   @12,17 say '*             P  A  T  I  E  N  T  E  Z            *'
   @13,17 say '*                                                  *'
   @14,17 say '*           E D I T I O N  E N  C O U R S          *'
   @15,17 say '*                                                  *'
   @16,17 say '****************************************************'
   if nat='D'
      totp=0
      lige=0
   endif
   lec=1
   l199="ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ´"
   l200="ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÙ"
   l=0
   set device to print
   set print on
   set console off
   do entetea
*   if nat = 'D'
     select f
     goto 1
*   endif
      do while lec <= ecr
      if f->cval = 'A'
	 lec=lec+1
	 if lec <= ecr
	    skip
	    loop
	 else
	    exit
	 endif
      endif
      lige=lige+1
      ?
      @prow(),1 say chr(179)
      @prow(),2 say substr(F->reft,1,08)
      @prow(),10 say chr(179)
      @prow(),11 say substr(F->lbrt,1,31)
      @PROW(),42 say chr(179)
      @prow(),43 say F->qlvt pict '@z 99999'
      @prow(),48 say chr(179)
      @prow(),49 say F->punt pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say F->pgnt pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),69 say F->cdet pict '@z 99999,999'
      @prow(),78 say chr(179)
*      if f->ctvt = 0
*        gptt00 = gptt00+f->pgnt
*      endif
*      if f->ctvt = 3
*         gptt06=gptt06+f->pgnt
*      endif
*      if f->ctvt = 2
*         gptt29=gptt29+f->pgnt
*      endif
*      if f->ctvt = 1
*         gptt17=gptt17+f->pgnt
*      endif
      totp=totp+f->pgnt
      lec=lec+1
      if lec > ecr
	 exit
      endif
      skip
      l=l+1
   enddo
   ?
   @prow(),1 say l199
   if A->fremA > 0 .or. A->mtrmA > 0
	     lige=lige+1
	     ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say totp pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " REMISE  "
      @prow(),30 say A->fremA pict '@z 99.99'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say A->mtrmA pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
	  if A->mtrmA > 0
	  ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say A->mtrmA pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
	     ?
      @prow(),1  say l199
	  endif
	  netf =0
	  netf=totp-A->mtrmA
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " NET FACTURE  "
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say netf pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
      if a->frtv3 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '06.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say gptt06 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->frtv3 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
      if a->frtv1 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '18.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say gptt17 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->FRTV1 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
      if a->frtv2 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '29.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say gptt29 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->FRTV2 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
      if a->frtv4 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '10.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say gptt10 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->FRTV4 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
	 if a->frtimbre > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " TIMBRES  "
	    @prow(),30 say '     '
	    @prow(),36 say " "
	    @prow(),42 say chr(179)
	    @prow(),48 say chr(179)
	    @prow(),58 say chr(179)
	    @prow(),59 say a->frtIMBRE pict '@z 99999,999'
	    @prow(),68 say chr(179)
	    @prow(),78 say chr(179)
	 endif
	 if a->augtva > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " AUGMENT/ TVA / 25% "
	    @prow(),42 say chr(179)
	    @prow(),48 say chr(179)
	    @prow(),58 say chr(179)
	    @prow(),59 say a->AUGTVA pict '@z 99999,999'
	    @prow(),68 say chr(179)
	    @prow(),78 say chr(179)
	 endif


      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " NET  A  PAYER  "
      @PROW(),42 say chr(179)
      @PROW(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say a->mtntA pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
      ?
      @prow(),1 say l200
      ?
      ?
      ?"  ARRETEE LA PRESENTE FACTURE D'AVOIR A LA SOMME DE :"
      ?
      ?CHR(27)+"E"+libf+CHR(27)+"F"
*   else  ****nat='d'****
*      ?
*      ?
*      ?space(55)
*   endif nat = 'D'
* enddo
      set print off
      set device to screen
      rep=' '
      do while .not. rep $ 'ON'
	 clear
	 @23,0 say "Voulez Vous Re‚diter l' Avoir (O/N):" get rep
	 read
	 rep=upper(rep)
      enddo
      if rep ='O'
	 loop
      else
	 exit
      endif
 enddo while edit
endif
close data
select a
use ffact index fnfact,fdfact,fcfact
select d
use msfart index msfart
select e
use fmact index fmact1,fmact2
select f
use ftrav
enddo trait
close procedure
return
****
***
