*********************************
* enregistrements des avances   *
* nom du programme avance       *
* date 22/10/1988               *
*********************************
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
select a
use msfcli index msfcli
select b
use favance index favance1,favance2
store .t. to trait
do while trait
   clear
   l=16
   gcdcl=0
   mnt=0
   mp=0
   nprn=space(25)
   gclcl=' '
   @5,0 to 18,79 double
   @ 7,22 say 'ENREGISTREMENT DES A V A N C E S'
   @ 10,11 say 'Donner La Reference Client:'
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
   select c
   store .t. to excli
   do while excli
      	@ 10,40 get gcdcl pict '@z 999999'
        read
        @ 23,10 say '                                                        '
        if gcdcl  = 0
           close data
           return
        endif
      	@ 23,00
      	@ 10,40 say gcdcl pict '@z 999999'
        select a
        seek gcdcl
        if .not. found()
           @ 23,0 say 'client inconnu'
           loop
        endif
        nprn=clie
        avancp=payep-(chafep-avrep)
        avancc=payec-(chafec-avrec)
        avancl=avancp+avancc
        if gcdcl = 999999
           @ 23,0 say 'avance inaccept‚e pour les comptants'
           loop 
        endif
        @ 10,47 get gclcl
        read
        @ 10,47 say gclcl
        gclcl=upper(gclcl)
        qot=gcdcl/21
        qot=int(qot)
        val1=qot*21
        rst = gcdcl-val1+1
        rsta = subs(ctltb,rst,1)
        if rsta # gclcl
           @ 23,0 say 'erreur cl‚e'
           loop
        endif
        if avancl < 0
           reste = ((chafep-avrep)-payep)+((chafec-avrec)-payec)
           @23,0 say 'avance inaccept‚e le solde est debiteur de:'
           @23,44 say reste pict '@z 999 999,999'
           loop
        endif
        @ 12,11 say 'Nom & prenom:'
        @ 12,25 say nprn
        exit
   enddo excli
     store .t. to payav
     do while payav
      @14,11 say 'Montant … payer:' get mnt pict '@z 99 999,999'
      read
      @ 14,28 say mnt pict '@z 99 999,999'
      @23,0
      if mnt < 0 .or. mnt = 0
         @23,0 say 'Montant doit etre > zero'
         loop
      endif
      mp=0
      do while mp <> 4 .and. mp <> 6 .and. mp <> 8
         @ l,11 say 'Mode de Payement:' get mp pict '@z 99'
         @ 23,0 say '4 = cheque 6 = effet 8 = espece'
         read
         @l,29 say mp pict '@z 99'
      enddo
      store .f. to chq,esp,eff
      ncheque=0
      banqu=space(15)
      datch=ctod("00/00/00")
      do case
         case mp = 4
         store .t. to chq
         case mp = 8
         store .t. to esp
         case mp = 6
         store .t. to eff
      endcase
      @l,31 say space(47)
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
      select b
      append blank
      replace refc with gcdcl,datv with date(),mntv with mnt,natpay with mp
      replace nmch with ncheque,banq with banqu
      select a
      replace payec with payec+mnt
      exit
     enddo payav
enddo trait
**
***
*
