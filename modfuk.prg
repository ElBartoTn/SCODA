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
   L=15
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
         @ 23,0 say 'Facture Pass‚e pour Reglement'
	 loop
      endif
      do color with "F"
      @12,5 say "Total Facture :"
      @12,35 say "Total TVA :"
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
      tva1_init  = a->frtv1
      tva2_init  = a->frtv2
      grem  = a->fremf
      gmrem = a->mtrmf
      gpttg = a->mttff
      gpnt_init  = a->mtntf
      gpttg_init = a->mttFf
      ***  aficher total facture *****
      @12,21 say gpnt_init  pict    '@z 99999,999'

      gmpy  = a->mpayf
      pris  = a->mppar

      motreg = a->mtdpf
      ecrf    = a->nmblf
      mntreg = a->mtavc
      tva3_init   = a->frtv3
      tva0_init   = a->frtv0
      tva1_init   = a->frtv1
      tva2_init   = a->frtv2

      tva4_init   = a->frtv4
      gptt17_init = a->mtf17
      gptt29_init = a->mtf29
      gptt06_init = a->mtf06
      gptt00_init = a->mtf00
      gptt10_init = a->mtf10
      timbres = a->frtimbre
totaltva_init = 0
totaltva_init = a->frtv1 +a->frtv2 + a->frtv3 + a->frtv4
@12,46 say totaltva_init  pict    '@z 99999,999'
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
      chiff_aff_init  = c->chafec
      ***  aficher chiffre affaires client *****
      @12,55 say "Chiff aff: "
      @12,66 say chiff_aff_init  pict    '@z 99999,999'

      exit
   enddo exfact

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
      
	 @23,1 say 'Tapez la reference demand‚e ou espaces pour quitter'
      

   store .t. to debutart
   do while debutart
   do color with "X"
   @14,2  say "Lig"
   @14,7  say 'Ref'
   @14,23 say 'Designation'
   @14,37 say 'Q.stk'
   @14,45 say 'Q.liv'
   @14,54 say 'P.unt'
   @14,65 say 'P.tot'
      L=15
      do color with "F"
      @15,2 say lig pict '@z 999'
      @15,6 get gref
      read
      ind=0
      @23,1
      @15,6 say gref
      if len(trim(gref))=0
	 exit
      endif
      select d
      seek gref
      if .not. found()
	 do color with "R"
         @23,1 say 'reference ARTICLE erron‚e'
	 loop
      endif
            gdes=substr(desig,1,12)
            gstk=qtestk      

      refef=reff+'  F'+gref
      select e
      set order to 2
      seek refef
      if .not. found()
	 @24,0 say 'reference inexistante dans la facture'
	 loop
      endif
      @23,1
   select f
   delete all
   pack
      append blank
      replace reft with e->refrf,lbrt with d->desig,qlvt with e->qtevf
      replace punt with e->prvef,pgnt with e->qtevf*e->prvef,ctvt with e->ctvaf,cval with "S"

      gpnt=gpnt+pgnt
      GPTT= -e->qtevf*e->prvef
      ctva=E->CTVAF

      gliv=E->qtevf
      gpnt=E->prvef
      @l,23 say gdes            
      @l,36 say gstk picture '@z 999999'
      @l,52 say gpnt picture '@z 99999,999'
      @l,44 say gliv picture '@z 999999'
      GPTT=-gpnt*gliv
      @l,65 say gptt pict    '@z 999999,999'
      wqtea = gliv
      wpria = gpnt
      TVA1=0
      gptt17=0
      tva2=0
      gptt29=0
      tva3=0
      gptt06=0
      tva4=0
      gptt10=0
      tva0=0
      gptt00=0
      if ctva = 1
         tva1=gptt*18/100
         gptt17=gptt
      else
	 if ctva = 2
            tva2=gptt*29/100
            gptt29=gptt
	 else
	    if ctva = 3
               tva3=gptt*6/100
               gptt06=gptt
	    else
	    if ctva = 4
               tva4=gptt*12/100
               gptt10=gptt
	    else
	       if ctva = 0
		  tva0=0
                  gptt00=gptt
		  endif
	       endif
	    endif
	 endif
      endif
       TOTTVA= tva1+tva2+tva3+tva4
       @21,10 say 'CODE TVA '
       @21,20 SAY CTVA
       @21,65 say tottva pict    '@z 999999,999'
********pgnt with e->qtevf*e->prvef,ctvt with e->ctvaf
      suit=' '
      l=l+1
      do color with "F"
      suit=' '
      do while .not. suit $ 'MSQ'
	 suit='S'
         @23,77 get suit
         @23,1 say '[M] = Modifier [Q] = Quitter [S] = Supprimer [F] =Fin'
	 read
	 suit=upper(suit)
	 @l,77 say suit
	 @23,1
      enddo while .not. suit $ 'MSQ'
      if suit='Q'
         *****close data
         exit
      endif
    if suit='S'
    supp= ' '
      do color with "F"
      do while .not. supp $ 'VQ'
         supp='Q'
         @23,77 get supp
         @23,1 say '[V] = Confirmer la Suppression -  [Q] = Pour Quitter '
	 read
        supp=upper(supp)         
	 @23,1
      enddo while .not. supp $ 'VQ'
      if supp='Q'
         *****close data
         loop
         else
               select e
               delete
               pack
               select a
replace mttff with gpttg_init+gptt+TVA0+TVA1+TVA2+TVA3+TVA4
replace mtntf with gpnt_init+gptt+TVA0+TVA1+TVA2+TVA3+TVA4
replace frtv3 with tva3_init+tva3
replace frtv0 with tva0_init+tva0
REPLACE FRTV4 WITH TVA4_init+tva4
REPLACE FRTV1 WITH TVA1_init+tva1
REPLACE FRTV2 WITH TVA2_init+tva2
replace mtf17 with gptt17_init+gptt17
replace mtf29 with gptt29_init+gptt29
replace mtf06 with gptt06_init+gptt06
replace mtf00 with gptt00_init+gptt00
REPLACE MTF10 WITH GPTT10_init+gptt10

                       select d
                       replace qtestk with qtestk+gliv

exit

      endif

    endif


if suit='M'

      @l,44 get gliv picture '@z 999999'
      read
      if gpnt = 0
	 do color with "R"
         @23,1 say 'Q,LIV  DOIT ETRE > 0  '
	 loop
      endif


      @l,44 say gliv pict '@z 999999'
      @l,52 get gpnt pict '@Z 99999,999'
      read
      @l,52 say gpnt pict '@Z 99999,999'
      if gpnt < 0
	 do color with "R"
	 @23,1 say 'P.VENTE DOIT ETRE > 0  '
	 loop
      endif
      @23,1 say '                           '
      
       gpttm=gliv*gpnt
      @l,65 say gpttm pict    '@z 999999,999'
      if ctva = 1
         tva1=TVA1 + gpttM*18/100

         gptt17=GPTT17+gpttM
      else
	 if ctva = 2
            tva2= TVA2+gpttM*29/100
            gptt29=GPTT29+gpttM
	 else
	    if ctva = 3
               tva3=TVA3+gpttM*6/100
               gptt06=GPTT06+gpttM
	    else
	    if ctva = 4
               tva4=TVA4+gpttM*12/100
               gptt10=-GPTT10+gpttM
	    else
	       if ctva = 0
		  tva0=0
                  gptt00=GPTT00+gpttM
		  endif
	       endif
	    endif
	 endif
      endif
 endif
      



      enddo debutart
   
        


enddo trait
close procedure
return
****
***
*: EOF: BONLI.PRG
