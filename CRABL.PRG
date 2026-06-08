*********************************
* enregistrements des factures  *
* nom du programme crabl        *
* date 30/04/1988               *
*********************************
set talk off
set date french
ctltb='ABCDEFGHIJKLMNPQRSTWXYZ'
select a
use ffact index fnfact,fdfact,fcfact
select b
use fichpft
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
   select f
   delete all
   pack
   gftm=0
   gcdcl=0
   gclcl=' '
   nprn=space(25)
   ncom=space(10)
   dtcom= ctod('  /  /  ')   
   gmpy=space(30)
   pris=space(30)
   gmrem=0.000
   term=0 
   clear
   @5,0 to 16,79 double
   @ 7,22 say 'ENREGISTREMENT DES F A C T U R E S'
   @ 10,11 say 'Donner La Reference Client:'
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
   select c
   store .t. to excli
   do while excli
      	@ 10,40 get gcdcl picture '@z 999999'
        read
        @ 23,10 say '                                                        '
        if gcdcl  = 0
           close data
           return
        endif
      	@ 23,00
      	@ 10,40 say gcdcl
        select C
        seek gcdcl
        if .not. found()
           @ 23,0 say 'client inconnu'
           loop
        endif
        nprn=clie
        gmpy=mdp
        if gcdcl = 999999
           gclcl=' '
           @ 10,47 say ' ' 
           @ 12,11 say 'Nom & Prenom:' get nprn
           read
           @ 12,25 say nprn
         else
             @ 10,47 get gclcl
             read
             @ 10,47 say gclcl
             gclcl=upper(gclcl)
             tot=str(gcdcl)
             totcdl=val(subs(tot,5,1))+val(subs(tot,6,1))+val(subs(tot,7,1))+val(subs(tot,8,1))+val(subs(tot,9,1))+val(subs(tot,10,1))
             rst = mod(totcdl,21)
             rst=rst+1
             rsta = subs(ctltb,rst,1)
             if rsta # gclcl
                @ 23,0 say 'erreur cl‚e'
                loop
             endif
             @ 12,11 say 'Nom & prenom:'
             @ 12,25 say nprn
         endif
         store .t. to cntd
         do while cntd
            @ 14,11 say 'nø commande:' get ncom
            read
            @ 14,24 say ncom
            if len(trim(ncom)) < 1
               @14,35 say '                 '                       
               exit
            endif 
            @14,35 say 'date:' get dtcom
            read
            @ 14,41 say dtcom
            @23,0
            if dtcom <= date() 
               exit
            endif
            @ 23,0 say "date > aujourd'hui"
            loop
          enddo cntd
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
             gchap=0
             gnmcl=nprn
             exit
            enddo excli
   gnmbl1= b->nblpft+1
   gnmbl=str(gnmbl1,6)+substr(b->annpft,1,3)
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
   l=9
   ecr=0
   fin=0
   gref=space(16)
   gliv=0
   gpttg=0
   tva1=0
   tva2=0
   ind=0
   lig=1
   do while l <=19
      @l,1 say lig pict '@z 999'
      @L,5 get gref
      if ind=0
         @23,0 say 'Tapez la reference demand‚e ou espaces pour quitter'
      endif
      read
      ind=0
      @23,0
      gref=upper(gref)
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
      enddo lig>1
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
      else
         if ctva = 2
            tva2=tva2+gptt*29/100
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
      enddo while .not. suit $ 'ACQSF'
         if suit = 'C'
            gpttg=gpttg-gptt
            if ctva = 1
               tva1=tva1-gptt*17/100
            else
               if ctva = 2
                  tva2=tva2-gptt*29/100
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
         replace reft with gref,lbrt with gdes,qskt with gstk,qlvt with gliv
         replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva
         ecr=ecr+1
         if suit ='A'
            gpttg=gpttg-gptt
            if ctvt = 1
               tva1=tva1-gptt*17/100
            else
               if ctvt = 2
                  tva2=tva2-gptt*29/100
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
         enddo while eff
   enddo l<=19
   if gpttg=0
      term=1
   endif
   if term=1
      loop
   endif
   grem=0
store .t. to majbl
do while majbl
   do finbl
   if term=1
      exit
   endif
   rep=' '
   @ 23,0 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
   read
   @23,0
   rep=upper(rep)
   if rep = 'C'
      do corbl
      if term = 1
         exit
      endif
      loop
   endif
   if rep ='Q'
      term=1
      exit
   endif
   do majf
   exit
enddo majbl
clear
if term = 0
 store .t. to edit
 do while edit
   clear
   @10,17 say '****************************************************'
   @11,17 say '*                                                  *'
   @12,17 say '*       s.v.p. alimentez votre imprimante          *'
   @13,17 say '*                                                  *'
   @14,17 say '* en cas de problŠme tapez [A] pour annuler         *'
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
   totp=0
   lige=0
   lec=1
   l=7
   set device to print
   set print on
   do entete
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
      @l,2 say lige pict '@z 999'
      @l,6 say f->qlvt pict '@z 999999'
      @l,13 say f->reft
      @l,30 say f->lbrt
      @l,56 say f->punt pict '@z 999 999,999'
      @l,69 say f->pgnt pict '@z 999 999,999'
      totp=totp+f->pgnt
      lec=lec+1
      if lec > ecr
         exit
      endif
      skip
      l=l+1
      if l > 49
         @l,50 say 'Total … reporter:'
         @l,69 say totp pict '@z 999 999,999'
         l=7
         do entete
      endif
   enddo
   @50,69 say totp pict '@z 999 999,999'
   if a->fremf > 0 .or. a->mtrmf > 0
      @51,2 say 'Remise:'
      if a->fremf > 0
         @51,9 say a->fremf pict '@z 99.99'
      endif
      @51,15 say a->mtrmf pict '@z 999,999'
   endif 
      @51,23 say 'Tva17%:'
      @51,31 say a->frtv1 pict '@z 999,999'
      @51,39 say 'Tva29%:'
      @51,47 say a->frtv2 pict '@z 999,999'
      @52,2  say 'Timbrages:'
      @52,12 say a->frtmf pict '@z 999,999'
      @52,69 say a->mtntf pict '@z 999 999,999'
      @53,2 say 'Mode de Payement:'
      @53,20 say a->mpayf
      @54,2 say 'Pris Par:'
      @54,20 say a->mppar
      ?
      set print off
      set device to screen
      rep=' '
      do while .not. rep $ 'ON'
         clear
         @23,0 say 'Voulez Vous Re‚diter la Facture:' get rep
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
enddo trait
****
***

