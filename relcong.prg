proc prelcli
parameters nbf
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
             nbf=nbf+1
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
**********recherche des versements sur facture****
             select d
             seek G->numbf
             do while .not. eof()
             select f
             append blank
             replace datp with  d->datvers
             do case
                   case D->natpaye=4                 
                     replace natp with  'Cheque'
                   case D->natpaye=5                 
                     replace natp with  'Virement'
                   case D->natpaye=6                 
                     replace natp with  'Effet'
                   case D->natpaye=8                 
                     replace natp with  'Espece'
               endcase
             replace nump with  D->numFACT
             replace numc with  'BV:'+str(D->numvers,6)
             replace deb  with  0
             replace crd  with  d->mntvers
             REPLACE NUMV WITH  str(d->NUMVERS,8)
             select d
                skip
                if d->numfact # G->numbf
                   exit
                else
                   loop
                endif
             enddo
******************************
***********RECHERCHE DES AVOIRS SUR FACTURE***************
             select e
             seek G->numbf
             do while .not. eof()
             select f
             append blank
             replace datp with  e->datea
             replace natp with  'Avoir'
             replace nump with  e->numbf
***             replace numc with  'BV:'+str(D->numvers,6)
             replace deb  with  0
             replace crd  with  e->mttav
             REPLACE NUMV WITH  e->numba
             select e
                skip
                if e->numbf # G->numbf
                   exit
                else
                   loop
                endif
             enddo

**********************FIN SELECTION DES VERSEMENTS*******
             select g
             skip
             if eof() .or. g->cdclf # c->refc
                exit
        else
           loop
        endif
    enddo
    endif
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
    return
**********


**
