clea
use fichpft
nf=nblpft
annf=annpft
@ 10,10 say 'No Facture :'
@ 11,10 say 'Ann‚e      :'

@ 10,23 get nf pict '@z 999999'
read
@ 10,23 say nf pict '@z 999999'
@ 11,23 get annf
read
@ 11,23 say annf
repl nblpft with nf
repl annpft with annf
use
return
**
*


