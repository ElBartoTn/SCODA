*********************************
*         E D I T I O N         *
*     des factures impay‚es     *
*   nom du programme edifimp    *  
*        date 26/10/1988        *
*********************************
lp=50
l=50
term=0
totrst=0
totale=0
tmntc=0
tmntg=0
tavrc=0
tavrg=0
tpayc=0
tpayg=0
page=0
clear
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
select b
use ffact index fcfact
select c
use vers index vers1,vers2,vers3
select b
store .t. to debut
do while debut
if eof()
   term=1
   exit
endif
if mtntf <= (mtdpf+mtavr)
   skip
   loop
endif
if page=0
   set print on
   set device to print
endif
l=l+1
if l>lp
   do  entfim
endif
gcdcl=cdclf
qot=gcdcl/21
qot=int(qot)
val1=qot*21
rst = gcdcl-val1+1
rsta = subs(ctltb,rst,1)
@l,0 say '!'
@l,2 say b->cdclf
@l,9 say rsta
@l,10 say '!'
@l,30 say b->nmclf
@l,79 say '!'
l=l+1
@l,0 say '!'
@l,1 say repl('-',78)
@l,79 say '!'
do while gcdcl=b->cdclf
   l=l+1
   if l>lp
      @l,0 say repl('-',80)
      do entfim
   endif
   @l,0 say '!'
   @l,1 say b->numbf
   @l,10 say '!'
   @l,11 say b->datef
   @l,19 say '!'
   @l,20 say b->mtntf pict '@z 999 999,999'
   @l,31 say '!'
   @l,32 say b->mtavr pict '@z 999 999,999'
   @l,43 say '!'
   rstf=b->mtntf-b->mtavr-b->mtdpf
   totrst=totrst+rstf
   totale=totale+rstf
   tmntc=tmntc+b->mtntf
   tmntg=tmntg+b->mtntf
   tavrc=tavrc+b->mtavr
   tavrg=tavrg+b->mtavr
   tpayc=tpayc+b->mtdpf
   tpayg=tpayg+b->mtdpf
   if b->mtavc > 0
      @l,44 say 'Py sur Avance:'
      @l,58 say b->mtavc pict '@z 99999,999'
   endif
   select c
   set order to 3
   seek b->numbf
   if .not. eof()
       store .t. to trvers
       if b->mtavc > 0
          @l,67 say '!'
          @l,79 say '!'
          l=l+1
          @l,0 say '!'
          @l,10 say '!'
          @l,19 say '!'
          @l,31 say '!'
          @l,43 say '!'
       endif
   else
       @l,67 say '!'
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
      @l,67 say '!'
      skip
      if eof() .or. numfact <> b->numbf
         exit
      endif
      @l,79 say '!'
      l=l+1
      if l > lp
         @l,0 say repl('-',80)
         do entfim
       endif
       @l,0 say '!'
       @l,10 say '!'
       @l,19 say '!'
       @l,31 say '!'
       @l,43 say '!'
       loop
   enddo trvers
   @l,68 say rstf pict '@z 999 999,999'
   @l,79 say '!'
   select b
   skip
 enddo
 l=l+1
 if l>lp
    @l,0 say repl('-',80)
    do entfim
 endif
 if l>8
    @l,0 say repl('-',80)
    l=l+1
 endif
 @l,0 say '!'
 @l,3 say 'TOTAL CLIENT'
 @l,19 say '!'
 @l,20 say tmntc pict '@z 999 999,999'
 @l,31 say '!'
 @l,32 say tavrc pict '@z 999 999,999'
 @l,43 say '!'
 @l,56 say tpayc pict '@z 999 999,999'
 @l,67 say '!'
 @l,68 say totrst pict '@z 999 999,999'
 @l,79 say '!'
 l=l+1
 @l,0 say repl('-',80)
 totrst=0
 tmntc=0
 tpayc=0
 tavrc=0
enddo debut
l=l+1
@l,0 say repl('-',80)
l=l+1
@l,0 say '!'
@l,3 say 'TOTAL GENERAL'
@l,19 say '!'
@l,20 say tmntg pict '@z 999 999,999'
@l,31 say '!'
@l,32 say tavrg pict '@z 999 999,999'
@l,43 say '!'
@l,56 say tpayg pict '@z 999 999,999'
@l,67 say '!'
@l,68 say totale pict '@z 999 999,999'
@l,79 say '!'
l=l+1
@l,0 say repl('-',80)
@l+1,0 say ' '
set print off
set device to screen
close data
return
***
**
