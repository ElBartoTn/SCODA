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
@ 5,6 say  '!'
@ 7,6 say  '!'
@ 5,7 say repl('-',60)
@ 2,0 say 'Ref .Client :'
@ 3,0 say 'Nom Client ou (Raison Sociale) :'
@ 6,6 say  '!  Date Mvt '
@ 6,18 say '!  Piece'
@ 6,28 say '!  Num.Piece'
@ 6,41 say '!   Debit'
@ 6,53 say '!   Credit'
@ 6,65 say '!'
@ 7,7 say repl('-',60)
l=8
return
****
proc prelcli
    sele a
    store .t. to trf
    nbf=0
    seek c->refc
    if found()
       do while trf
             select f
             append blank
             replace datp with  a->datef
             replace natp with  'Bon Liv.'
             replace nump with  a->numbf
             replace f->numc with  a->numbf
             replace deb  with  a->mtntf
             replace crd  with  a->mtntf
             select a
             skip
       if eof() .or. a->cdclf # c->refc
                exit
        else
           loop
        endif
    enddo
    endif
************* SELECTION DES FACTURES-******
    sele G
    store .t. to trf
    seek c->refc
    if found()
       do while trf
             select f
             append blank
             replace datp with  G->datef
             replace natp with  'Facture'
             replace nump with  g->numbf
             replace f->numc with  g->numbf
             replace deb  with  g->mtntf
             replace crd  with  0
             select g
             skip
             if eof() .or. g->cdclf # c->refc
                exit
        else
           loop
        endif
    enddo
    endif
**********************fin recherche des versements*******
**********recherche des avances sur la facture*******
            sele b
            seek c->refc
            do while .not. eof()
             select f
             append blank
             replace nump with  g->numbf
             replace numc with  c->refc
             replace datp with  b->datv
             replace natp with  'Avance'
             replace deb  with  0
             replace crd  with  b->mtv
             select b
             skip
            if eof() .or. b->refc # c->refc
                 exit
            else
                 loop
            endif
            enddo
******************fin recherche DES AVANCES***************
**********recherche des versements sur facture****
             select d
             seek a->numbf
             do while .not. eof()
             select f
             append blank
             replace datp with  d->datvers
             do case
                   case natpaye=4                 
                     replace natp with  'Cheque'
                   case natpaye=5                 
                     replace natp with  'Virement'
                   case natpaye=6                 
                     replace natp with  'Effet'
                   case natpaye=8                 
                     replace natp with  'Espece'
               endcase
             replace nump with  D->numFACT
             replace numc with  'BV:'+str(numvers,6)
             replace deb  with  0
             replace crd  with  d->mntvers
             select d
                skip
                if d->numfact # a->numbf
                   exit
                else
                   loop
                endif
             enddo

   
    return
**********


**
