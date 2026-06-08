@0,0 clear
set talk off
close data
use msfcli index msfcli
ind=0
@10,10 say 'maj client en cours------------>'
do while .not. eof()
   @10,43 say ind pict '@z 999999'
   replace chafec with chafep
   replace avrec with avrep
   replace payec with payep
   replace chafep with 0,avrep with 0,payep with 0
   ind=ind+1
   skip
enddo
@11,10 say 'fin maj'
