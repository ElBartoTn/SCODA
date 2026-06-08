*:*********************************************************************
*:
*:      Programme: MSMOFR.PRG
*:
*:    Application: GESTION DU STOCK
*:         Auteur: GUETTARI MOULDI
*:      Copyright (c) 1993, MOULDI
*:DerniŠre modification: 01/01/80      0:39
*:
*:     Appel‚ par: STC01.PRG                     
*:
*:        Appelle: UPPER()        (function  in ?)
*:               : EOF()          (function  in ?)
*:               : SPACE()        (function  in ?)
*:
*:        Utilise: MSFFRN.DBF     
*:
*:          Index: MSFFRN.IDX
*:
*:   Document‚ le: 04/09/93 at 16:53               FoxDoc  version 1.0
*:*********************************************************************
set talk off
set score off
do color with "F"
clear
k=0
@1,0
@24,0
do color with "I"
@ 2,25 say "MODIFICATION D'UNE FICHE FOURNISSEUR"
@1,1 say nomst
@1,60 say "GESTION DE STOCK"
do color with "J"
@3,0 to 22,79 double
use msffrn  index msffrn
store .t. to sbouc
do while sbouc
   do color with "J"
   lreff = space (4)
   lfour = space (25)
   ladrf = space (30)
   lntef = space (09)
   lvilf = space (15)
   lperf = space (25)
   lncpf = space (11)
   @ 09,10 say 'REFERENCE   : '
   @ 11,10 say 'FOURNISSEUR : '
   @ 13,08 say '  ADRESSE   : '
   @ 13,55 say '  No TEL. : '
   @ 15,08 say '  VILLE     : '
   @ 17,08 say '  PERSONNE A CONTACTER : '
   @ 19,08 say '  No DE COMPTE         : '
   store .t. to lec
   do while lec
      do color with "F"
      @ 09,25 get lreff
      read
      @ 09,25 say lreff
      if lreff = "    "
         k=1
         exit
      endif
      lreff=upper(lreff)
      seek lreff
      if eof()
         @24,0
	 b=" "
	 do color with "R"
         @ 24,13 say 'FOURNISSEUR  INEXISTANT'  get b
         read
         @24,0
	 lreff="    "
	 do color with "F"
         @09,25 say space(4)
         loop
      endif
      store .f. to lec
   enddo
   if k=1
      exit
   endif
   
   store four to lfour
   store adrf to ladrf
   store ntef to lntef
   store vilf to lvilf
   store perf to lperf
   store ncpf to lncpf
   @ 11,25 say lfour
   @ 13,25 say ladrf
   @ 13,66 say lntef
   @ 15,25 say lvilf
   @ 17,34 say lperf
   @ 19,34 say lncpf
   @ 11,25 get lfour
   read
   @ 11,25 say lfour
   @ 13,25 get ladrf
   read
   @ 13,25 say ladrf
   @ 13,66 get lntef
   read
   @ 13,66 say lntef
   @ 15,25 get lvilf
   read
   @ 15,25 say lvilf
   @ 17,34 get lperf
   read
   @ 17,34 say lperf
   @ 19,34 get lncpf
   read
   @ 19,34 say lncpf
   zrep=" "
   do while .not. zrep$"iIvVrR"
      set colo to /w
      @24,0
      @ 24,0 say '  (I)gnorer ³ (V)alidation + Autre Modification  ³  (R)etour menu + validation'  get zrep pict "!"
      read
      @24,0
   enddo
   zrep=upper(zrep)
   if zrep = 'I'
      exit
   endif
   
   if zrep ="V"
      lreff=upper (lreff)
      replace reff with lreff
      lfour=upper (lfour)
      replace four with lfour
      ladrf=upper (ladrf)
      replace adrf with ladrf
      lntef=upper (lntef)
      replace ntef with lntef
      lvilf=upper (lvilf)
      replace vilf with lvilf
      lperf=upper (lperf)
      replace perf with lperf
      lncpf=upper (lncpf)
      replace ncpf with lncpf
      lreff = space (4)
      lfour = space (25)
      ladrf = space (30)
      lntef = space (09)
      lvilf = space (15)
      lperf = space (25)
      lncpf = space (11)
      @9,25 say space(4)
      @11,25 say space(25)
      @13,65 say space(9)
      @13,25 say space(30)
      @15,25 say space(15)
      @17,34 say space(25)
      @19,34 say space(11)
      loop
   endif
   if zrep="R"
      lreff=upper (lreff)
      replace reff with lreff
      lfour=upper (lfour)
      replace four with lfour
      ladrf=upper (ladrf)
      replace adrf with ladrf
      lntef=upper (lntef)
      replace ntef with lntef
      lvilf=upper (lvilf)
      replace vilf with lvilf
      lperf=upper (lperf)
      replace perf with lperf
      lncpf=upper (lncpf)
      replace ncpf with lncpf
      exit
   endif
enddo
store .f. to sbouc
store .f. to lec
close data
return
**
*
*: EOF: MSMOFR.PRG

