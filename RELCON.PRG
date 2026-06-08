****
proc cntc
qot=gcdcl/21
qot=int(qot)
val1=qot*21
rst = gcdcl-val1+1
rsta = subs(ctltb,rst,1)
return
proc ente
page=page+1
do color with "B"
if ch=2
   @0,30 say a
else
   @0,40 say a+' S'
endif
*@0,91 say 'page:'
*@0,97 say page pict '@z 999'
@ 0,1 say nomsoc
@ 1,60 say 'le:'
@ 1,65 say date()
@ 4,6 say repl('-',71)
@ 2,0 say 'Ref .Client :'
@ 3,0 say 'Nom Client ou (Raison Sociale) :'
@ 5,6 say '! Date  '
@ 5,18 say '!  Natpc'
@ 5,28 say '!  Numv'
@ 5,38 say '!  Nump'

@ 5,50 say '!   Debit'
@ 5,63 say '!   Credit'
@ 5,76 say '!'
@ 6,6 say repl('-',71)
l=7
return
****
proc entea
page=page+1
do color with "B"
if ch=2
   @0,30 say a
else
   @0,40 say a+' S'
endif
*@0,91 say 'page:'
*@0,97 say page pict '@z 999'
@ 0,1 say nomsoc
@ 1,60 say 'le:'
@ 1,65 say date()
@ 4,0 say repl('-',59)
@ 2,0 say 'Ref .Client :'
@ 3,0 say 'Nom Client ou (Raison Sociale) :'
@ 5,3 say '  Date  '
@ 5,11 say '!  Piece'
@ 5,22 say '!   Num'
@ 5,32 say '!   Debit'
@ 5,44 say '!     Credit'
@ 5,59 say '!'
@ 6,0 say repl('-',59)
l=7
return
****

**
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

