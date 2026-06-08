*********************************
* enregistrements des payements *
* nom du programme mayem        *
* date 28/09/1988               *
*********************************
select a
use ffact index fnfact,fdfact,fcfact
select b
use vers index vers1,vers2,vers3
select c
use ftravp
select d
use msfcli index msfcli
SELECT g
use fichpft
store .t. to trait
do while trait
   dat=date()
   numv=0
   clear
   @5,0 to 13,79 double
   @ 7,22 say 'ENREGISTREMENT  DES  REGLEMENTS'
   @ 10,11 say 'Numero de Versement:'
   @ 23,10 say 'Tapez le numero demand‚ ou [enter] pour quitter'
   store .t. to exvers
   do while exvers
      	@ 10,32 get numv pict '@z 999999'
        read
        @ 23,0 
        if numv=0
           close data
           return
        endif
      	@ 10,32 say numv pict '@z 999999'
        select b
        seek numv
        if  found()
           rep=' '
           @ 23,0 say 'numero de bord. vers. deja sasie tapez [S] pour suite' get rep
           read
           @23,0
           rep=upper(rep)
           if rep <> 'S'
              loop
           endif 
        endif
        @ 11,11 say 'Date Versement:     ' get dat
        read
        @ 11,32 say dat
        if dat > date()
           @ 23,0 say "Date Versement > Aujourd'hui"
           loop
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
        exit
   enddo exvers
   store .t. to nvfac
   do while nvfac
   select c
   delete all
   pack
   clear
   @1,0 to 20,79 double
   ecr=0
   term=0
   numf=0
   annf=0
   mp1=0
   mp2=0
   mp3=0
   mp4=0
   spc='/'
   @2,22 say 'ENREGISTREMENT  des  REGLEMENTS'
   @3,60 say 'Nø Vers:'
   @3,69 say numv pict '@z 999999'
   @4,60 say 'Date:'
   @4,69 say dat
   @ 6,11 say 'Nø Facture:'
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
   store .t. to exfact
   do while exfact
      	@ 6,23 get numf pict '@z 999999'
        @ 6,29 say spc
        @ 6,30 get annf pict '@z 99'
        clear gets
      	@ 6,23 get numf pict '@z 999999'
        read
        @ 23,0 
        if numf=0
           term=1
           exit
        endif
        @ 6,30 get annf pict '@z 99'
        read
      	@ 23,00
      	@ 6,23 say numf pict '@z 999999'
        @ 6,30 say annf pict '@z 99'
        gnum=str(numf)
******
      numfa=substr(gnum,5,6)+substr(g->annpft,1,3)
      reff = numfa


******
****        numfa=substr(gnum,5,6)
****        gannf=str(annf)
****        annfa=substr(gannf,9,2)
****        reff=numfa+spc+annfa
        select a
        seek reff
        if .not. found()
           @ 23,0 say 'facture inexistante'
           loop
        endif
        if a->mtntf-(a->mtavr+a->mtdpf)<=0
           @23,0 say 'facture deja pay‚'
           loop
        endif
        exit
   enddo exfact
   if term=1
      exit
   endif
   @ 6,33 say 'Date Fc:'
   @ 6,42 say a->datef
   @ 7,5 to 11,68
   @ 8,11 say 'Code Client:'
   @ 8,23 say a->cdclf
   @ 8,29 say a->clclf
   @ 8,31 say 'Nom:'
   @ 8,36 say a->nmclf
   @ 9,11 say 'Montant Fc:'
   @ 9,23 say a->mtntf pict '@z 999 999,999'
   @ 9,35 say 'Avoir sur Fc:'
   @ 9,49 say a->mtavr pict '@z 999 999,999'
   @ 10,11 say 'Montant deja Pay‚:'
   @ 10,30 say a->mtdpf pict '@z 999 999,999'
   rst=a->mtntf-(a->mtavr+a->mtdpf)
   @ 10,42 say 'Reste:'
   @ 10,49 say rst pict '@z 999 999,999'
   ls=12
   l=13
   rp='O'
   mnt=0
   do while rp='O'
     mnt=0
     store .t. to payfac
     do while payfac
      @ls,11 say 'Montant … payer:' get mnt pict '@z 999 999,999'
      read
      @ ls,28 say mnt pict '@z 999 999,999'
      @23,0
      if mnt < 0 .or. mnt = 0
         @23,0 say 'Montant doit etre > zero'
         loop
      endif
      if mnt > rst
         @ 23,0 say 'Montant > … ce qui reste … payer'
         @23,33 say 'Le Reste est:'
         @23,47 say rst pict '@z 999 999,999'
         loop
      endif
      mp=0
      do while mp <> 4 .and. mp <> 5 .and. mp <> 6 .and. mp <> 8
         @ l,11 say 'Mode de Payement:' get mp pict '@z 99'
         @ 23,0 say '4 = cheque, 5 = virement, 6 = effet, 8 = espece'
         read
         @l,29 say mp pict '@z 99'
      enddo
      @l,31 say space(48)
      store .f. to chq,vir,eff,esp
      ncheque=0
      banqu=space(15)
      datch=ctod("00/00/00")
      do case
         case mp = 4
         store .t. to chq
         case mp = 5
         store .t. to vir
         case mp = 6
         store .t. to eff
         case mp = 8
         store .t. to esp
      endcase
      do while chq
         @l,31 say 'Cheque Nø:' get ncheque pict '@z 99999999999'
         read
         @23,0
         @l,42 say ncheque pict '@z 99999999999'
         if ncheque=0
            @23,0 say 'Nø cheque est obligatoire'
            loop
         endif
         @l,54 say 'Banque:' get banqu
         read
         banqu=upper(banqu)
         @l,62 say banqu
         @ 23,0
         if len(trim(banqu))=0
            @23,0 say 'la banque est obligatoire'
            loop
         endif
         exit
      enddo
      do while vir
         @l,31 say 'Banque:' get banqu
         read
         banqu=upper(banqu)
         @23,0
         @l,39 say banqu
*         if len(trim(banqu))=0
*            @23,0 say 'la banque est obligatoire'
*            loop
*         endif
         @l,54 say 'date:' get datch PICT '@D'
         read
         @ 23,0
         @l,60 say datch
*         if datch = ctod('  /  /  ')
*            @23,0 say "date est < aujourd'hui"
*            loop
*         endif
*         if datch < date()
*            @23,0 say "date est < aujourd'hui"
*            loop
*         endif
         exit
      enddo
      do while eff
         @l,31 say 'Banque:' get banqu
         read
         banqu=upper(banqu)
         @23,0
         @l,39 say banqu
         if len(trim(banqu))=0
            @23,0 say 'la banque est obligatoire'
            loop
         endif
         @l,54 say 'date echeance:' get datch
         read
         @ 23,0
         @l,69 say datch
         if datch = ctod('00/00/00')
            @23,0 say "date est < aujourd'hui"
            loop
         endif
         if datch < date()
            @23,0 say "date est < aujourd'hui"
            loop
         endif
         exit
      enddo
      do while esp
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
      select c
      append blank
      ecr=ecr+1
      replace numvers with numv,datvers with dat,numfact with reff
      replace natpaye with mp,mntvers with mnt
      replace numch with ncheque,banque with banqu
      replace datech with datch
      exit
    enddo payfac
    if ecr = 4
       exit
    endif
    rst=rst-mnt
    if rst=0
       exit
    endif
    rp=' '
    do while .not. rp $ 'ON'
       @23,0 say "y a t'il d'autres payement pour cett facture (O/N):" get rp
       read
       rp=upper(rp)
    enddo
    @23,0
    if rp='O'
       l=l+2
       ls=ls+2
       do case
         case ecr = 1
              mp1=mp
         case ecr = 2
              mp2=mp
         case ecr = 3
              mp3=mp
         case ecr = 4
              mp4=mp
       endcase
     else
        exit
     endif
   enddo rp='O'
   rep=' '
   @ 23,0 say '[Q] = Quitter autre touche = Valider:' get rep
   read
   @23,0
      rep=upper(rep)
      if rep='Q'
         close data
         return
      endif
      lec=1
      mntp=0
      do while lec <= ecr
         select c
         goto lec
         select b
         append blank
         replace numvers with c->numvers,datvers with c->datvers,numfact with c->numfact
         replace mntvers with c->mntvers,natpaye with c->natpaye,numch with c->numch
         replace banque with c->banque,datech with c->datech
         lec=lec+1
         mntp=mntp+mntvers
      enddo while lec<=ecr
      select a
      replace mtdpf with mtdpf+mntp
      select d
      seek a->cdclf
      if found()
         replace payec with payec+mntp
      endif
   enddo nvfac   
enddo trait
return
****
***

