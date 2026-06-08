close data
close proc
@0,0 clear
set talk off
select a
use ffact index fnfact,fdfact,fcfact
select b
use vers index vers3,vers1,vers2
select c
use msfcli index msfcli
select e
use fmact index fmact1,fmact2
rep=' '
@10,10 say "Preparez vos disquettes de sauvegarde (format‚es)" get rep
read
@0,0 clear
@10,10 say 'Attention sauvegarde en cours .............'
*!backup c:*.dbf a:/l
*!backup c:*.dbf a:/l
@0,0 clear
rep = ' '
@10,10 say 'Attention toutes les donn‚es unitules vont etre ecraser' 
do while .t.
   @12,0 
   @12,10 say 'Pour confirmer taper [O] si non taper [N]-------------->' get rep
   read
   rep = upper(rep)
   if rep = 'N'
      return
   endif
   if rep = 'O'
      exit
   endif
enddo
@0,0clear
sele c
@10,10 say 'Attention maj fichier client en cours --------->'
ind=0
do while .not. eof()
   ind=ind+1
   @10,59 say ind pict '@z 999999'
   replace chafep with chafep+chafec,avrep with avrep+avrec,payep with payep+payec
   replace chafec with 0,avrec with 0,payec with 0
   skip
enddo
sele c
use
use favr index favr2,favr1,favr3
sele a
@0,0 clear
@10,5 say 'Attention maj fichier facturation en cours --------->'
ind=0
do while .not. eof()
   ind=ind+1
   @10,59 say ind pict '@z 999999'
   if mtntf > mtdpf+mtavr+mtavc
      skip
      loop
   endif
   store .f. to travr
   store .f. to trpay
   clemv=numbf+'F'
   cleav=numbf
   if mtavr > 0
      store .t. to travr
   endif
   if mtdpf > 0
      store .t. to trpay
   endif
   if mtdpf-mtavc = 0
      store .f. to trpay
   endif
   dele
   sele e
   seek clemv
   if eof()
      rep=' '
      zone='facture nø: '+cleav+' sans mvts'
      @12,10 say zone get rep
      read
      @12,0 clear
   else
   dele
   endif
   do while .not. eof()
      skip
      if numbf+'F' <> clemv
         exit
      endif
      dele
      loop
   enddo
   do while travr
      sele c
      seek cleav
      if eof()
         rep=' '
         zone='facture nø: '+cleav+' sans avoir'
         @12,10 say zone get rep
         read
         @12,0 clear
         exit
      endif
      clemv=numba+'A'
      clavr=numba
      nbl=nmbla
      dele
      sele e
     if nbl > 0
      seek clemv
      if eof()
         rep=' '
         zone='avoir nø: '+clavr+' sans mvts'
         @12,10 say zone get rep
         read
         @12,0 clear
         exit
      endif
      dele
      do while .not. eof()
         skip
         if numbf+'A' <> clemv
            exit
         endif
         dele
      enddo
     endif
      exit
   enddo
   do while trpay
     sele b
     seek cleav
     if eof()
        rep=' '
        zone='facture nø: '+cleav+' sans payement'
        @12,10 say zone get rep
        read
        @12,0 clear
        exit
     endif
     dele
     do while .not. eof()
        skip
        if numfact <> cleav
           exit
        endif
        dele
     enddo
     exit
   enddo
     sele a
     skip
enddo
@0,0 clear
@10,5 say 'Attention reorganisation fichier facturation en cours --------->'
sele a
pack
@0,0 clear
@10,5 say 'Attention reorganisation fichier payements en cours --------->'
sele b
pack
@0,0 clear
@10,5 say 'Attention reorganisation fichier mvts facture et avoir en cours --------->'
sele e
pack
@0,0 clear
@10,5 say 'Attention reorganisation fichier avoir en cours --------->'
sele c
pack
close data
sele a
@0,0 clear
@10,5 say 'Attention reorganisation fichier mvts E/S en cours --------->'
use msfmvt index msfmvt1,msfmvt
dele all
go top
pack
@0,0 clear
@10,5 say 'Attention maj fichier parametres en cours --------->'
sele b
use fichpft
replace nftpft with nblpft
replace nblpft with 0
ann=val(substr(annpft,2,2))+1
anna="/"+str(ann)
annb=subs(anna,1,1)+subs(anna,10,2)
replace annpft with annb
@0,0 clear
@10,5 say 'Attention reorganisation fichier avances en cours --------->'
sele c
use favance index favance1,favance2
dele all
go top
pack
@0,0 clear
@10,5 say 'Attention maj fichier article en cours --------->'
close data
use msfart index msfart
replace all soldq with qtestk
@0,0 clear
@10,5 say 'Attention reindexation des fichiers en cours --------->'
do etlntx
return
