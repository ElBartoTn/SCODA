*******maj des fichiers facturation*******
dats=date()
indm=1
select b
replace nblpft with nblpft+1
select f
goto 1
select a
append blank
replace numbf with gnmbl,datef with date(),cdclf with gcdcl,nmbcf with ncom
replace datcf with dtcom,nmclf with nprn,frtv1 with tva1,frtv2 with tva2
replace fremf with grem,mtrmf with gmrem,frtmf with gftm,mttff with gpttg
replace mtntf with gpnt,mpayf with gmpy,mppar with pris,mtdpf with 0
replace nmblf with ecr
select c
seek gcdcl
if eof()
   rep=' '
   @ 23,0 say 'ProblŠme Technique Client' get rep
   read
   term=1
   return
endif
replace chafec with chafec+gpnt
if gcdcl = 999999
   replace payec with payec+gpnt
endif
store .t. to maj
do while maj
   if indm > ecr
      exit
   endif
   select f
   if cval='A'
      skip
      indm=indm+1
      loop
   endif
   select d
   seek f->reft
   if eof()
      rep=' '
      @23,0 say 'ProblŠme Technique Article' get rep
      read
      term=1
      return
   endif
   replace qtestk with qtestk-f->qlvt
   select e
   append blank
   replace numbf with gnmbl,natdf with 'F',refrf with f->reft
   replace qtevf with f->qlvt prvef with f->punt
   indm=indm+1
   if indm > ecr
      exit
   else
      select f
      skip
   endif
enddo
return
return
