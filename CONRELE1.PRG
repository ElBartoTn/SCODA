**********
clear
set proc to relcon
***set proc to procs
a='R E L E V E  C L I E N T'
nomsoc=NOMST
set date french
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
gcdcl=0
gclcl=' '
rsta=' '
page=0
l=0
sp=21
select a
use ffactp index fcfactp
sele b
use favance index favance1
select c
use msfcli index msfcli
select d
use vers index vers3
sele e
use favr index favr2
select f
use relcli
zap
select G
use ffact index fcfact

   do color with "F"
   clear
   do color with "J"
   @5,0 to 16,79 double
   do color with "I"
   @ 7,27 say ' CONSULTATION   RELEVE  CLIENT '
*   @ 10,5 SAY 'EDITION TOTALE ------------->(1)'
*   @ 11,5 SAY 'EDITION PARTIELLE ---------->(2)'
*   @ 12,5 SAY 'RETOUR AU MENU PRECEDENT---->(3)'
*   @ 13,5 SAY 'VOTRE CHOIX:'
   do while .t.
      do color with "F"
*      ch=0
*      @13,18 get ch pict '@z 9'
*      read
      ch=2
      if ch < 1 .or. ch > 3
         loop
      else
         exit
      endif
   enddo
   if ch=3
      close data
      close proc
      return
   endif
   if ch=2
      store .t. to trcl
   else
      store .f. to trcl
   endif
   do while trcl
      do color with "J"
      @ 14,11 say 'Donner La Reference Client:'
      @ 23,0
      @ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
      select c
      store .t. to excli
      do while excli
       do color with "F"
       @ 14,40 get gcdcl pict '@z 999999'
        read
        @ 23,0
        if gcdcl  = 0
           close data
           return
        endif
       @ 23,0
       @ 14,40 say gcdcl pict '@z 999999'
        select C
        seek gcdcl
	if .not. found()
	   do color with "R"
           @ 23,0 say 'client inconnu'
           loop
        endif
        if gcdcl = 999999
           gclcl=' '
           @ 14,47 say ' '
         else
             @ 14,47 get gclcl
             read
             @ 14,47 say gclcl
             gclcl=upper(gclcl)
             do cntc
             gclcl=rsta
             @ 14,47 say gclcl
             *if rsta # gclcl
             *   @ 23,0 say 'erreur cl‚e'
             *   loop
             *endif
         endif
         exit
     enddo excli
     if chafep=0 .and.  chafec=0 .and. payec=0
	rep=' '
	do color with "R"
        @ 23,0 say 'aucun mouvement pour ce client tapez une touche' get rep
        read
        loop
     endif
     exit
   enddo trcl
clea
   nba=0
   sele c
   do while .not. eof()
      if chafep=0 .and.  chafec=0 .and. payec=0
         skip
         loop
      else
         nba=1
         exit
      endif
   enddo
   if nba=0
      rep=' '
      do color with "R"
      @23,0 say 'aucun mouvement rencontr‚ tapez une touche' get rep
      read
      close data
      close proc
      return
   endif
*   set devi to print
*   set print on
*   @0,0 say chr(15)
do color with "F"
clea
   do ente
   store 0 to totdc,totcc,totdg,totcg
   do prelcli
   store .t. to edit
   do while edit
 if l>21
   rep = ' '
   do color with "F"
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
   do ente
 endif
 *   @l,0 say '!'
    @2,14 say c->refc
    gcdcl=c->refc
    do cntc
    @2,20 say rsta
*    @4,11 say '!'
    @3,33 say c->clie
*    @4,42 say '!'
    nbf=0
    sele a
    store .t. to trf
    nbf=0
    seek c->refc
    if found()
       nbf=1
       do while trf
          nbf=1
 if l>21
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
   do ente
 endif

          @l,6 say '!'
          @l,9 say datef
          @l,18 say '!'
          @l,19 say 'Facture'
          @l,28 say '!'
          @l,29 say numbf
          @l,41 say '!'
          @l,42 say mtntf pict '@z 999 999,999'
          @l,53 say '!'
          @l,65 say '!'
          totdc=totdc+mtntf
          totdg=totdg+mtntf
          if mtavr > 0
             l=l+1
             if l>sp
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
                do ente
             endif
            @ l,6  say '!'
            @ l,18 say '!'
            @ l,28 say '!'
            @ l,41 say '!'
            @ l,53 say '!'
            @ l,65 say '!'
             sele e
             seek a->numbf
             if found()
 if l>21
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
   do ente
 endif
                @l,0 say '!'
                @l,3 say datea
                @l,11 say '!'
                @l,12 say  'Avoir     !'
                @l,23 say numba
                @l,32 say '!'
                @l,44 say '!'
                @l,48 say mtnta pict '@z 999 999,999'
                @l,65 say '!'
                totcc=totcc+mtnta
                totcg=totcg+mtnta
             endif
          endif
             select d
             seek a->numbf
             do while .not. eof()
                l=l+1
                if l>sp
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
                   do ente
                endif
 if l>21
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
   do ente
 endif
          @l,0 say '!'
                @l,3 say datvers
                @l,11 say '!'
                do case
                   case natpaye=4
                   natp='cheque    '
                   case natpaye=5
                   natp='virement  '
                   case natpaye=6
                   natp='effet     '
                   case natpaye=8
                   natp='espece    '
                endcase
                @l,12 say natp
                @l,22 say '!'
                @l,23 say 'BV:'+str(numvers,6)
                @l,32 say '!'
                @l,44 say '!'
                @l,45 say mntvers pict '@z 999 999,999'
                @l,59 say '!'
                totcc=totcc+mntvers
                totcg=totcg+mntvers
                skip
                if numfact # a->numbf
                   exit
                else
                   loop
                endif
             enddo
             select a
             skip
             if eof() .or. cdclf # c->refc
                exit
             else
                 l=l+1
                 if l>sp
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
                    do ente
                 endif
            @ l,6  say '!'
            @ l,18 say '!'
            @ l,28 say '!'
            @ l,41 say '!'
            @ l,53 say '!'
            @ l,59 say '!'
                 loop
             endif
       enddo
    endif
    sele b
    seek c->refc
    do while .not. eof()
        if nbf > 0
           l=l+1
           if l>sp
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
              do ente
           endif
           @l,0 say '!'
        else
           nbf=1
        endif
        @l,3 say datv
        @l,11 say '!'
        @l,12 say 'Avance'
        @l,42 say '!'
        @l,32 say '!'
        @l,44 say '!'
        @l,45 say mntv pict '@z 999 999,999'
        @l,59 say '!'
        totcc=totcc+mntv
        totcg=totcg+mntv
        skip
        if eof() .or. refc # c->refc
           exit
        else
           loop
        endif
    enddo
        l=l+1
        @l,6  say '!'
        @l,7 say repl('-',60)
        l=l+1
            @ l,6  say '!'
            @ l,18 say '!'
            @ l,28 say '!'
            @ l,41 say '!'
            @ l,53 say '!'
            @ l,59 say '!'

        @l,6  say '!'
        @l,7 say 'T O T A L  C L I E N T'
        @l,41 say '!'
        @l,42 say totdc pict '@z 999 999,999'
        @l,53 say '!'
        @l,54 say totcc pict '@z 999 999,999'
        @l,65 say '!'
        l=l+1
        @l,6 say '!'
        @l,30 say 'S O L D E'
        @l,41 say '!'
        store 0 to sc,sd
        if totcc > totdc
           sc=totcc-totdc
        else
           sd=totdc-totcc
        endif
        @l,42 say sd pict '@z 999 999,999'
        @l,53 say '!'
        @l,54 say sc pict '@z 999 999,999'
        @l,65 say '!'
        l=l+1
        @l,6 say '!'
        @l,7 say repl('-',60)
        store 0 to totcc,totdc
        if ch=2
           exit
        endif
        term=0
        sele c
        do while .not. eof()
           skip
           if eof()
              term=1
              exit
           endif
           if chafep=0 .and.  chafec=0 .and. payec=0
              loop
           else
              exit
           endif
        enddo
        if term=1
           l=l+1
           @l,0  say '!'
           @l,9 say 'T O T A L  G E N E R A L'
           @l,32 say '!'
           @l,33 say totdg pict '@z 999 999,999'
           @l,44 say '!'
           @l,45 say totcg pict '@z 999 999,999'
           @l,59 say '!'
           l=l+1
           @l,0 say '!'
           @l,22 say 'S O L D E'
           @l,32 say '!'
           store 0 to sc,sd
           if totcg > totdg
              sc=totcg-totdg
           else
              sd=totdg-totcg
           endif
           @l,33 say sd pict '@z 999 999,999'
           @l,44 say '!'
           @l,45 say sc pict '@z 999 999,999'
           @l,59 say '!'
           l=l+1
           @l,0 say repl('-',59)
           exit
        endif
        l=l+1
        if l>sp
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    clea
           do ente
        endif
enddo
   rep = ' '
   @ 24,0 say 'Fin consultation Taper une touche pour continuer  ' get rep
    read
?
*set print off
*set device to screen
close data
close proc
return
****
***
**
*
