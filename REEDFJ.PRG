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
********************************
set proc to preedfj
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
   ecr=0
   term=0
   numf=0
   annf=0
   spc='/'
   do color with "I"
   @2,19 say ' R E E D I T I O N   des   F A C T U R E S '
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
      gpnt=0
      totp=0
      ecr=0
      lec=0
      libf=space(75)
      sele b
      dele all
      pack
      refm=reff+'  F'
      @ 7,50 say reff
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
      *    IF A->CDCLF=999999
      *    CDET=0
      *    ELSE
      replace cdet with d->pvdet
      *    ENDIF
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
   do rdcdclj
   store .t. to edit
   do while edit
      do color with "F"
      clear
      do color with "I"
      @10,10 to 16,70  double
	 @11,17 say '                                                    '
	 @12,17 say '        s.v.p. alimentez votre imprimante           '
	 @13,17 say '                                                    '
	 @14,17 say '  en cas de problŠme tapez [A] pour annuler         '
	 @15,17 say '                                                    '
      rep=' '
      @14,62 get rep
      read
      rep=upper(rep)
      if rep = 'A'
	 exit
      endif
      do color with "F"
      clear
      @10,10 to 16,70 double
	 do color with "I"
	 @11,17 say '                                                    '
	 @12,17 say '              P  A  T  I  E  N  T  E  Z             '
	 @13,17 say '                                                    '
	 @14,17 say '            E D I T I O N  E N  C O U R S           '
	 @15,17 say '                                                    '
      totp=0
      lige=0
      lec=1
      l199="+--------+----------------------------+-----+---------+---------+---------+---+"
      l200="+--------+----------------------------+-----+---------+---------+---------+---+"
      l196=replicate(chr(196),80)
      l=0
      set device to print
      set print on
      set console off
      do rentredj
      select b
      * sel fichier trav
      goto 1
      do while lec <= ecr
	 if b->cval = 'A'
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
            do rentej
	    lige=0
	 endif
	 ?
         @prow(),1  say chr(033)
	 @prow(),2 say substr(b->reft,1,08)
         @prow(),10 say chr(033)
	 @prow(),11 say substr(b->lbrt,1,31)
         @prow(),39 say chr(033)
	 @prow(),40 say b->qlvt pict '@z 99999'
         @prow(),45 say chr(033)
	 @prow(),46 say b->punt pict '@z 99999,999'
         @prow(),55 say chr(033)
	 @prow(),56 say b->pgnt pict '@z 99999,999'
         @prow(),65 say chr(033)
	 @prow(),66 say b->cdet pict '@z 99999,999'
         @prow(),75 say chr(033)
	 if b->ctvt=0
	    @prow(),76 say "   "
	 endif
	 if b->ctvt=1
            @prow(),76 say "19%"
	 endif
	 if b->ctvt=2
            @prow(),76 say "30%"
	 endif
	 if b->ctvt=3
            @prow(),76 say "07%"
	 endif
	 if b->ctvt=4
            @prow(),76 say "13%"
	 endif
         @prow(),79 say chr(033)
	 totp=totp+b->pgnt
	 lec=lec+1
	 if lec > ecr
	    exit
	 endif
	 skip
	 l=l+1
      enddo
      *  replace a->mtf17 with gptt17
      *  replace a->mtf29 with gptt29
      *  replace a->mtf06 with gptt06
      *  replace a->mtf00 with gptt00
      ?
      @prow(),1 say l199
      if a->fremf > 0 .or. a->mtrmf > 0
	 lige=lige+1
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
         @prow(),55 say chr(033)
	 @prow(),56 say totp pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
	 @prow(),15 say " REMISE  "
	 @prow(),30 say a->fremf pict '@z 99.99'
	 @prow(),36 say "%"
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
         @prow(),55 say chr(033)
	 @prow(),56 say a->mtrmf pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
      endif
      if a->mtrmf > 0
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
         @prow(),55 say chr(033)
	 @prow(),56 say a->mtrmf pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
	 ?
	 @prow(),1  say l199
      endif
      netf =0
      netf=totp-a->mtrmf
      ?
      @prow(),1 say chr(033)
      @prow(),10 say chr(033)
      @prow(),15 say " NET FACTURE  "
      @prow(),39 say chr(033)
      @prow(),45 say chr(033)
      @prow(),55 say chr(033)
      @prow(),56 say netf pict '@z 99999,999'
      @prow(),65 say chr(033)
      @prow(),75 say chr(033)
      @prow(),79 say chr(033)
      if a->frtv3 > 0
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
	 @prow(),15 say " T.V.A  "
         @prow(),30 say '07.00'
	 @prow(),36 say "%"
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
	 @prow(),46 say a->mtf06 pict '@z 99999,999'
         @prow(),55 say chr(033)
	 @prow(),56 say a->frtv3 pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
      endif
      if a->frtv1 > 0
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
	 @prow(),15 say " T.V.A  "
         @prow(),30 say '19.00'
	 @prow(),36 say "%"
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
	 @prow(),46 say a->mtf17 pict '@z 99999,999'
         @prow(),55 say chr(033)
	 @prow(),56 say a->frtv1 pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
      endif
      if a->frtv2 > 0
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
	 @prow(),15 say " T.V.A  "
         @prow(),30 say '30.00'
	 @prow(),36 say "%"
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
	 @prow(),46 say a->mtf29 pict '@z 99999,999'
         @prow(),55 say chr(033)
	 @prow(),56 say a->frtv2 pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
      endif
      if a->frtv4 > 0
	 ?
         @prow(),1 say chr(033)
         @prow(),10 say chr(033)
	 @prow(),15 say " T.V.A  "
         @prow(),30 say '13.00'
	 @prow(),36 say "%"
         @prow(),39 say chr(033)
         @prow(),45 say chr(033)
	 @prow(),46 say a->mtf10 pict '@z 99999,999'
         @prow(),55 say chr(033)
	 @prow(),56 say a->frtv4 pict '@z 99999,999'
         @prow(),65 say chr(033)
         @prow(),75 say chr(033)
         @prow(),79 say chr(033)
      endif

	 if a->frtimbre > 0
	    ?
            @prow(),1 say chr(033)
            @prow(),10 say chr(033)
	    @prow(),15 say " TIMBRES  "
	    @prow(),30 say '     '
	    @prow(),36 say " "
            @prow(),39 say chr(033)
            @prow(),45 say chr(033)
            @prow(),55 say chr(033)
	    @prow(),56 say a->frtIMBRE pict '@z 99999,999'
            @prow(),65 say chr(033)
            @prow(),75 say chr(033)
            @prow(),79 say chr(033)
	 endif
	 if a->augtva > 0
	    ?
            @prow(),1 say chr(033)
            @prow(),10 say chr(033)
	    @prow(),15 say " AUGMENT/ TVA / 25% "
            @prow(),39 say chr(033)
            @prow(),45 say chr(033)
            @prow(),55 say chr(033)
	    @prow(),56 say a->AUGTVA pict '@z 99999,999'
            @prow(),65 say chr(033)
            @prow(),75 say chr(033)
            @prow(),79 say chr(033)
	 endif

      ?
      @prow(),1 say chr(033)
      @prow(),10 say chr(033)
      @prow(),15 say " NET  A  PAYER  "
      @prow(),39 say chr(033)
      @prow(),45 say chr(033)
      @prow(),55 say chr(033)
      @prow(),56 say a->mtntf pict '@z 99999,999'
      @prow(),65 say chr(033)
      @prow(),75 say chr(033)
      @prow(),79 say chr(033)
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
      do while .not. rep $ 'ON'
	 do color with "F"
	 clear
	 @23,0 say 'Voulez Vous Re‚diter Cette Facture  (O/N):' get rep
	 read
	 rep=upper(rep)
      enddo
      if rep ='O'
	 loop
      else
	 exit
      endif
   enddo while edit
   *   endif
enddo trait
close procedure
return
****
*: EOF: REEDF.PRG
