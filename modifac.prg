*:*********************************************************************
*:
*:      Programme: REEDF.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 04/09/93     11:57
*:
*:     Appel‚ par: STC03.PRG                     
*:
*:        Appelle: DATE()         (function  in ?)
*:               : STR()          (function  in ?)
*:               : SUBSTR()       (function  in ?)
*:               : FOUND()        (function  in ?)
*:               : SPACE()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : RDCDCL         (procedure in PREEDF.PRG)
*:               : UPPER()        (function  in ?)
*:               : REPLICATE()    (function  in ?)
*:               : CHR()          (function  in ?)
*:               : RENTE          (procedure in PREEDF.PRG)
*:               : @PROW()        (function  in ?)
*:               : ?CHR()         (function  in ?)
*:
*:        Utilise: FFACT.DBF      
*:               : FTRAV.DBF      
*:               : FMACT.DBF      
*:               : MSFART.DBF     
*:               : DCDCL.DBF      
*:               : MSFCLI.DBF     
*:
*:          Index: FNFACT.IDX
*:               : FMACT1.IDX
*:               : MSFART.IDX
*:               : MSFCLI.IDX
*:
*:   Document‚ le: 04/09/93 at 16:55               FoxDoc  version 1.0
*:*********************************************************************
*********************************
*         E D I T I O N         *
*         des factures          *
*   nom du programme reedf      *
*        date 03/12/1988        *
*********************************
set proc to preedf
select a
use ffact index fnfact
select b
use ftrav
select c
use fmact index fmact1
select d
use msfart index msfart
sele e
use dcdcl
sele f
use msfcli index msfcli
select g
use fichpft
store .t. to trait
do while trait
   DO COLOR WITH "F"
   clear
   @1,0 to 15,79 double
   gliv=0
   gpttg=0
   tva0=0
   tva1=0
   tva2=0
   tva3=0
   tva0s=0
   tva1s=0
   tva2s=0
   tva3s=0
   gptt17=0
   gptt29=0
   gptt06=0
   gptt00=0
   reptva="O"
   ecr=0
   term=0
   numf=0
   annf=0
   spc='/'
   do color with "I"
   @2,19 say ' M O D I F I C A T I O N   des   F A C T U R E S '
   @4,60 say ' Date: '
   do color with "F"
   @4,69 say date()
   do color with "I"
   @ 6,11 say 'R‚f. Fact :'
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
   store .t. to exfact
   do while exfact
      do color with "F"
      @ 6,23 get numf pict '@z 999999'
      @ 6,29 say spc
      ANNF=2010
      @ 6,30 say annf pict '9999'
      @ 6,30 get annf pict '9999'
      clear gets
      @ 6,23 get numf pict '@z 999999'
      read
      @ 23,0
      if numf=0
	 close data
	 close proc
	 return
      endif
      @ 6,30 say annf pict '9999'
      @ 6,30 get annf pict '9999'
      read
      @ 23,00
      @ 6,23 say numf pict '@z 999999'
      @ 6,30 say annf pict '9999'
      gnum=str(numf)
      numfa=substr(gnum,5,6)+substr(g->annpft,1,5)
**      gannf=str(annf)
***      annfa=substr(gannf,9,2)
*****      reff=numfa+spc+annfa
      reff = numfa
      @ 6,50 say reff
      select a
      seek reff
      if .not. found()
	 do color with "R"
	 @ 23,0 say 'R‚f. Fac. Inexistant'
	 loop
      endif
      gpttg=a->mttff
      grem=a->fremf
      gmrem=a->mtrmf
      tva1=a->frtv1
      tva2=a->frtv2
      tva3=a->frtv3
      tva0=A->FRTV0
      tva4=a->frtv4
      gptt17=a->mtf17
      gptt29=a->mtf29
      gptt06=a->mtf06
      gptt00=a->mtf00
      gptt10=a->mtf10       
      TIMBRES=a->FRTIMBRE
      if a->augtva > 0
       reptva="O"
      endif
      cltva=1
      gpnt=a->mtntf
      gmpy=a->mpayf
      pris=a->mppar
      mntreg=a->mtdpf
      ecr=a->nmblf
      gptt00s=0
      GNMBL=a->numbf
      gcdcl=a->cdclf
      gclcl=a->clclf
      ncom=a->nmbcf
      dtcom=a->datcf
   **   @5,40 say gnmcl

      select f
      seek gcdcl
      cltva=f->tva
      nprn=f->clie
      gnmcl=f->clie
      nature=a->declare
      timbres=a->FRTIMBRE
         avancl=0
         avancp=0
         MNTREP=0
         avancp=0
         avancc=0
         mntrec=0




      gpnt=0
      totp=0
      ecr=0
      lec=0
      libf=space(75)
      sele b
      dele all
      pack
      refm=reff+'  F'
      sele c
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
      sele f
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
      exit
   enddo exfact
   store .t. to debut
   do while debut
      sele d
      seek c->refrf
      sele b
      append blank
      replace reft with c->refrf,lbrt with d->desig,qlvt with c->qtevf
      replace punt with c->prvef,pgnt with c->qtevf*c->prvef,ctvt with c->ctvaf
      gpnt=gpnt+pgnt
      replace cdet with d->pvdet
      ecr=ecr+1
      sele c
      skip
      if eof() .or. (numbf+natdf <> refm)
	 exit
      else
	 loop
      endif
   enddo debut
   np=a->mtntf

	 close data
	 close proc
	 return
   ENDDO TRAIT
