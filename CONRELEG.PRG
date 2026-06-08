**********
clear
set proc to relcong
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
use relcli index relclin,relclid
zap
select G
use ffact index fcfact

   do color with "F"
   clear
   do color with "J"
   @5,0 to 16,79 double
   do color with "I"
   @ 7,27 say ' CONSULTATION   RELEVE  CLIENT '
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
   nbf=0
   do prelcli with nbf
                      store .t. to edit
                      do while edit
     if nbf=0
   	rep=' '
	do color with "R"
        @ 23,0 say 'aucun mouvement pour ce client tapez une touche' get rep
        read
        close data
        return
     endif
 if l>22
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
   @ 23,5 say asc(rep)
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
    sele f
    store .t. to trf
    nbf=0
   go top
                    do while .not. eof()
*******************teste compteur de ligne ***************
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
*********************fin test compteur de ligne**********
*****************affichege detail *******************

          @l,6 say '!'
          @l,8 say datp
          @l,18 say '!'
          @l,19 say natp
          @l,28 say '!'
          @l,29 say numv
          @l,38 say '!'
          @l,39 say nump
          @l,50 say '!'
          @l,51 say deb pict '@z 999 999,999'
          @l,63 say '!'
          @l,64 say crd pict '@z 999 999,999'
          @l,76 say '!'
          totdc=totdc+deb
          totdg=totdg+crd
***          l=l+1
*****************fin affiche facture***************
***************************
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
             skip
             l=l+1
enddo
        @l,6 say repl('-',70)
        l=l+1
        @l,6  say '!'
        @l,7 say 'T O T A L  C L I E N T'
        @l,50 say '!'
        @l,51 say totdc pict '@z 999 999,999'
        @l,63 say '!'
        @l,64 say totdg pict '@z 999 999,999'
        @l,76 say '!'
        l=l+1
        @l,6 say '!'
        @l,30 say 'S O L D E'
        @l,50 say '!'
        store 0 to sc,sd
        if totdg > totdc
           sc=totdg-totdc
        else
           sd=totdc-totdg
        endif
        @l,51 say sd pict '@z 999 999,999'
        @l,63 say '!'
        @l,64 say sc pict '@z 999 999,999'
        @l,76 say '!'
        l=l+1
        @l,6 say '!'
        @l,7 say repl('-',70)
   rep = ' '
   @ 24,0 say 'Taper une touche pour continuer SINON (F) ' get rep
    read
   rep=upper(rep)
   if rep='F'
     close data
     return
   endif
    exit
    ***clea
    ***       do ente

 enddo
****        endif
 ***       enddo
***  enddo
   rep = ' '
   @ 24,0 say 'Fin consultation Taper une touche pour continuer  ' get rep
    read
     close data
     return

?
****enddo
*set print off
*set device to screen
close data
close proc
return
****
***
**
*
