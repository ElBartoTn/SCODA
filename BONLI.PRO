*********************************
* enregistrements des factures  *
* nom du programme crabl        *
* date 30/04/1988               *
*********************************
set procedure to procBL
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
   dtcom= ctod('  /  /  ')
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
   SET COLOR TO B
   clear
   @5,0 to 20,79 double
   SET COLOR TO G
   @ 7,22 say 'ENREGISTREMENT DES VENTES'
   SET COLOR TO W
   @ 10,11 say 'Donner Le Code du   Client:'
   SET COLOR TO R
   @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
   select c
   store .t. to excli
   do while excli
       SET COLOR TO GR
       @ 10,40 get gcdcl pict '@z 999999'
        read
        @ 23,10 say '                                                        '
        if gcdcl  = 0
           close data
           return
        endif
       @ 23,00
       @ 10,40 say gcdcl pict '@z 999999'
        select C
        seek gcdcl
        if .not. found()
           SET COLOR TO R
           @ 23,0 say 'client inconnu'
           loop
        endif
        SET COLOR TO W
        cltva=tva
        nprn=clie
        avancp=payep-(chafep-avrep)
        avancc=payec-(chafec-avrec)
        avancl=avancp+avancc
        gmpy=mdp
        if gcdcl = 999999
           gclcl=' '
           @ 10,47 say ' '
           @ 12,11 say 'Nom & Prenom:' get nprn
           read
           @ 12,25 say nprn
          else
     *        @ 10,47 get gclcl
     *        read
     *        @ 10,47 say gclcl
     *        gclcl=upper(gclcl)
     *        qot=gcdcl/21
     *        qot=int(qot)
     *        val1=qot*21
     *        rst = gcdcl-val1+1
     *        rsta = subs(ctltb,rst,1)
     *        if rsta # gclcl
     *           @ 23,0 say 'erreur cl‚e'
     *           loop
     *         endif
             @ 12,11 say 'Nom & prenom:'
             @ 12,25 say nprn
     *    endif
             @ 13,11 say 'Adresse:'
             @ 13,25 say adre
	     @ 14,11 SAY 'Remise/Bli:'
             @ 14,26 SAY REMISEBL PICT '@Z 99.99'
             rembl=remisebl

             @ 14,40 SAY 'REMISE/FAC :'
             @ 14,53 SAY REMISEFA PICT '@Z 99.99'
             remfa=remisefa
             @ 14,26 GET REMBL PICT '@Z 99.99'
             READ
             @ 14,26 SAY REMBL PICT '@Z 99.99'
             @ 14,53 GET REMFA PICT '@Z 99.99'
             READ
             @ 14,53 SAY REMFA PICT '@Z 99.99'
         ENDIF
         store .t. to cntd
         do while cntd
            @ 16,11 say 'nø commande:' get ncom
            read
            @ 16,24 say ncom
            if len(trim(ncom)) < 1
               @16,35 say '                 '
               exit
            endif
            @16,35 say 'date:' get dtcom
            read
            @ 16,41 say dtcom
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
   @2,22 say 'ENREGISTREMENT des VENTES'
   @4,46 say 'Bl. Num:'
   @4,55 say gnmbl
   @5,0 say 'Code Client:'
   @5,13 say gcdcl pict '@z 999999'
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
            @L,51 GET GPNT PICT '@Z 99999,999'
      READ
      @L,51 SAY GPNT PICT '@Z 99999,999'
      IF GPNT = 0
        @23,0 SAY 'P.VENTE DOIT ETRE > 0  '
        LOOP
        ENDIF
      IF GPNT < 0
        @23,0 SAY 'P.VENTE DOIT ETRE > 0  '
        LOOP
        ENDIF
        @23,0 SAY '                           '
        GPNT=GPNT-((GPNT*REMBL)/100)
        @L,51 SAY GPNT PICT '@Z 99999,999'
      gptt=gliv*gpnt
      if ctva = 1
         tva1=tva1+gptt*17/100
      else
         if ctva = 2
	    tva2=tva2+gptt*29/100
      else
	 if ctva = 3
	    tva3=tva3+gptt*6/100
      else
	 if ctva = 0
	    tva0=0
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
	    else
	       if ctva = 3
		  tva3 = tva3-gptt*6/100
	    else
	       if ctva = 0
		  tva0 = 0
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
         replace reft with gref,lbrt with d->desig,qskt with gstk,qlvt with gliv
         replace punt with gpnt,pgnt with gptt,cval with suit,ctvt with d->ctva
*	  IF GCDCL=999999
*	     CDET=0
*	     ELSE
         REPLACE CDET WITH D->PVDET
*	  ENDIF
         ecr=ecr+1
         if suit ='A'
            gpttg=gpttg-gptt
            if ctvt = 1
               tva1=tva1-gptt*17/100
            else
               if ctvt = 2
		  tva2=tva2-gptt*29/100
	    else
	       if ctvt = 3
		  tva3 = tva3-gptt*6/100
	    else
	       if ctvt = 0
		  tva0 = 0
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
      gpnt=gpttg+gmrem
      if tva1 > 0
         tva1=tva1+tva1s
      endif
      if tva2 > 0
         tva2=tva2+tva2s
      endif
      if tva3 > 0
	 tva3 = tva3+tva3s
      endif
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
   do majf
   exit
enddo majbl
clear
if term = 0
 select b
 use
 use dcdcl
 np=gpnt
 do dcdcl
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
   totp=0
   lige=0
   lec=1
   l=0
   set device to print
   set print on
   set console off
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
*      @prow()+1,0 say lige pict '@z 999'
*      @prow(),pcol()+1 say f->qlvt pict '@z 999999'
      @prow()+1,0 say CHR(27)+"E"+chr(15)
*      @prow(),pcol()+1
       ??' R‚f :'
       ??f->reft
*      ??" "
      ??f->lbrt
*     ??SPACE(21)
      ??SPACE(08)
      ??CHR(27)+"F"+chr(18)
      @prow(),pcol()+1 say f->qlvt pict '@z 999999'
      ??SPACE(03)
      if f->punt < 10
         @prow(),pcol()+4 say '0,00'
         @prow(),pcol()   say f->punt pict '9'
      else
         if f->punt < 100
            @prow(),pcol()+4 say '0,0'
            @prow(),pcol()   say f->punt pict '99'
         else
            if f->punt < 1000
               @prow(),pcol()+4 say '0,'
               @prow(),pcol()   say f->punt pict '999'
            else
               @prow(),pcol() say f->punt pict '@z 99999,999'
            endif
         endif
      endif
      if f->pgnt < 10
         @prow(),pcol()+6 say '0,00'
         @prow(),pcol()   say f->pgnt pict '9'
      else
         if f->pgnt < 100
            @prow(),pcol()+6 say '0,0'
            @prow(),pcol()   say f->pgnt pict '99'
         else
            if f->pgnt < 1000
               @prow(),pcol()+6 say  '0,'
               @prow(),pcol()   say f->pgnt pict '999'
            else
               @prow(),pcol()+1 say f->pgnt pict '@z 999999,999'
            endif
         endif
      endif
   IF C->NATCLI='R'
      if f->CDET < 10
         @prow(),pcol()+6 say '0,00'
         @prow(),pcol()   say f->CDET pict '9'
      else
         if f->CDET < 100
            @prow(),pcol()+6 say '0,0'
            @prow(),pcol()   say f->CDET pict '99'
         else
            if f->CDET < 1000
               @prow(),pcol()+6 say  '0,'
               @prow(),pcol()   say f->CDET pict '999'
            else
               @prow(),pcol()+1 say f->CDET pict '@z 999999,999'
            endif
         endif
      endif
  ENDIF
      totp=totp+f->pgnt
      lec=lec+1
      if lec > ecr
         exit
      endif
      skip
      l=l+1
*     if l > 29
*        ?
*        ?space(66)
*        ?SPACE(28)
*        ??CHR(27)+'E'+'Total Facture :'+CHR(27)+'F'
*        ??SPACE(15)
*        if totp < 10
*           @prow(),pcol()+5 say '0,00'
*           @prow(),pcol()   say totp pict '9'
*        else
*           if totp < 100
*              @prow(),pcol()+5 say '0,0'
*              @prow(),pcol()   say totp pict '99'
*           else
*              if totp < 1000
*                 @prow(),pcol()+5 say '0,'
*                 @prow(),pcol()   say totp pict '999'
*              else
*                 @prow(),pcol() say totp pict '@z 999999,999'
*              endif
*           endif
*        endif
*         saut = 0
*         do while saut < 21
*            ?
*            saut=saut+1
*         enddo
*         do entete
*         l=0
*      endif
   enddo
*  do while l < 30
   DO WHILE L < 30
      l=l+1
      ?
   enddo
*        ?SPACE(28)
*        ??CHR(27)+'E'+'Total Facture :'+CHR(27)+'F'
*        ??SPACE(15)
*        if totp < 10
*           @prow(),pcol()+5 say '0,00'
*           @prow(),pcol()   say totp pict '9'
*        else
*           if totp < 100
*              @prow(),pcol()+5 say '0,0'
*              @prow(),pcol()   say totp pict '99'
*           else
*              if totp < 1000
*                 @prow(),pcol()+5 say '0,'
*                 @prow(),pcol()   say totp pict '999'
*              else
*                 @prow(),pcol() say totp pict '@z 999999,999'
*              endif
*           endif
*        endif
*  if a->fremf > 0 .or. a->mtrmf > 0
*     ?SPACE(28)
*     ??CHR(27)+'E'+'Remise : '+CHR(27)+'F'
*     if a->fremf > 0
*        @prow(),pcol() say a->fremf pict '@z 99.99'
*        ??SPACE(16)
*     else
*        ??space(21)
*     endif
*     if a->mtrmf < 10
*        @prow(),pcol()+5 say '0,00'
*        @prow(),pcol()   say a->mtrmf pict '9'
*     else
*        if a->mtrmf < 100
*           @prow(),pcol()+5 say '0,0'
*           @prow(),pcol()   say a->mtrmf pict '99'
*        else
*           if a->mtrmf < 1000
*              @prow(),pcol()+5 say '0,'
*              @prow(),pcol()   say a->mtrmf pict '999'
*           else
*              @prow(),pcol() say a->mtrmf pict '@z 99 999,999'
*           endif
*        endif
*     endif
*  else
*     ??space(18)
*  endif
*     if a->frtv1 > 0
*        ?SPACE(28)
*        ??CHR(27)+'E'+'T. V. A. 17%  :'+CHR(27)+'F'
*        ??SPACE(15)
*        if a->frtv1 < 10
*           @prow(),pcol()+5 say '0,00'
*           @prow(),pcol()   say a->frtv1 pict '9'
*        else
*           if a->frtv1 < 100
*              @prow(),pcol()+5 say '0,0'
*              @prow(),pcol()   say a->frtv1 pict '99'
*           else
*              if a->frtv1 < 1000
*                 @prow(),pcol()+5 say '0,'
*                 @prow(),pcol()   say a->frtv1 pict '999'
*              else
*                 @prow(),pcol() say a->frtv1 pict '@z 99 999,999'
*              endif
*           endif
*        endif
*     else
*        ??space(19)
*     endif
*     if a->frtv2 > 0
*        ?SPACE(28)
*        ??CHR(27)+'E'+'T. V. A.  29% :'+CHR(27)+'F'
*        ??SPACE(15)
*        if a->frtv2 < 10
*           @prow(),pcol()+5 say '0,00'
*           @prow(),pcol()   say a->frtv2 pict '9'
*        else
*           if a->frtv2 < 100
*              @prow(),pcol()+5 say '0,0'
*              @prow(),pcol()   say a->frtv2 pict '99'
*           else
*              if a->frtv2 < 1000
*                 @prow(),pcol()+5 say '0,'
*                 @prow(),pcol()   say a->frtv2 pict '999'
*              else
*                 @prow(),pcol() say a->frtv2 pict '@z 99 999,999'
*              endif
*           endif
*        endif
*     else
*        ??space(19)
*     endif
*     ??space(10)
**     if totp < 10
**        @prow(),pcol()+6 say '0,00'
**        @prow(),pcol()   say totp pict '9'
**     else
**        if totp < 100
**           @prow(),pcol()+6 say '0,0'
**           @prow(),pcol()   say totp pict '99'
**        else
**           if totp < 1000
**              @prow(),pcol()+6 say '0,'
**              @prow(),pcol()   say totp pict '999'
**           else
**              @prow(),pcol()+1 say totp pict '@z 999999,999'
**           endif
**        endif
**     endif
*     ?
*     ?
*     ??SPACE(28)
*     ??CHR(27)+'E'+'TOTAL FACTURE :'+CHR(27)+'F'
*     ??SPACE(14)
*    if a->mtntf < 10
*        @prow(),pcol()+5 say '0,00'
*        @prow(),pcol()    say a->mtntf pict '9'
*     else
*        if a->mtntf < 100
*           @prow(),pcol()+5 say '0,0'
*           @prow(),pcol()    say a->mtntf pict '99'
*        else
*           if a->mtntf < 1000
*              @prow(),pcol()+5 say '0,'
*              @prow(),pcol()    say a->mtntf pict '999'
*           else
*              @prow(),pcol() say a->mtntf pict '@z 999 999,999'
*           endif
*        endif
*     endif
*     ?
*     ?libf
*     if mntreg > 0
*        ?'********** MONTANT PAYE SUR AVANCE: '
*        if mntreg < 10
*           @prow(),pcol()+6 say '0,00'
*           @prow(),pcol()   say mntreg pict '9'
*        else
*           if mntreg < 100
*              @prow(),pcol()+6 say '0,0'
*              @prow(),pcol()   say mntreg pict '99'
*           else
*              if mntreg < 1000
*                 @prow(),pcol()+6 say '0,'
*                 @prow(),pcol()   say mntreg pict '999'
*              else
*                 @ prow(),pcol() say mntreg pict '@z 999 999,999'
*              endif
*           endif
*        endif
*        ??' **********'
*     else
*        ?
*     endif
*     if len(trim(a->mppar)) > 0
*        ?' Pris Par: '
*        ??a->mppar
*     else
*        ?
*     endif
*     ?
*     ?space(21)
*     ??a->mpayf
      saut=0
      do while saut < 13
         saut=saut+1
         ?
      enddo
      set print off
      set device to screen
      rep=' '
      do while .not. rep $ 'ON'
         clear
         @23,0 say 'Voulez Vous Re‚diter le B.L     (O/N):' get rep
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
close procedure
return
****
***
