*:*********************************************************************
*:
*:Fichier Proc‚dure: PROCBL.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     11:28
*:
*:  Procs & Fncts: CORBL
*:               : FINBL
*:               : ENTETE
*:               : MAJF
*:               : DCDCL
*:
*:   Document‚ le: 04/09/93 at 17:01               FoxDoc  version 1.0
*:*********************************************************************
****debut procf**************fichier procedure facturation*******
*!*********************************************************************
*!
*!      Proc‚dure: CORBL
*!
*!     Appel‚ par: BONLI.PRG                     
*!
*!        Appelle: DATE()         (function  in ?)
*!               : UPPER()        (function  in ?)
*!               : SPACE()        (function  in ?)
*!               : FOUND()        (function  in ?)
*!               : SUBSTR()       (function  in ?)
*!
*!*********************************************************************
procedure corbl
******debut correction bon de livraison******
store .t. to corr
do while corr
   do color with "F"
   CLEAR
   @0,0 to 24,79
   do color with "Y"
   @6,0 to 19,79 double
   @6,79 say "¹"
   @6,0 say "Ì"
   @19,0 say "Ì"
   @19,79 say "¹"
   @8,1 to 8,78
   @7,4 to 18,4
   @7,21 to 18,21
   @7,34 to 18,34
   @7,42 to 18,42
   @7,50 to 18,50
   @7,61 to 18,61
   @7,74 to 18,74
   do color with "F"
   @2,70 say gnmbl
   @5,13 say gcdcl pict '@z 999999'
   @5,20 say gclcl
   @5,40 say gnmcl
   @5,70 say date()
   @3,11 say ncom
   @4,11 say dtcom
   do color with "I"
   @1,22 say 'ENREGISTREMENT des VENTES'
   @2,60 say 'NUMERO  :'
   @3,1 say 'BON CMD :'
   @4,1 say 'DATE CM :'
   @5,1 say 'CLIENT  :'
   @5,22 say 'NOM OU RAISON :'
   do color with "X"
   @7,1  say "Lig"
   @7,6  say 'Ref'
   @7,22 say 'Designation'
   @7,36 say 'Q.stk'
   @7,44 say 'Q.liv'
   @7,53 say 'P.unt'
   @7,64 say 'P.tot'
   @7,75 say 'Suit'
   do color with "I"
   @20,36 say 'T O T A L  G E N E R A L:'
   @20,64 say gpttg pict '@z 999999,999'
   do color with "F"
   l=8
   lec=0
   lecd=1
   lecf=1
   do while lec <= ecr
      do color with "F"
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
	    @ 23,1 say 'voulez vous corriger O/N' get rep
	    read
	    @ 23,1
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
	       @l,77 say ' '
	    enddo while eff
	 endif rep = 'N'
	 ********si rep ='oui'*********
	 if rep = 'O'
	    num=0
	    store .t. to mod
	    do while mod
	       @23,1 say 'Donnez le numero de ligne … corriger ou 0 (zero)' get num pict '@z 999'
	       read
	       @23,1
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
		     @l,77 say ' '
		  enddo while eff
	       endif num = 0
	       if num = 0
		  exit
	       endif
	       if num > lec .or. num > lecf .or. num < lecd
		  rep =' '
		  @23,1 say 'numero incorrecte' get rep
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
                     tva1=tva1-pgnt*19/100
		     gptt17=gptt17-pgnt
		  else
		     if ctvt = 2
                        tva2=tva2-pgnt*30/100
			gptt29=gptt29-pgnt
		     else
			if ctvt = 3
                           tva3 = tva3-pgnt*7/100
			   gptt06=gptt06-pgnt
			else
			if ctvt = 4
                           tva4 = tva4-pgnt*13/100
			   gptt10=gptt10-pgnt
			else
			  
			   if ctvt=0
			      gptt00=gptt00-pgnt
			      endif
			   endif
			endif
		     endif
		  endif
	       endif
	       do while  .t.
		  @mlig,43 get gliv pict '@z 999999'
		  read
		  @mlig,43 say gliv pict '@z 999999'
		  if gliv=0
		     @23,1 say 'Qte livr‚e doit exister'
		     loop
		  endif
		  if gliv < 0
		     @23,1 say 'Qte livr‚e doit etre > 0'
		     loop
		  endif
		  gptt=gliv*gpnt
		  if ctvt = 1
                     tva1=tva1+gptt*19/100
		     gptt17=gptt17+gptt
		  else
		     if ctvt = 2
                        tva2=tva2+gptt*30/100
			gptt29=gptt29+gptt
		     else
			if ctvt = 3
                           tva3=tva3+gptt*7/100
			   gptt06=gptt06+gptt
			else
			if ctvt = 4
                           tva4=tva4+gptt*13/100
			   gptt10=gptt10+gptt
			else
			      
			   if ctvt=0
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
		     @23,1 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite'
		     read
		     suit=upper(suit)
		     @mlig,77 say suit
		     @23,1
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
			   if ctvt = 3
                              tva3=tva3-gptt*7/100
			      gptt06=gptt06-gptt
			   else
			   if ctvt = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctvt=0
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
                  goto lecs
		  replace qlvt with gliv,pgnt with gptt,cval with suit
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
			   if ctvt = 3
                              tva3=tva3-gptt*7/100
			      gptt06=gptt06-gptt
			   else
			   if ctvt = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctvt=0
				 gptt00=gptt00-gptt
				 endif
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
		     @l,77 say ' '
		  enddo wile eff
		  do while l <=19
		     @l,1 say lig pict '@z 999'
		     @l,5 get gref
		     if ind=0
			@23,1 say 'Tapez la reference demand‚e ou espaces pour quitter'
		     endif
		     read
		     ind=0
		     @23,1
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
			   @23,1 say 'reference deja saisie'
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
			@23,1 say 'reference erron‚e'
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
		     @l,43 say gliv pict '@z 999999'
		     if gliv=0
			@23,1 say 'Qte livr‚e doit exister'
			loop
		     endif
		     if gliv < 0
			@23,1 say 'Qte livr‚e doit etre > 0'
			loop
		     endif
		     gptt=gliv*gpnt
		     if ctva = 1
                        tva1=tva1+gptt*19/100
			gptt17 = gptt17 + gptt
		     else
			if ctva = 2
                           tva2=tva2+gptt*30/100
			   gptt29 = gptt29 + gptt
			else
			   if ctva = 3
                              tva3=tva3+gptt*7/100
			      gptt06 = gptt06 + gptt
			   else
			   if ctva = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctva=0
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
			@23,1 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite [F] =Fin'
			read
			suit=upper(suit)
			@l,77 say suit
			@23,1
		     enddo
		     if suit = 'C'
			gpttg=gpttg-gptt
			if ctva = 1
                           tva1=tva1-gptt*19/100
			   gptt17 = gptt17 - gptt
			else
			   if ctva = 2
                              tva2=tva2-gptt*30/100
			      gptt29 = gptt29 - gptt
			   else
			      if ctva = 3
                                 tva3 = tva3-gptt*7/100
				 gptt06 = gptt06 - gptt
			      else
			      if ctva = 4
                                 tva4 = tva4-gptt*13/100
				 gptt10 = gptt10 - gptt
			      else

				 if ctva=0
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
		     append blank
		     replace reft with gref,lbrt with d->desig,qskt with gstk,qlvt with gliv
		     replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva,cdet with d->pvdet
		     ecr=ecr+1
		     if suit ='A'
			gpttg=gpttg-gptt
			if ctvt = 1
                           tva1=tva1-gptt*19/100
			   gptt17 = gptt17 - gptt
			else
			   if ctvt = 2
                              tva2=tva2-gptt*30/100
			      gptt29 = gptt29 - gptt
			   else
			      if ctvt = 3
                                 tva3=tva3-gptt*7/100
				 gptt06 = gptt06 - gptt
			      else
			      if ctvt = 4
                                 tva4=tva4-gptt*13/100
				 gptt10 = gptt10 - gptt
			      else

				 if ctvt=0
				    gptt00=gptt00-gptt
				    endif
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
			@l,77 say ' '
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
*!*********************************************************************
procedure corblMOD
******debut correction bon de livraison******
store .t. to corr
do while corr
   do color with "F"
   CLEAR
   @0,0 to 24,79
   do color with "Y"
   @6,0 to 19,79 double
   @6,79 say "¹"
   @6,0 say "Ì"
   @19,0 say "Ì"
   @19,79 say "¹"
   @8,1 to 8,78
   @7,4 to 18,4
   @7,21 to 18,21
   @7,34 to 18,34
   @7,42 to 18,42
   @7,50 to 18,50
   @7,61 to 18,61
   @7,74 to 18,74
   do color with "F"
   @2,70 say gnmbl
   @5,13 say gcdcl pict '@z 999999'
   @5,20 say gclcl
   @5,40 say gnmcl
   @5,70 say date()
   @3,11 say ncom
   @4,11 say dtcom
   do color with "I"
   @1,22 say 'ENREGISTREMENT des VENTES'
   @2,60 say 'NUMERO  :'
   @3,1 say 'BON CMD :'
   @4,1 say 'DATE CM :'
   @5,1 say 'CLIENT  :'
   @5,22 say 'NOM OU RAISON :'
   do color with "X"
   @7,1  say "Lig"
   @7,6  say 'Ref'
   @7,22 say 'Designation'
   @7,36 say 'Q.stk'
   @7,44 say 'Q.liv'
   @7,53 say 'P.unt'
   @7,64 say 'P.tot'
   @7,75 say 'Suit'
   do color with "I"
   @20,36 say 'T O T A L  G E N E R A L:'
   @20,64 say gpttg pict '@z 999999,999'
   do color with "F"
   l=8
   lec=0
   lecd=1
   lecf=1
   do while lec <= ecr
      do color with "F"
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
	    @ 23,1 say 'voulez vous corriger O/N' get rep
	    read
	    @ 23,1
	    rep=upper(rep)
	 enddo
	 if rep = 'N' .and. fin = 1
	    store .f. to corr
            NATMOD = 0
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
	       @l,77 say ' '
	    enddo while eff
	 endif rep = 'N'
	 ********si rep ='oui'*********
	 if rep = 'O'
	    num=0
	    store .t. to mod
	    do while mod
	       @23,1 say 'Donnez le numero de ligne … corriger ou 0 (zero)' get num pict '@z 999'
	       read
	       @23,1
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
		     @l,77 say ' '
		  enddo while eff
	       endif num = 0
	       if num = 0
		  exit
	       endif
	       if num > lec .or. num > lecf .or. num < lecd
		  rep =' '
		  @23,1 say 'numero incorrecte' get rep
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
                     tva1=tva1-pgnt*19/100
		     gptt17=gptt17-pgnt
		  else
		     if ctvt = 2
                        tva2=tva2-pgnt*30/100
			gptt29=gptt29-pgnt
		     else
			if ctvt = 3
                           tva3 = tva3-pgnt*7/100
			   gptt06=gptt06-pgnt
			else
			if ctvt = 4
                           tva4 = tva4-pgnt*13/100
			   gptt10=gptt10-pgnt
			else
			  
			   if ctvt=0
			      gptt00=gptt00-pgnt
			      endif
			   endif
			endif
		     endif
		  endif
	       endif
	       do while  .t.
		  @mlig,43 get gliv pict '@z 999999'
		  read
		  @mlig,43 say gliv pict '@z 999999'
		  if gliv=0
		     @23,1 say 'Qte livr‚e doit exister'
		     loop
		  endif
		  if gliv < 0
		     @23,1 say 'Qte livr‚e doit etre > 0'
		     loop
		  endif
		  gptt=gliv*gpnt
		  if ctvt = 1
                     tva1=tva1+gptt*19/100
		     gptt17=gptt17+gptt
		  else
		     if ctvt = 2
                        tva2=tva2+gptt*30/100
			gptt29=gptt29+gptt
		     else
			if ctvt = 3
                           tva3=tva3+gptt*7/100
			   gptt06=gptt06+gptt
			else
			if ctvt = 4
                           tva4=tva4+gptt*13/100
			   gptt10=gptt10+gptt
			else
			      
			   if ctvt=0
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
		     @23,1 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite'
		     read
		     suit=upper(suit)
		     @mlig,77 say suit
		     @23,1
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
			   if ctvt = 3
                              tva3=tva3-gptt*7/100
			      gptt06=gptt06-gptt
			   else
			   if ctvt = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctvt=0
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
		  replace qlvt with gliv,pgnt with gptt,cval with suit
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
			   if ctvt = 3
                              tva3=tva3-gptt*7/100
			      gptt06=gptt06-gptt
			   else
			   if ctvt = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctvt=0
				 gptt00=gptt00-gptt
				 endif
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
		     @l,77 say ' '
		  enddo wile eff
		  do while l <=19
		     @l,1 say lig pict '@z 999'
		     @l,5 get gref
		     if ind=0
			@23,1 say 'Tapez la reference demand‚e ou espaces pour quitter'
		     endif
		     read
		     ind=0
		     @23,1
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
			   @23,1 say 'reference deja saisie'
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
			@23,1 say 'reference erron‚e'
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
		     @l,43 say gliv pict '@z 999999'
		     if gliv=0
			@23,1 say 'Qte livr‚e doit exister'
			loop
		     endif
		     if gliv < 0
			@23,1 say 'Qte livr‚e doit etre > 0'
			loop
		     endif
		     gptt=gliv*gpnt
		     if ctva = 1
                        tva1=tva1+gptt*19/100
			gptt17 = gptt17 + gptt
		     else
			if ctva = 2
                           tva2=tva2+gptt*30/100
			   gptt29 = gptt29 + gptt
			else
			   if ctva = 3
                              tva3=tva3+gptt*7/100
			      gptt06 = gptt06 + gptt
			   else
			   if ctva = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctva=0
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
			@23,1 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite [F] =Fin'
			read
			suit=upper(suit)
			@l,77 say suit
			@23,1
		     enddo
		     if suit = 'C'
			gpttg=gpttg-gptt
			if ctva = 1
                           tva1=tva1-gptt*19/100
			   gptt17 = gptt17 - gptt
			else
			   if ctva = 2
                              tva2=tva2-gptt*30/100
			      gptt29 = gptt29 - gptt
			   else
			      if ctva = 3
                                 tva3 = tva3-gptt*7/100
				 gptt06 = gptt06 - gptt
			      else
			      if ctva = 4
                                 tva4 = tva4-gptt*13/100
				 gptt10 = gptt10 - gptt
			      else

				 if ctva=0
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
                     append blank
                     replace reft with gref,lbrt with d->desig,qskt with gstk,qlvt with gliv
                     replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva,cdet with d->pvdet
                     ecr=ecr+1
		     if suit ='A'
			gpttg=gpttg-gptt
			if ctvt = 1
                           tva1=tva1-gptt*19/100
			   gptt17 = gptt17 - gptt
			else
			   if ctvt = 2
                              tva2=tva2-gptt*30/100
			      gptt29 = gptt29 - gptt
			   else
			      if ctvt = 3
                                 tva3=tva3-gptt*7/100
				 gptt06 = gptt06 - gptt
			      else
			      if ctvt = 4
                                 tva4=tva4-gptt*13/100
				 gptt10 = gptt10 - gptt
			      else

				 if ctvt=0
				    gptt00=gptt00-gptt
				    endif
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
			@l,77 say ' '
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

*!*********************************************************************
*!
*!      Proc‚dure: FINBL
*!
*!     Appel‚ par: BONLI.PRG                     
*!
*!        Appelle: UPPER()        (function  in ?)
*!               : ROUND()        (function  in ?)
*!
*!*********************************************************************
procedure finbl
******debut fin bon de livraison******
do color with "F"
@6,1 clear
@0,0 to 24,79
@7,1 say 'T O T A L  G E N E R A L:'
@7,27 say gpttg pict '@z 999999,999'
@9,1 to 20,79 double
store .t. to trbl2
do while trbl2
   do color with "F"
   @ 10,3 say 'Remise:' get grem pict '@Z 99.99'
   @ 10,16 say '%'
   read
   rep=' '
   @23,1 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
   read
   @23,1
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
	 do color with "R"
	 @23,1 say 'erreur remise > total'
	 loop
      endif
   if gmrem > 0 .and. tva1 > 0 .and. tva2 > 0 .and. tva3 > 0 .and. tva4 > 0
	 do color with "R"
	 @ 23,1 say 'procedure incorrecte il faut passer deux factures'
	 loop
      endif
   else
      gmrem = gpttg*grem/100
      gmrem=round(gmrem,0)
   endif
   @10,20 say gmrem pict '@z 99 999,999'
   gpttg=gpttg-gmrem
*   gpnt=gpttg-gmrem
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

      if gptt00>0
	 gptt00 = gptt00 - ( gptt00 * (grem/100))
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
	 if tva3 > 0
            tva3s=gmrem*7/100
            tva3=gpnt*7/100
	 endif
	 if tva4 > 0
            tva4s=gmrem*13/100
            tva4=gpnt*13/100
	 endif

      endif
   endif
   if cltva=0
      tva1=0
      tva2=0
      tva3=0
      tva4=0
   endif
   tva1=round(tva1,0)
   tva2=round(tva2,0)
   tva3=round(tva3,0)
   tva4=round(tva4,0)
   gpnt=gpttg+tva1+tva2+tva3+tva4+TIMBRES
   @ 11,03 say "Base H.T :"
   @ 12,03 say "Base  7% :"
   @ 13,03 say "Base 19% :"
   @ 14,03 say "Base 30% :"
   @ 15,03 say "Base 13% :"
   @ 12,30 say 'Tva07%:'
   @ 13,30 say 'Tva19%:'
   @ 14,30 say 'tva30%:'
   @ 15,30 say 'tva13%:'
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
   if reptva = "O"
   waugtva = (tottva*25)/100
   waugtva=round(waugtva,0)
   gpnt=gpnt+waugtva

   endif
   @13,68 say waugtva pict '@z 99 999,999'
   @ 16,30 say 'Net :'
   @ 16,38 say	gpnt pict '@z 999 999,999'
   store .t. to cnpy
   do while  cnpy
      do color with "F"
      @ 17,3  say 'Mode de Payement:' get gmpy
      @ 18,3  say 'Pris par:        ' get pris
      read
      @ 23,1
      exit
   enddo
   exit
enddo
return
******fin fin de bon de livraison******
*!*********************************************************************
*!
*!      Proc‚dure: ENTETE
*!
*!     Appel‚ par: BONLI.PRG                     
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
procedure entete
*******entete facturation**************
*******entete facture**************
?chr(27)+"E"+chr(27)+"G"+chr(27)+chr(87)+"1"+chr(14)+"SCODA "+chr(27)+"H"+chr(27)+chr(87)+"0"+chr(20)+" SARL."+chr(27)+"F"
?"SOCIETE DE COMMERCE DE GROS     "
?"       M.F : 046790/Q/P/M/000 "
?"RIB : 05106000068306651668 - AGE : BT. MANNOUBA"
?"Route du Kef KM5-Rue 4267 Nø 25   "
?"T‚l: 647.054 - Fax: 647.196                                       Page :"
wpage=wpage+1
@prow(),pcol() say wpage pict '@z 99'
?space(20)
@prow(),pcol() say chr(27)+"E"+chr(27)+chr(87)+"1"+chr(14)+"FACTURE"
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
??c->adre
?space(05)+"DATE   CDE  : "
??a->datcf
??space(23)
??c->vill
??"  "
@prow(),pcol() say c->cpo pict '@z 9999'

?space(05)+"MODE PAYEMENT "
??a->mpayf
?space(05)+"DATE  : "
??date()
?
l196=replicate(chr(196),80)
l197="ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄ¿"
l198="³  CODE  ³    D E S I G N A T I O N   ³ QTE ³ P.U.H.T ³ P.T.H.T ³ P.V.DET ³TVA³"
l199="ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄ´"
@prow(),1 say l197
?
@prow(),1 say l198
?
@prow(),1 say l199
return
*!*********************************************************************
*!
*!      Proc‚dure: MAJF
*!
*!     Appel‚ par: BONLI.PRG                     
*!
*!        Appelle: DATE()         (function  in ?)
*!               : EOF()          (function  in ?)
*!               : YEAR()         (function  in ?)
*!               : STR()          (function  in ?)
*!               : SUBS()         (function  in ?)
*!               : VAL()          (function  in ?)
*!               : SPACE()        (function  in ?)
*!               : DAY()          (function  in ?)
*!
*!        Utilise: MSFMVT.DBF     
*!               : FICHPFT.DBF    
*!
*!*********************************************************************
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
REPLACE FRTV4 WITH TVA4
replace mtf17 with gptt17
replace mtf29 with gptt29
replace mtf06 with gptt06
replace mtf00 with gptt00
REPLACE MTF10 WITH GPTT10
REPLACE FRTIMBRE WITH TIMBRES
replace augtva with 0
if reptva="O"
totaltva = 0
totaltva = frtv1 + frtv2 + frtv3 + frtv4
replace augtva with (totaltva*25)/100
augtva=round(augtva,0)
* replace mtntf with mtntf+augtva
endif
replace declare with nature
select c
seek gcdcl
if eof()
   rep=' '
   @ 23,1 say 'ProblŠme Technique Client' get rep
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
      @23,1 say 'ProblŠme Technique Article' get rep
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
      @23,1 say 'ProblŠme Technique Article' get rep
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
***********************************************************************
*************   mise a jour facture corrig‚e                         **
***********************************************************************
procedure majmodf
*******maj des fichiers facturation*******
dats=date()
***indm=1
***select f
***goto 1


select a

     ***** delete
     **** pack


*****append blank
replace numbf with gnmbl,datef with date(),cdclf with gcdcl
replace clclf with gclcl,nmbcf with ncom
replace datcf with dtcom,nmclf with nprn,frtv1 with tva1,frtv2 with tva2
replace fremf with grem,mtrmf with gmrem,mttff with gpttg
replace mtntf with gpnt,mpayf with gmpy,mppar with pris,mtdpf with mntreg
replace nmblf with ecr,mtavr with 0,mtavc with mntreg
replace frtv3 with tva3
replace frtv0 with tva0
REPLACE FRTV4 WITH TVA4
replace mtf17 with gptt17
replace mtf29 with gptt29
replace mtf06 with gptt06
replace mtf00 with gptt00
REPLACE MTF10 WITH GPTT10
REPLACE FRTIMBRE WITH TIMBRES
replace augtva with 0
if reptva="O"
totaltva = 0
totaltva = frtv1 + frtv2 + frtv3 + frtv4
replace augtva with (totaltva*25)/100
augtva=round(augtva,0)
* replace mtntf with mtntf+augtva
endif
replace declare with nature

*******************************************************
****    mise a jour client ****************************
*******************************************************

select c
seek gcdcl
if eof()
   rep=' '
   @ 23,1 say 'ProblŠme Technique Client' get rep
   read
   term=1
   return
endif
replace chafec with chafec+gpnt
replace payep with payep-mntrep,payec with payec-mntrec+mntreg

***************************************************************
*****  ajout des articles                              ********
***************************************************************


      ****sele e
      ******seek refm
      ****if .not. found()
      ****   do color with "R"
      *****   rep=' '
      ****   @23,0 say 'probleme technique movts facture tapez une touche' get rep
      ****   read
      ****   close data
      ****   close proc
      ****   return
      ******endif
*****      SELE E
**** store .t. to supfmact
**** do while supfmact
*****      delete
*****      pack
*****      skip
*****      if eof() .or. (numbf+natdf <> refm)
*****         exit
****      else
*****         loop
****      endif
***** enddo supfmact

sele f
GO 1
INDM=1

store .t. to maj
do while MAJ

  *** if indm > ecr
  ***    exit
  *** endif
   if cval='A'
      skip
      indm=indm+1
      loop
   endif
   select d
   seek f->reft
   if eof()
      rep=' '
      @23,1 say 'ProblŠme Technique Article' get rep
      read
      term=1
      return
   endif
   replace qtestk with qtestk-f->qlvt
************ VERIFIER QUE LARTICLE EXISTE ******
************************************************


   refm=reff+'  F'+F->REFT
   @18,30 say refm
   @18,10 say F->REFT
   @18,50 say F->QLVT
   @18,60 say F->PUNT
   @18,30 get INDM
   read

   SELECT E
   GO TOP

   SEEK REFM
   @24,5  say E->numbf
   @24,20  say E->REFRF
   @24,40  SAY  REFM
   @24,30  say indm
   @24,30  get  indm
   read
   IF .NOT. FOUND() 
   @22,30 say refm
   @22,30 get refm
      @23,1 say 'ProblŠme Technique mvt' get rep
      read
      EXIT
   ENDIF
   DELETE
   PACK
   APPEND BLANK
   replace numbf with gnmbl,natdf with 'F',refrf with f->reft
   replace qtevf with f->qlvt,prvef with f->punt
   if cltva=1
      replace ctvaf with f->ctvt
   else
      replace ctvaf with 0
   endif
****   REINDEX
***   endif
   indm=indm+1
    SKIP
   ****if indm > ecr
   ****   exit
   *****else
      select f
      SKIP
        if eof()
              exit
             endif
        LOOP
   
   
enddo
***indm=1
***sele e
***use
****use msfmvt
***sele f
***USE
***USE FTRAV
***go top
***store .t. to majm
***do while majm
****   if indm > ecr
****      exit
***   endif
***   select f
***   if cval='A'
***      skip
***      indm=indm+1
***      loop
***   endif
***   select d
***   seek f->reft
***   if eof()
***      rep=' '
***      @23,1 say 'ProblŠme Technique Article' get rep
***      read
***      term=1
***      return
***   endif
***   xx=year(a->datef)
***   xx=str(xx)
***   xx=subs(xx,4,2)
***   xx=val(xx)
***   sele e
   ***append blank
   ***replace lg with 0,numb with space(8),numf with a->numbf
   ***replace codp with 'S',numa9 with f->reft,jj with day(a->datef)
   ***replace mm with month (a->datef),aa with xx
   ***replace qte with f->qlvt,aprev with d->prrev,apven with d->prven
   ***replace prev with d->prrev,pven with d->prven,sold with d->qtestk
***   sele f
***   skip
***   if eof()
***      exit
***   endif
***   indm=indm+1
***   loop
***enddo
***sele b
***use
***use fichpft
return



*!*********************************************************************
*!
*!      Proc‚dure: DCDCL
*!
*!     Appel‚ par: BONLI.PRG                     
*!
*!        Appelle: STR()          (function  in ?)
*!               : SUBSTR()       (function  in ?)
*!               : VAL()          (function  in ?)
*!               : UPPER()        (function  in ?)
*!               : TRIM()         (function  in ?)
*!
*!*********************************************************************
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
***************fin procf****************
**************** procedure cadre *********
procedure finblco
******debut fin bon de livraison******
do color with "F"
@6,1 clear
@0,0 to 24,79
@7,1 say 'T O T A L  G E N E R A L:'
@7,27 say gpttg pict '@z 999999,999'
@9,1 to 20,79 double
store .t. to trbl2
do while trbl2
   do color with "F"
   @ 10,3 say 'Remise:' get grem pict '@Z 99.99'
   @ 10,16 say '%'
   read
   rep=' '
   @23,1 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
   read
   @23,1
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
	 do color with "R"
	 @23,1 say 'erreur remise > total'
	 loop
      endif
   if gmrem > 0 .and. tva1 > 0 .and. tva2 > 0 .and. tva3 > 0 .and. tva4 > 0
	 do color with "R"
	 @ 23,1 say 'procedure incorrecte il faut passer deux factures'
	 loop
      endif
   else
      gmrem = gpttg*grem/100
      gmrem=round(gmrem,0)
   endif
   @10,20 say gmrem pict '@z 99 999,999'
   gpttg=gpttg-gmrem
*   gpnt=gpttg-gmrem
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

      if gptt00>0
	 gptt00 = gptt00 - ( gptt00 * (grem/100))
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
	 if tva3 > 0
            tva3s=gmrem*7/100
            tva3=gpnt*7/100
	 endif
	 if tva4 > 0
            tva4s=gmrem*13/100
            tva4=gpnt*13/100
	 endif

      endif
   endif
   if cltva=0
      tva1=0
      tva2=0
      tva3=0
      tva4=0
   endif
   tva1=round(tva1,0)
   tva2=round(tva2,0)
   tva3=round(tva3,0)
   tva4=round(tva4,0)
   gpnt=gpttg+tva1+tva2+tva3+tva4+TIMBRES
   @ 11,03 say "Base H.T :"
   @ 12,03 say "Base  7% :"
   @ 13,03 say "Base 19% :"
   @ 14,03 say "Base 30% :"
   @ 15,03 say "Base 13% :"
   @ 12,30 say 'Tva07%:'
   @ 13,30 say 'Tva19%:'
   @ 14,30 say 'tva30%:'
   @ 15,30 say 'tva13%:'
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
   if reptva = "O"
   waugtva = (tottva*25)/100
   waugtva=round(waugtva,0)
   gpnt=gpnt+waugtva

   endif
   @13,68 say waugtva pict '@z 99 999,999'
   @ 16,30 say 'Net :'
   @ 16,38 say	gpnt pict '@z 999 999,999'
   store .t. to cnpy
   do while  cnpy
      do color with "F"
      @ 17,3  say 'Mode de Payement:' get gmpy
      @ 18,3  say 'Pris par:        ' get pris
      read
      @ 23,1
      exit
   enddo
   exit
enddo
return
******fin fin de bon de livraison******
procedure corblco
******debut correction bon de livraison******
store .t. to corr
do while corr
   do color with "F"
   CLEAR
   @0,0 to 24,79
   do color with "Y"
   @6,0 to 19,79 double
   @6,79 say "¹"
   @6,0 say "Ì"
   @19,0 say "Ì"
   @19,79 say "¹"
   @8,1 to 8,78
   @7,4 to 18,4
   @7,21 to 18,21
   @7,34 to 18,34
   @7,42 to 18,42
   @7,50 to 18,50
   @7,61 to 18,61
   @7,74 to 18,74
   do color with "F"
   @2,70 say gnmbl
   @5,13 say gcdcl pict '@z 999999'
   @5,20 say gclcl
   @5,40 say gnmcl
   @5,70 say date()
   @3,11 say ncom
   @4,11 say dtcom
   do color with "I"
   @1,22 say 'MODIFICATION des VENTES'
   @2,60 say 'NUMERO  :'
   @3,1 say 'BON CMD :'
   @4,1 say 'DATE CM :'
   @5,1 say 'CLIENT  :'
   @5,22 say 'NOM OU RAISON :'
   do color with "X"
   @7,1  say "Lig"
   @7,6  say 'Ref'
   @7,22 say 'Designation'
   @7,36 say 'Q.stk'
   @7,44 say 'Q.liv'
   @7,53 say 'P.unt'
   @7,64 say 'P.tot'
   @7,75 say 'Suit'
   do color with "I"
   @20,36 say 'T O T A L  G E N E R A L:'
   @20,64 say gpttg pict '@z 999999,999'
   do color with "F"
   l=8
   lec=0
   lecd=1
   lecf=1
   do while lec <= ecr
      do color with "F"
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
	    @ 23,1 say 'voulez vous corriger O/N' get rep
	    read
	    @ 23,1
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
	       @l,77 say ' '
	    enddo while eff
	 endif rep = 'N'
	 ********si rep ='oui'*********
	 if rep = 'O'
	    num=0
	    store .t. to mod
	    do while mod
	       @23,1 say 'Donnez le numero de ligne … corriger ou 0 (zero)' get num pict '@z 999'
	       read
	       @23,1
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
		     @l,77 say ' '
		  enddo while eff
	       endif num = 0
	       if num = 0
		  exit
	       endif
	       if num > lec .or. num > lecf .or. num < lecd
		  rep =' '
		  @23,1 say 'numero incorrecte' get rep
		  read
		  loop
	       endif
	       lecs=num
	       do while num > 10
		  num=num-10
	       enddo
               natmod = 1
	       mlig=num+8
               select b
	       goto lecs
	       gliv=qlvt
	       suit=cval
	       gpnt=punt
	       gstk=qskt
	       if suit <> 'A'
		  gpttg=gpttg-pgnt
		  if ctvt = 1
                     tva1=tva1-pgnt*19/100
		     gptt17=gptt17-pgnt
		  else
		     if ctvt = 2
                        tva2=tva2-pgnt*30/100
			gptt29=gptt29-pgnt
		     else
			if ctvt = 3
                           tva3 = tva3-pgnt*7/100
			   gptt06=gptt06-pgnt
			else
			if ctvt = 4
                           tva4 = tva4-pgnt*13/100
			   gptt10=gptt10-pgnt
			else
			  
			   if ctvt=0
			      gptt00=gptt00-pgnt
			      endif
			   endif
			endif
		     endif
		  endif
	       endif
	       do while  .t.
		  @mlig,43 get gliv pict '@z 999999'
		  read
		  @mlig,43 say gliv pict '@z 999999'
		  if gliv=0
		     @23,1 say 'Qte livr‚e doit exister'
		     loop
		  endif
		  if gliv < 0
		     @23,1 say 'Qte livr‚e doit etre > 0'
		     loop
		  endif
		  gptt=gliv*gpnt
		  if ctvt = 1
                     tva1=tva1+gptt*19/100
		     gptt17=gptt17+gptt
		  else
		     if ctvt = 2
                        tva2=tva2+gptt*30/100
			gptt29=gptt29+gptt
		     else
			if ctvt = 3
                           tva3=tva3+gptt*7/100
			   gptt06=gptt06+gptt
			else
			if ctvt = 4
                           tva4=tva4+gptt*13/100
			   gptt10=gptt10+gptt
			else
			      
			   if ctvt=0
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
		     @23,1 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite'
		     read
		     suit=upper(suit)
		     @mlig,77 say suit
		     @23,1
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
			   if ctvt = 3
                              tva3=tva3-gptt*7/100
			      gptt06=gptt06-gptt
			   else
			   if ctvt = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctvt=0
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
                  select b
		  replace qlvt with gliv,pgnt with gptt,cval with suit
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
			   if ctvt = 3
                              tva3=tva3-gptt*7/100
			      gptt06=gptt06-gptt
			   else
			   if ctvt = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctvt=0
				 gptt00=gptt00-gptt
				 endif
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
		     @l,77 say ' '
		  enddo wile eff
		  do while l <=19
		     @l,1 say lig pict '@z 999'
		     @l,5 get gref
		     if ind=0
			@23,1 say 'Tapez la reference demand‚e ou espaces pour quitter'
		     endif
		     read
		     ind=0
		     @23,1
		     @l,5 say gref
		     if len(trim(gref))=0
			exit
		     endif
		     ind=1
		     err=0
		     cmp=0
                     select b
		     goto 1
		     do while lig > 1
                        select b
			if gref=reft
			   @23,1 say 'reference deja saisie'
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
			@23,1 say 'reference erron‚e'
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
		     @l,43 say gliv pict '@z 999999'
		     if gliv=0
			@23,1 say 'Qte livr‚e doit exister'
			loop
		     endif
		     if gliv < 0
			@23,1 say 'Qte livr‚e doit etre > 0'
			loop
		     endif
		     gptt=gliv*gpnt
		     if ctva = 1
                        tva1=tva1+gptt*19/100
			gptt17 = gptt17 + gptt
		     else
			if ctva = 2
                           tva2=tva2+gptt*30/100
			   gptt29 = gptt29 + gptt
			else
			   if ctva = 3
                              tva3=tva3+gptt*7/100
			      gptt06 = gptt06 + gptt
			   else
			   if ctva = 4
                              tva4=tva4-gptt*13/100
			      gptt10=gptt10-gptt
			   else

			      if ctva=0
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
			@23,1 say '[A] = Annuler [C] = Corriger [Q] = Quitter [S] = Suite [F] =Fin'
			read
			suit=upper(suit)
			@l,77 say suit
			@23,1
		     enddo
		     if suit = 'C'
			gpttg=gpttg-gptt
			if ctva = 1
                           tva1=tva1-gptt*19/100
			   gptt17 = gptt17 - gptt
			else
			   if ctva = 2
                              tva2=tva2-gptt*30/100
			      gptt29 = gptt29 - gptt
			   else
			      if ctva = 3
                                 tva3 = tva3-gptt*7/100
				 gptt06 = gptt06 - gptt
			      else
			      if ctva = 4
                                 tva4 = tva4-gptt*13/100
				 gptt10 = gptt10 - gptt
			      else

				 if ctva=0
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
                     select b
		     append blank
		     replace reft with gref,lbrt with d->desig,qskt with gstk,qlvt with gliv
		     replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva,cdet with d->pvdet
		     ecr=ecr+1
		     if suit ='A'
			gpttg=gpttg-gptt
			if ctvt = 1
                           tva1=tva1-gptt*19/100
			   gptt17 = gptt17 - gptt
			else
			   if ctvt = 2
                              tva2=tva2-gptt*30/100
			      gptt29 = gptt29 - gptt
			   else
			      if ctvt = 3
                                 tva3=tva3-gptt*7/100
				 gptt06 = gptt06 - gptt
			      else
			      if ctvt = 4
                                 tva4=tva4-gptt*13/100
				 gptt10 = gptt10 - gptt
			      else

				 if ctvt=0
				    gptt00=gptt00-gptt
				    endif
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
			@l,77 say ' '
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
      select b
      goto lec
      gref=b->reft
      gdes=substr(b->lbrt,1,12)
      gstk=b->qskt
      gliv=b->qlvt
      gpnt=b->punt
      gptt=b->pgnt
      suit=b->cval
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
natmod = 1
****return
*********************** procedure majfco******************
procedure majfcor
*******maj des fichiers facturation*******
dats=date()
indm=1
select b
goto 1
select a
****append blank
replace numbf with gnmbl,datef with date(),cdclf with gcdcl
replace clclf with gclcl,nmbcf with ncom
replace datcf with dtcom,nmclf with nprn,frtv1 with tva1,frtv2 with tva2
replace fremf with grem,mtrmf with gmrem,mttff with gpttg
replace mtntf with gpnt,mpayf with gmpy,mppar with pris,mtdpf with mntreg
replace nmblf with ecr,mtavr with 0,mtavc with mntreg
replace frtv3 with tva3
replace frtv0 with tva0
REPLACE FRTV4 WITH TVA4
replace mtf17 with gptt17
replace mtf29 with gptt29
replace mtf06 with gptt06
replace mtf00 with gptt00
REPLACE MTF10 WITH GPTT10
REPLACE FRTIMBRE WITH TIMBRES
replace augtva with 0
if reptva="O"
totaltva = 0
totaltva = frtv1 + frtv2 + frtv3 + frtv4
replace augtva with (totaltva*25)/100
augtva=round(augtva,0)
endif
replace declare with nature
select f
seek gcdcl
if eof()
   rep=' '
   @ 23,1 say 'ProblŠme Technique Client' get rep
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
   select b
   if cval='A'
      skip
      indm=indm+1
      loop
   endif
   select d
   seek b->reft
   if eof()
      rep=' '
      @23,1 say 'ProblŠme Technique Article' get rep
      read
      term=1
      return
   endif
   replace qtestk with qtestk-b->qlvt
   select c
   seek gnmbl
   if eof() 
   append blank
   endif
   replace numbf with gnmbl,natdf with 'F',refrf with b->reft
   replace qtevf with b->qlvt,prvef with b->punt
   if cltva=1
      replace ctvaf with b->ctvt
   else
      replace ctvaf with 0
   endif
   indm=indm+1
   if indm > ecr
      exit
   else
      select b
      skip
   endif
enddo
indm=1
sele b
use
use msfmvt
sele B
go top
store .t. to majm
do while majm
   if indm > ecr
      exit
   endif
   select b
   if cval='A'
      skip
      indm=indm+1
      loop
   endif
   select d
   seek f->reft
   if eof()
      rep=' '
      @23,1 say 'ProblŠme Technique Article' get rep
      read
      term=1
      return
   endif
   xx=year(a->datef)
   xx=str(xx)
   xx=subs(xx,4,2)
   xx=val(xx)
   sele x
   append blank
   replace lg with 0,numb with space(8),numf with a->numbf
   replace codp with 'M',numa9 with f->reft,jj with day(a->datef)
   replace mm with month (a->datef),aa with xx
   replace qte with f->qlvt,aprev with d->prrev,apven with d->prven
   replace prev with d->prrev,pven with d->prven,sold with d->qtestk
   sele b
   skip
   if eof()
      exit
   endif
   indm=indm+1
   loop
enddo
sele b
use
return



*: EOF: PROCBL.PRG



