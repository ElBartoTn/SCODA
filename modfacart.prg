*:*********************************************************************
*:
*:      Programme: BONLI.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/08/93     21:01
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: SPACE()        (function  in ?)
*:               : CTOD()         (function  in ?)
*:               : FOUND()        (function  in ?)
*:               : LEN()          (function  in ?)
*:               : TRIM()         (function  in ?)
*:               : DATE()         (function  in ?)
*:               : UPPER()        (function  in ?)
*:               : STR()          (function  in ?)
*:               : SUBSTR()       (function  in ?)
*:               : FINBL          (procedure in PROCBL.PRG)
*:               : CORBL          (procedure in PROCBL.PRG)
*:               : MAJF           (procedure in PROCBL.PRG)
*:               : DCDCL          (procedure in PROCBL.PRG)
*:               : REPLICATE()    (function  in ?)
*:               : CHR()          (function  in ?)
*:               : ENTETE         (procedure in PROCBL.PRG)
*:               : @PROW()        (function  in ?)
*:               : ?CHR()         (function  in ?)
*:
*:        Utilise: FFACT.DBF      
*:               : MSFCLI.DBF     
*:               : MSFART.DBF     
*:               : FMACT.DBF      
*:               : FTRAV.DBF      
*:               : FICHPFT.DBF    
*:               : DCDCL.DBF      
*:
*:          Index: FNFACT.IDX
*:               : FDFACT.IDX
*:               : FCFACT.IDX
*:               : MSFCLI.IDX
*:               : MSFART.IDX
*:               : FMACT1.IDX
*:               : FMACT2.IDX
*:
*:   Document‚ le: 04/09/93 at 16:55               FoxDoc  version 1.0
*:*********************************************************************
*********************************
* enregistrements des factures  *
* nom du programme crabl        *
* date 30/04/1988               *
*********************************
set procedure to procbl
set talk off
set date french
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
select a
use ffact index fnfact,fdfact,fcfact
select c
use msfcli index msfcli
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
   libf=space(75)
   gftm=0
   gcdcl=0
   gclcl=' '
   nprn=space(25)
   ncom=space(10)
   dtcom= ctod('  /  /    ')
   gmpy=space(30)
   pris=space(30)
   gmrem=0.000
   cltva=1
   mntreg=0
   mntrep=0
   mntrec=0
   avancl=0
   avancp=0
   avancc=0
   rembl=0
   remfa=0
   term=0
   numf=0
   annf=0
   reptva=' '
   ecr=0
   fin=0
   gref=space(16)
   gliv=0
   gpttg=0
   tva0=0
   tva1=0
   tva2=0
   tva4=0
   tva3=0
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
   gptt00s=0
   gptt06s=0
   gptt17s=0
   gptt29s=0
   gptt10s=0
   
   ind=0
   lig=1
   natmod=0
   chafec=0
   spc='/'
   timbres=0
   NATURE=1
   do color with "F"
   clear
   @0,0 to 24,79
   do color with "B"
   @3,1 to 22,78 double
   @ 7,22 say 'MODIFICATION FACTURES'
   @ 10,11 say 'Donner Num‚ro de Facture :'
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
******************************************************
*********  debut selection numero de facture  ********
******************************************************
   store .t. to exfact
   do while exfact
      do color with "F"
      @ 10,36 get numf pict '@z 999999'
      @ 10,44 say spc
      ANNF=13
      @ 10,46 say annf pict '99'
      @ 10,46 get annf pict '99'
      clear gets
      @ 10,36 get numf pict '@z 999999'
      read
      @ 23,0
      if numf=0
	 close data
	 close proc
	 return
      endif
      @ 10,46 say annf pict '99'
      @ 10,46 get annf pict '99'
      read
      @ 23,00
      @ 10,36 say numf pict '@z 999999'
      @ 10,46 say annf pict '99'
      gnum=str(numf)
      numfa=substr(gnum,5,6)+substr(b->annpft,1,5)
      reff = numfa
      @ 10,56 say reff
      select a
      seek reff
      if .not. found()
	 do color with "R"
         @ 23,0 say 'R‚f. Facture Inexistant'
	 loop
      endif
     if a->mtDPf <> 0
         @ 23,0 say 'Facture Pass‚s pour Reglement'
	 loop
      endif
      gpnt=0
      totp=0
      ecr=0
      lec=0
      libf=space(75)
      sele f
      dele all
      pack
      refm=reff+'  F'
      sele e
      seek refm
      if .not. found()
	 do color with "R"
	 rep=' '
	 @23,0 say 'probleme technique movts facture tapez une touche' get rep
	 read
	 close data
	 close proc
	 return
      endif
      gcdcl = a->cdclf
      gnmbl = a->numbf
      gclcl = a->clclf
      ncom  = a->nmbcf
      dtcom = a->datcf
      nprn  = a->nmclf
      GNMCL = a->NMCLF
      tva1  = a->frtv1
      tva2  = a->frtv2
      grem  = a->fremf
      gmrem = a->mtrmf
      gpttg = a->mttff
      gpnt  = a->mtntf
      gmpy  = a->mpayf
      pris  = a->mppar
      motreg = a->mtdpf
      ecrf    = a->nmblf
      mntreg = a->mtavc
      tva3   = a->frtv3
      tva0   = a->frtv0
      tva4   = a->frtv4
      gptt17 = a->mtf17
      gptt29 = a->mtf29
      gptt06 = a->mtf06
      gptt00 = a->mtf00
      gptt10 = a->mtf10
      timbres = a->frtimbre
totaltva = 0
totaltva = a->frtv1 +a->frtv2 + a->frtv3 + a->frtv4
nature = a->declare
   if a->augtva <> 0
      reptva =  "O"
   end if

      ecr = 0
      natmod = 0


      sele c
      seek a->cdclf
      if .not. found()
	 do color with "R"
	 rep=' '
	 @23,0 say 'probleme technique fichier client tapez une touche' get rep
	 read
	 close data
	 close proc
	 return
      endif
      chafec = c->chafec - gpnt
      exit
   enddo exfact

*******************************  affichage tableau pour saisir un article **************************
****************************************************************************************************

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
   @1,22 say 'Modification Facture des Ventes'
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
***********************************************************************************
*************   saisie numero darticle pour modifier ******************************
***********************************************************************************

l=9
lig=1
ind=0
      do color with "F"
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
      
      



    ******************************************************
    *************   Fin selection numero de facture ******
    *******************************************************

   *******************************************************
   **********  alimentation table de travail             *
   *******************************************************
   store .t. to debutmvt
   do while debutmvt
          natmod = 1
          *****ecr = 0
      sele d
      seek e->refrf
      sele f
      append blank
      replace reft with e->refrf,lbrt with d->desig,qlvt with e->qtevf
      replace punt with e->prvef,pgnt with e->qtevf*e->prvef,ctvt with e->ctvaf,cval with "S"
      ecr=ecr+1
      gpnt=gpnt+pgnt
      sele e
      skip
      if eof() .or. (numbf+natdf <> refm)
	 exit
      else
	 loop
      endif
   enddo debutmvt
******************************************************************
*                affichage detail                                *
******************************************************************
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
   @1,22 say 'Modification Facture des Ventes'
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
               gref=reft
	       gliv=qlvt
	       suit=cval
	       gpnt=punt
	       gstk=qskt
******************************STOP********************
****               if suit <> 'A'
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
*******               endif
	       do while  .t.
                  @mlig,43 get                  gliv pict '@z 999999'
		  read
		  @mlig,43 say gliv pict '@z 999999'
*****                  if gliv=0
******                     @23,1 say 'Qte livr‚e doit exister'
******                     loop
*******                  endif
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
                  do while .not. sut $ 'VQC'
		     @mlig,77 get suit
                     @23,1 say ' [C] = Corriger [Q] = Quitter [V] = Valider'
		     read
		     suit=upper(suit)
		     @mlig,77 say suit
		     @23,1
                     if lec=lecs .and. suit = 'Q'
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
                     store .f. to corr
                     EXIT
		  endif
*************************************************************************
************     MIS EE   A JOUR FACTURE *********************************
*********************************************************************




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



*****      DO CORBLMOD
*******************************************************************
***********   CORBL RETOURNE NATMOD = 1 si modification effectu‚  *
*******************************************************************
      if natmod = 1
   store .t. to majbl
   do while majbl
      do finbl
      if term=1
	 exit
      endif
      do color with "F"
      rep=' '
      @ 23,1 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
      read
      @23,1
      rep=upper(rep)
      if rep = 'C'
	 gpnt=gpttg+gmrem
	 if tva1 > 0
	    tva1=tva1+tva1s
	    gptt17s=gptt17s+gptt17
	 endif
	 if tva2 > 0
	    tva2=tva2+tva2s
	    gptt29s=gptt29s+gptt29
	 endif
	 if tva3 > 0
	    tva3 = tva3+tva3s
	    gptt06s=gptt06s+gptt06
	 endif
	 if tva4 > 0
	    tva4 = tva4+tva4s
	    gptt10s=gptt10s+gptt10
	 endif

	 if gptt00 > 0
	    gptt00s=gptt00s+gptt00
	 endif
         do corblmod
	 if term = 1
	    exit
	 endif
	 loop
      endif
      if rep ='Q'
	 term=1
	 exit
      endif
      if avancl > 0
	 if avancl > gpnt
	    mntreg = gpnt
	 else
	    mntreg=avancl
	 endif
      endif
      if avancp > 0
	 if avancp > gpnt
	    mntrep = gpnt
	 else
	    mntrep=avancp
	 endif
      endif
      if mntrep < gpnt
	 if avancc > 0
	    mntrec = gpnt-mntrep
	    if mntrec > avancc
	       mntrec=avancc
	    endif
	 endif
      endif
      do majmodf
      exit
   enddo majbl
   endif
   *************************************************************************
   *          SI NATMOD RENSEIGNEE ON EDITE LA FACTURE                     *
   *            LE SYSTEME VOUS DEMANDE SI VOUS VOULEZ IMPRIMER LA FACTURE *
   *************************************************************************
      if natmod = 1
   clear
   if term = 0
      select b
      use
      use dcdcl
      np=gpnt
      do dcdcl
      store .t. to edit
      wpage=0
      do color with "F"
      do while edit
	 clear
      @0,0 to 24,79
      do color with "Y"
	 @10,15 to 16,70 double
	 @12,17 say '        s.v.p. alimentez votre imprimante           '
	 @14,17 say '  en cas de problŠme tapez [A] pour annuler         '
	 lige=0
	 wpage=0
	 rep=' '
	 @14,62 get rep
	 read
	 rep=upper(rep)
	 if rep = 'A'
	    exit
	 endif
	 do color with "F"
	 clear
	 @10,15 to 16,70
	 do color with "I"
	 @11,17 say '                                                    '
	 @12,17 say '              P  A  T  I  E  N  T  E  Z             '
	 @13,17 say '                                                    '
	 @14,17 say '            E D I T I O N  E N  C O U R S           '
	 @15,17 say '                                                    '
	 totp=0
	 lige=0
	 lec=1
	 l199="ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄ´"
	 l200="ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÙ"
	 l196=replicate(chr(196),80)
	 l=0
	 set device to print
	 set print on
	 set console off
	 do entete
	 * sel fichier trav
	 select f
	 goto 1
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
	    if lige > 30
	       ?
	       @prow(),1 say l200
	       eject
	       do entete
	       lige=0
	    endif
	    ?
	 @prow(),1 say chr(179)
	 @prow(),2 say substr(f->reft,1,08)
	 @prow(),10 say chr(179)
	 @prow(),11 say substr(f->lbrt,1,31)
	 @prow(),39 say chr(179)
	 @prow(),40 say f->qlvt pict '@z 99999'
	 @prow(),45 say chr(179)
	 @prow(),46 say f->punt pict '@z 99999,999'
	 @prow(),55 say chr(179)
	 @prow(),56 say f->pgnt pict '@z 99999,999'
	 @prow(),65 say chr(179)
	 @prow(),66 say f->cdet pict '@z 99999,999'
	 @prow(),75 say chr(179)
	    if f->ctvt=0
	       @prow(),76 say "   "
	    endif
	    if f->ctvt=1
	       @prow(),76 say "18%"
	    endif
	    if f->ctvt=2
	       @prow(),76 say "29%"
	    endif
	    if f->ctvt=3
	       @prow(),76 say "06%"
	    endif
	    if f->ctvt=4
               @prow(),76 say "12%"
	    endif

	    @prow(),79 say chr(179)
	    totp=totp+f->pgnt
	    lec=lec+1
	    if lec > ecr
	       exit
	    endif
	    skip
	    l=l+1
	 enddo
	 *   replace a->mtf17 with gptt17
	 *   replace a->mtf29 with gptt29
	 *   replace a->mtf06 with gptt06
	 *   replace a->mtf00 with gptt00
	 ?
	 @prow(),1 say l199
	 if a->fremf > 0 .or. a->mtrmf > 0
	    lige=lige+1
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),55 say chr(179)
	    @prow(),56 say totp pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
      endif
	    if a->fremf > 0
	    lige=lige+1
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " REMISE  "
	    @prow(),30 say a->fremf pict '@z 99.99'
	    @prow(),36 say "%"
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),55 say chr(179)
	    @prow(),56 say a->mtrmf pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif
	 if a->mtrmf > 0 .AND. A->fremf = 0
	    lige=lige+1
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say "  REMISE  "
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),55 say chr(179)
	    @prow(),56 say a->mtrmf pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
*            ?
*           @prow(),1  say l199
	    lige=lige+1
	 endif
	 netf =0
*        netf=totp-a->mtrmf
*        replace a->mttff with netf
	 ?
	 @prow(),1 say chr(179)
	 @prow(),10 say chr(179)
	 @prow(),15 say " NET FACTURE  "
	 @prow(),39 say chr(179)
	 @prow(),45 say chr(179)
	 @prow(),55 say chr(179)
	 @prow(),56 say a->mttff pict '@z 99999,999'
	 @prow(),65 say chr(179)
	 @prow(),75 say chr(179)
	 @prow(),79 say chr(179)
	 if a->frtv3 > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " T.V.A  "
	    @prow(),30 say '06.00'
	    @prow(),36 say "%"
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),46 say gptt06 pict '@z 99999,999'
	    @prow(),55 say chr(179)
	    @prow(),56 say a->frtv3 pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif
	 if a->frtv4 > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " T.V.A  "
            @prow(),30 say '12.00'
	    @prow(),36 say "%"
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),46 say gptt10 pict '@z 99999,999'
	    @prow(),55 say chr(179)
	    @prow(),56 say a->frtv4 pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif

	 if a->frtv1 > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " T.V.A  "
	    @prow(),30 say '18.00'
	    @prow(),36 say "%"
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),46 say gptt17 pict '@z 99999,999'
	    @prow(),55 say chr(179)
	    @prow(),56 say a->frtv1 pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif
	 if a->frtv2 > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " T.V.A  "
	    @prow(),30 say '29.00'
	    @prow(),36 say "%"
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),46 say gptt29 pict '@z 99999,999'
	    @prow(),55 say chr(179)
	    @prow(),56 say a->frtv2 pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif
	 if a->frtimbre > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " TIMBRES  "
	    @prow(),30 say '     '
	    @prow(),36 say " "
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),55 say chr(179)
	    @prow(),56 say a->frtIMBRE pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif
	 if a->augtva > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " AUGMENT/ TVA / 25% "
	    @prow(),39 say chr(179)
	    @prow(),45 say chr(179)
	    @prow(),55 say chr(179)
	    @prow(),56 say a->AUGTVA pict '@z 99999,999'
	    @prow(),65 say chr(179)
	    @prow(),75 say chr(179)
	    @prow(),79 say chr(179)
	 endif

	 ?
	 @prow(),1 say chr(179)
	 @prow(),10 say chr(179)
	 @prow(),15 say " NET  A  PAYER  "
	 @prow(),39 say chr(179)
	 @prow(),45 say chr(179)
	 @prow(),55 say chr(179)
	 @prow(),56 say a->mtntf pict '@z 99999,999'
	 @prow(),65 say chr(179)
	 @prow(),75 say chr(179)
	 @prow(),79 say chr(179)
	 ?
	 @prow(),1 say l200
	 ?
	 ?
	 ?"  ARRETEE LA PRESENTE FACTURE A LA SOMME DE :"
	 ?
	 ?chr(27)+"E"+libf+chr(27)+"F"
	 saut=0
	 eject
	 set print off
	 set device to screen
	 rep=' '
	 do color with "F"
	 do while .not. rep $ 'ON'
	    clear
	    @23,1 say 'Voulez Vous Re‚diter Cette Facture  (O/N):' get rep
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
   ENDIF
   EXIT
enddo trait
close procedure
return
****
***
*: EOF: BONLI.PRG
