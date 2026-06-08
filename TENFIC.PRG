 
opt=1
do color with "C"
DO WHILE (opt !=0)
@ 6,10 clear to 12,35
@ 6,10 to 12,35 double
@ 8,12 prompt "  FICHIER DES ARTICLES "
@ 9,12 prompt "  FICHIER DES CLIENTS  "
@10,12 prompt "  FICHIER DES FOURNISSEURS  "
menu to opt
if lastkey()=27
return
endif
do case
   case opt=1
     loop
   case opt=2
     loop
   case opt=3
     loop
endcase
return
enddo
**********************************