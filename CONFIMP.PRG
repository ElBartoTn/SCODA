*********************************
*      consultation/client      *
*     des factures impay‚es     *
*   nom du programme confimp    *  
*        date 22/10/1988        *
*********************************
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
select a
use msfcli index msfcli
select b
use ffact index fnfact,fdfact,fcfact
select c
use vers index vers1,vers2,vers3
store .t. to trait
do while trait
   reste=0
   clear
   gcdcl=0
   term=0
   nprn=space(25)
   gclcl=' '
   @5,0 to 16,79 double
   @ 7,22 say 'CONSULTATION DES FACTURE IMPAYEES'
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
        if gcdcl <> 999999
           @ 10,47 get gclcl
           read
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
        else
           gclcl=' '
        endif
        @ 10,47 say gclcl
        if avancl < 0
           reste = ((chafep-avrep)-payep)+((chafec-avrec)-payec)
        else
           @23,0 say 'pas de factures impay‚es pour ce client'
           loop
        endif
        @ 12,11 say 'Nom & prenom:'
        @ 12,25 say nprn
        @ 14,11 say 'Solde Debiteur de:'
        @ 14,33 say reste pict '@z 999 999,999'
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
   enddo excli
     select b
     set order to 3
     seek gcdcl
     if eof()
        rep=' '
        @23,0 say 'Attention Probleme Technique Appelez un Technicien' get rep
        read
        close data
        return
     endif
     store .t. to confimp
     select b
     store .t. to entete
     do while confimp
        do while entete
           store .f. to entete
           clear
           @5,0 to 23,79 double
           @ 1,22 say 'CONSULTATION DES FACTURES IMPAYEES'
           @ 3,0 say 'Nom:'
           @ 3,5 say nprn
           @ 3,45 say 'Solde: -'
           @ 3,53 say reste pict '@z 999 999,999'
           @ 7,1 to 7,78
           @ 6,10 to 22,10
           @ 6,19 to 22,19
           @ 6,31 to 22,31
           @ 6,43 to 22,43
           @ 6,67 to 22,67
           @ 6,2 say 'Numero'
           @ 6,13 say 'Date'
           @ 6,22 say 'Montant'
           @ 6,35 say 'Avoir'
           @ 6,48 say 'P A Y E M E N T'
           @ 6,69 say 'R E S T E'
        enddo entete
           l=7
        do while .not. eof()
         if mtntf-mtavr-mtdpf > 0
           term=0
           l=l+1
           if l > 22
              rep =' '
              @ 24,0 say 'Tapez Un Charectere pour continuer' get rep
              read
              term=1
              exit
           endif
           @l,1 say numbf
           @l,11 say datef
           @l,20 say mtntf pict '@z 999 999,999'
           @l,32 say mtavr pict '@z 999 999,999'
           if mtavc > 0
              @l,44 say 'Py sur Avance:'
              @l,58 say mtavc pict '@z 99999,999'
           endif
           rstf=mtntf-mtavr-mtdpf
           select c
           set order to 3
           seek b->numbf
           if .not. eof()
              store .t. to trvers
              if b->mtavc > 0
                 l=l+1
              endif
           else
              store .f. to trvers
           endif
           do while trvers
              @l,44 say 'Bv:'
              @l,47 say numvers pict '@z 999999'
              do case
                 case natpaye=4
                   @l,54 say 'chq:'
                 case natpaye=5
                   @l,54 say 'vir:'
                 case natpaye=6
                   @l,54 say 'eff:'
                 case natpaye=8
                   @l,54 say 'esp:'
              endcase
              @l,58 say mntvers pict '@z 99999,999'
              skip
              if eof() .or. numfact <> b->numbf
                 exit
              endif
              l=l+1
              if l > 22
                 rep =' '
                 @ 24,0 say 'Tapez Un Charectere pour continuer' get rep
                 read
                 clear
                 @5,0 to 23,79 double
                 @ 1,22 say 'CONSULTATION DES FACTURES IMPAYEES'
                 @ 3,0 say 'Nom:'
                 @ 3,5 say nprn
                 @ 3,45 say 'Solde: -'
                 @ 3,53 say reste pict '@z 999 999,999'
                 @ 7,1 to 7,78
                 @ 6,10 to 22,10
                 @ 6,19 to 22,19
                 @ 6,31 to 22,31
                 @ 6,43 to 22,43
                 @ 6,67 to 22,67
                 @ 6,2 say 'Numero'
                 @ 6,13 say 'Date'
                 @ 6,22 say 'Montant'
                 @ 6,35 say 'Avoir'
                 @ 6,48 say 'P A Y E M E N T'
                 @ 6,69 say 'R E S T E'
                 l=7
           endif
              loop
           enddo trvers
           @l,68 say rstf pict '@z 999 999,999'
         endif
           select b
           skip
           if cdclf <> a->refc
              term=0
              exit
            endif
        enddo .not. eof()
           if term=1
              store .t. to entete
              loop
           else
              rep=' '
              @24,0 say 'Fin des Factures impay‚es pour ce client Taper une touche' get rep
              read
              store .f. to confimp
           endif
     enddo confimp
  enddo traite

***
