****
proc cntcl
qot=gcdcl/21
qot=int(qot)
val1=qot*21
rst = gcdcl-val1+1
rsta = subs(ctltb,rst,1)
return
proc entet
page=page+1
********-@0,0 say chr(15)
if ch=2
   @0,50 say a
else
   @0,50 say a+' S'
endif
@0,90 say 'page :'
@0,97 say page pict '@z 999'
@ 1,1 say nomsoc
@ 1,88 say 'le:'
@ 1,92 say date()
@ 2,0 say repl('-',102)
@ 3,0 say '!Rf .Client!Nom Client ou (Raison Sociale)!'
@ 3,43 say '   Date   '
@ 3,53 say '!  Piece'
@ 3,64 say '!   Num'
@ 3,74 say '!   Debit'
@ 3,86 say '!     Credit'
@ 3,101 say '!'
@ 4,0 say repl('-',102)
l=5
return
****
**
