******debut correction bon de livraison******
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
               gliv=qlvt
               suit=cval
               gpnt=punt
               gstk=qskt
               if suit <> 'A'
                  gpttg=gpttg-pgnt
                  if ctvt = 1
                     tva1=tva1-gpnt*17/100
                  else
                     if ctvt = 2
                        tva2=tva2-gpnt*29/100
                     endif
                  endif
               endif
               do while  .t.
                  @mlig,43 get gliv pict '@z 999999'
                  read
                  @mlig,43 say gliv pict '@z 999999'
                  if gliv=0
                     @23,0 say 'Qte livr‚e doit exister'
                     loop
                  endif
                  if gliv < 0
                     @23,0 say 'Qte livr‚e doit etre > 0'
                     loop
                  endif
                  gptt=gliv*gpnt
                  if ctvt = 1
                     tva1=tva1+gptt*17/100
                     else
                        if ctvt = 2
                           tva2=tva2+gptt*29/100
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
                        tva1=tva1-gptt*17/100
                     else
                        if ctvt = 2
                           tva2=tva2-gptt*29/100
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
                        tva1=tva1-gptt*17/100
                     else
                        if ctvt = 2
                           tva2=tva2-gptt*29/100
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
                     gref=upper(gref)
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
                    enddo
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
                      return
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
