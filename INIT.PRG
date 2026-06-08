set talk off
set date french
do while .t.
on escape quit
rep=0
clear
c=80
y=1
x='C O M P U T E R'
z='G E N E R A L'
D='30, rue de la lybie hammam-lif -TUNIS- tel 294.261'
e='vous assure une tres bonne gestion'
t=0 
p=16
f=1
store .t. to aff
do while aff
   c=c-1
   if c=-9
      exit
   endif
   if c > 30
      @08,c say space(80)
      @08,c say z
      @09,0
   endif
   if c > 0
      @ 12,c say space(80)
      @ 12,c say d
      @ 13,0
   endif
   do attente
   p=p-1
   t=t+1
   if p > 0
      @ 10,y say substr(x,p,t)
   else
      @ 10,y say ' '
      y=y+1
      @ 10,y say x
   endif 
   c=c-1
enddo
t=0 
p=35
f=0
y=1
store .t. to aff
do while aff
   do attente
   p=p-1
   t=t+1
   if p > 0
      @ 18,y say substr(e,p,t)
   else
      @ 18,y say ' '
      y=y+1
      @ 18,y say e
      exit
   endif 
enddo
@ 20,40 say date()
do while .t.
   rep=0
   @ 6,0 to 22,79
   @ 6,0 to 22,79 double
   @ 20,49 say time()
   rep=inkey()
   if rep <> 0
      exit
   endif
enddo
do crabl
enddo
clear
