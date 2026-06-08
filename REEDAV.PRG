*********************************
*       R  E D I T I O N        *
*           des avoirs          *
*   nom du programme reedav     *  
*        date 04/12/1988        *
*********************************
set proc to preedav
select a
use favr index favr1
select b
use ftrav
select c
use fmact index fmact1
select d
use msfart index msfart
sele e
use dcdcl
sele f
use ffact index fnfact
sele g
use fichpft

store .t. to trait
do while trait
clear
@1,0 to 10,79 double
ecr=0
term=0
numf=0
annf=0
   gptt17=0
   gptt29=0
   gptt06=0
   gptt00=0
   gptt10=0

spc='/'
@2,21 say 'R E E D I T I O N   des   A V O I R S'
@4,60 say 'Date:'
@4,69 say date()
@ 6,11 say 'Nø Avoir:'
@ 23,10 say 'Tapez la reference demand‚e ou [enter] pour quitter'
store .t. to exfact
   do while exfact
   @ 6,21 get numf pict '@z 999999'
   @ 6,27 say spc
   @ 6,28 get annf pict '@z 99'
   clear gets
   @ 6,21 get numf pict '@z 999999'
   read
   @ 23,0 
   if numf=0
      close data
      close proc
      return
   endif
   @ 6,28 get annf pict '@z 99'
   read
   @ 23,00
   @ 6,21 say numf pict '@z 999999'
   @ 6,28 say annf pict '@z 99'
   gnum=str(numf)
   numfa=substr(gnum,5,6)+substr(g->annpft,1,3)

***   numfa=substr(gnum,5,6)
***   gannf=str(annf)
***   annfa=substr(gannf,9,2)
   reff=numfa
   select a
   seek reff
   if .not. found()
       @ 23,0 say 'avoir inexistant'
       loop
   endif
   gpnt=0
   totp=0
   ecr=0
   lec=0
   libf=space(75)
   sele b
   dele all
   pack
   refm=reff+'A' 
   sele c
   seek refm
   if .not. found()
      nat='G'
      totp=a->mttav
      store .f. to debut
   else
      nat='D'
      store .t. to debut
    endif
    sele f
    seek a->numbf
    if .not. found()
        rep=' '
        @23,0 say 'probleme technique fichier factures tapez une touche' get rep
        read
        close data
        close proc
       return
    endif
    mcdclf=cdclf
    nomc=nmclf
    gclcl=clclf
    datf=datef
    sele f
    use
    use msfcli index msfcli
    seek mcdclf
    if .not. found()
        rep=' '
        @23,0 say 'probleme technique fichier client tapez une touche' get rep
        read
        close data
        close proc
       return
    endif
   exit
enddo exfact
do while debut
    sele d
    seek c->refrf
    sele b
    append blank
    replace reft with c->refrf,lbrt with d->desig,qlvt with c->qtevf
    replace punt with c->prvef,pgnt with c->qtevf*c->prvef,ctvt with c->ctvaf
    gpnt=gpnt+pgnt
    ecr=ecr+1
    sele c
    skip
    if eof() .or. (numbf+natdf <> refm)
       exit
     else
        loop
     endif
enddo debut
 np=a->mtnta
 do rdcdcla
 store .t. to edit
 do while edit
   clear
   @10,17 say '****************************************************'
   @11,17 say '*                                                  *'
   @12,17 say '*       s.v.p. alimentez votre imprimante          *'
   @13,17 say '*                                                  *'
   @14,17 say '* en cas de problŠme tapez [A] pour annuler        *'
   @15,17 say '*                                                  *'
   @16,17 say '****************************************************'
   rep=' '
   @14,62 get rep
   read
   rep=upper(rep)
   if rep = 'A'
      exit
   endif
   clear
   @10,17 say '****************************************************'
   @11,17 say '*                                                  *'
   @12,17 say '*             P  A  T  I  E  N  T  E  Z            *'
   @13,17 say '*                                                  *'
   @14,17 say '*           E D I T I O N  E N  C O U R S          *'
   @15,17 say '*                                                  *'
   @16,17 say '****************************************************'
l199="ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ´"
l200="ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÙ"
   lige=0
   if nat='D'
      totp=0
      lige=0
   endif
   lec=1
   l=0
   set device to print
   set print on
   set console off
   do rentea
   if nat = 'D'
     select b
     goto 1
   endif
   do while lec <= ecr
      lige=lige+1
      ?
      @prow(),1 say chr(179)
      @prow(),2 say substr(b->reft,1,08)
      @prow(),10 say chr(179)
      @prow(),11 say substr(b->lbrt,1,31)
      @PROW(),42 say chr(179)
      @prow(),43 say b->qlvt pict '@z 99999'
      @prow(),48 say chr(179)
      @prow(),49 say b->punt pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say b->pgnt pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),69 say b->cdet pict '@z 99999,999'
      @prow(),78 say chr(179)
      totp=totp+b->pgnt
      lec=lec+1
      if lec > ecr
	 exit
      endif
      skip
      l=l+1
   enddo
   ?
   @prow(),1 say l199
   if A->fremA > 0 .or. A->mtrmA > 0
	     lige=lige+1
	     ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say totp pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " REMISE  "
      @prow(),30 say A->fremA pict '@z 99.99'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say A->mtrmA pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
	  if A->mtrmA > 0
	  ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say A->mtrmA pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
	     ?
      @prow(),1  say l199
	  endif
	  netf =0
	  netf=totp-A->mtrmA
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " NET FACTURE  "
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say netf pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
      if a->frtv3 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '06.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say a->mtf06 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->frtv3 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
      if a->frtv1 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '18.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say a->mtf17 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->FRTV1 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
      if a->frtv2 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '29.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say a->mtf29 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->FRTV2 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
      if a->frtv4 > 0
      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " T.V.A  "
      @prow(),30 say '10.00'
      @prow(),36 say "%"
      @PROW(),42 say chr(179)
      @prow(),48 say chr(179)
      @PROW(),49 say a->mtf10 pict '@z 99999,999'
      @prow(),58 say chr(179)
      @prow(),59 say a->FRTV4 pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
endif
	 if a->frtimbre > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " TIMBRES  "
	    @prow(),30 say '     '
	    @prow(),36 say " "
	    @prow(),42 say chr(179)
	    @prow(),48 say chr(179)
	    @prow(),58 say chr(179)
	    @prow(),59 say a->frtIMBRE pict '@z 99999,999'
	    @prow(),68 say chr(179)
	    @prow(),78 say chr(179)
	 endif
	 if a->augtva > 0
	    ?
	    @prow(),1 say chr(179)
	    @prow(),10 say chr(179)
	    @prow(),15 say " AUGMENT/ TVA / 25% "
	    @prow(),42 say chr(179)
	    @prow(),48 say chr(179)
	    @prow(),58 say chr(179)
	    @prow(),59 say a->AUGTVA pict '@z 99999,999'
	    @prow(),68 say chr(179)
	    @prow(),78 say chr(179)
	 endif


      ?
      @prow(),1 say chr(179)
      @prow(),10 say chr(179)
      @prow(),15 say " NET  A  PAYER  "
      @PROW(),42 say chr(179)
      @PROW(),48 say chr(179)
      @prow(),58 say chr(179)
      @prow(),59 say a->mtntA pict '@z 99999,999'
      @prow(),68 say chr(179)
      @prow(),78 say chr(179)
      ?
      @prow(),1 say l200
      ?
      ?
      ?"  ARRETEE LA PRESENTE FACTURE D'AVOIR A LA SOMME DE :"
      ?
      ?CHR(27)+"E"+libf+CHR(27)+"F"
      set print off
      set device to screen
      rep=' '
      do while .not. rep $ 'ON'
	 clear
	 @23,0 say "Voulez Vous Re‚diter l' Avoir (O/N):" get rep
	 read
	 rep=upper(rep)
      enddo
      if rep ='O'
	 loop
      else
	 exit
      endif
enddo while edit
*endif
enddo trait
close data
close procedure
return
****
***
