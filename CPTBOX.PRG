*parameters ld,lf,cd,cf
set talk off
cc="Û"
c1="ß"
c2="Ü"
wcd=cd
@ ld,cd say replicate ("ß",cf-cd)
wld=ld
do while wld < lf+1
   @ wld,cd say cc
   @ wld,cf say cc
   wld=wld+1
   loop
enddo
wcd=cd
@ lf,cd say replicate ("Ü",cf-cd)
@ lf,cd say cc
return
