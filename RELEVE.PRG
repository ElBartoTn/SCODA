**********
CLEA
set procedure to procs
set proc to relc
a='R E L E V E  C L I E N T'
nomst=' STE SCODA  '
nomsoc=nomst
set date french
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
gcdcl=0
gclcl=' '
rsta=' '
page=0
l=0
sp=54
select a
use ffact index fcfact
sele b
use favance index favance1
select c
use msfcli index msfcli
select d
use vers index vers3
sele e
use favr index favr2
   do color with "F"
   clear
   do color with "J"
   @5,0 to 16,79 double
   do color with "B"
   @ 7,27 say 'EDITION  RELEVE  CLIENT'
   @ 10,5 SAY 'EDITION TOTALE ------------->(1)'
   @ 11,5 SAY 'EDITION PARTIELLE ---------->(2)'
   @ 12,5 SAY 'RETOUR AU MENU PRECEDENT---->(3)'
   @ 13,5 SAY 'VOTRE CHOIX:'
   do while .t.
      ch=0
      @13,18 get ch pict '@z 9'
      read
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
      do color with "B"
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
             do cntcl
             @ 14,47 say rsta
             *if rsta # gclcl
             *   @ 23,0 say 'erreur cl‚e'
             *   @ 23,20 SAY "("
             *   @ 23,21 SAY RSTA
             *   @ 23,22 SAY ")("
             *   @ 23,24 SAY GCLCL
             *   @ 23,25 SAY ")"
             *   loop
            * endif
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
   nba=0
   sele c
   do while .not. eof()
      do color with "F"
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
   set devi to print
   set print on
*   @0,0 say chr(15)
   do color with "F"
   do entet
   store 0 to totdc,totcc,totdg,totcg
   store .t. to edit
   do while edit
    @l,0 say '!'
    @l,1 say c->refc
    gcdcl=c->refc
    do cntcl
    @l,8 say rsta
    @l,11 say '!'
    @l,12 say c->clie
    @l,42 say '!'
    nbf=0
    sele a
    store .t. to trf
    nbf=0
    seek c->refc
    if found()
       nbf=1
       do while trf
          nbf=1
          @l,43 say datef
          @l,53 say '!'
          @l,54 say 'Facture   !'
          @l,65 say numbf
          @l,74 say '!'
          @l,75 say mtntf pict '@z 999 999,999'
          @l,86 say '!'
          @l,101 say '!'
          totdc=totdc+mtntf
          totdg=totdg+mtntf
          if mtavr > 0
             l=l+1
             if l>sp
                @l,0 say repl('-',102)
                do entet
             endif
             @l,0  say '!'
             @l,11 say '!'
             @l,42 say '!'
             sele e
             seek a->numbf
             if found()
                @l,43 say datea
                @l,53 say '!'
                @l,54 say  'Avoir     !'
                @l,65 say numba
                @l,74 say '!'
                @l,86 say '!'
                @l,90 say mtnta pict '@z 999 999,999'
                @l,101 say '!'
                totcc=totcc+mtnta
                totcg=totcg+mtnta
             endif
          endif
             select d
             seek a->numbf
             do while .not. eof()
                l=l+1
                if l>sp
                   @l,0 say repl('-',102)
                   do entet
                endif
                @l,0 say '!'
                @l,11 say '!'
                @l,42 say '!'
                @l,43 say datvers
                @l,51 say '!'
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
                @l,52 say natp
                @l,62 say '!'
                @l,63 say 'BV:'+str(numvers,6)
                @l,72 say '!'
                @l,84 say '!'
                @l,88 say mntvers pict '@z 999 999,999'
                @l,99 say '!'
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
                    @l,0 say repl('-',100)
                    do entet
                 endif
                 @l,0 say '!'
                 @l,11 say '!'
                 @l,42 say '!'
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
              @l,0 say repl('-',100)
              do entet
           endif
           @l,0 say '!'
           @l,11 say '!'
           @l,42 say '!'
        else
           nbf=1
        endif
        @l,43 say datv
        @l,51 say '!'
        @l,52 say 'Avance'
        @l,62 say '!'
        @l,72 say '!'
        @l,84 say '!'
        @l,86 say mntv pict '@z 999 999,999'
        @l,99 say '!'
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
        @l,0 say repl('-',100)
        l=l+1
        @l,0  say '!'
        @l,49 say 'T O T A L  C L I E N T'
        @l,72 say '!'
        @l,73 say totdc pict '@z 999 999,999'
        @l,84 say '!'
        @l,88 say totcc pict '@z 999 999,999'
        @l,99 say '!'
        l=l+1
        @l,0 say '!'
        @l,63 say 'S O L D E'
        @l,72 say '!'
        store 0 to sc,sd
        if totcc > totdc
           sc=totcc-totdc
        else
           sd=totdc-totcc
        endif
        @l,73 say sd pict '@z 999 999,999'
        @l,84 say '!'
        @l,88 say sc pict '@z 999 999,999'
        @l,99 say '!'
        l=l+1
        @l,0 say repl('-',100)
        IF CH=1
        L=1
        EJECT
        DO ENTET
        ENDIF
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
           @l,48 say 'T O T A L  G E N E R A L'
           @l,72 say '!'
           @l,73 say totdg pict '@z 999 999,999'
           @l,84 say '!'
           @l,88 say totcg pict '@z 999 999,999'
           @l,99 say '!'
           l=l+1
           @l,0 say '!'
           @l,63 say 'S O L D E'
           @l,72 say '!'
           store 0 to sc,sd
           if totcg > totdg
              sc=totcg-totdg
           else
              sd=totdg-totcg
           endif
           @l,73 say sd pict '@z 999 999,999'
           @l,84 say '!'
           @l,88 say sc pict '@z 999 999,999'
           @l,99 say '!'
           l=l+1
           @l,0 say repl('-',100)
           exit
        endif
        l=l+1
        if l>sp
           @l,0 say repl('-',100)
           do entet
        endif
enddo
?
set print off
set device to screen
close data
close proc
return
****
***
**
*
