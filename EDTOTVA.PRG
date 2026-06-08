***********

*** D‚sindentation du programme effectu‚e le  1/ 1/1980
SELE A
USE ffact
SELE B
USE FAVR
SELE A
SET TALK OFF
SET SCORE OFF
CLEA
DATD=DATE()
DATF=DATE()
lg = 1
	@ 10,10 SAY 'DONNER LA DATE DEBUT SOUS/F JJ/MM/AA : '
	@ 12,10 SAY 'DONNER LA DATE FIN SOUS/F JJ/MM/AA : '
	@ 10,48 GET DATD
	READ
	@ 10,48 SAY DATD
	@ 12,48 GET DATF
	READ
	@ 12,48 SAY DATF
	
	@ 10,10 SAY '                                                   '
	@ 12,10 SAY '                                                   '
        SET COLO TO /W
	ZZ=0
	ZX=0
	LTVA = 0
	K=0
        @1,0              
        @24,0               
	@ 1,15 SAY "       CUMULES     DES   T.V.A.   &   FACTURE  SANS T.V.A. "
        SET COLO TO W
	set colo to gr/r
        @0,0              
        @ 0,0 SAY  nomst
        @0,63 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE
        @10,10 SAY "    EDITION EN COURS    " 
	tottv1 = 0
	tottv2 = 0
        tofac= 0
	totg = 0
*        set colo to /w
*	@ 09,67 SAY space(11)
*	set colo to w
set print on
set devi to print
        @ lg,2 SAY  nomst
	lg =lg + 2
	@ lg,10 SAY "       CUMULES     DES   T.V.A.   &   FACTURE  SANS T.V.A. "
	lg =lg + 2
        @ lg,08 SAY  'DATE DEBUT  : '
        @ lg,23 SAY DATD
        @ lg,40 SAY  'DATE FIN    : '
        @ lg,55 SAY DATF
	lg =lg + 3
STORE .T. TO SBOUC
DO WHILE SBOUC

set filt to datd <= datef .and. datf >= datef
**DO WHILE .NOT. EOF()
if datd >datef
	skip
endif
if datf <datef
	skip
endif
DO WHILE .NOT. EOF()
	tottv1 = tottv1 + frtv1
	tottv2 = tottv2 + frtv2
	totg = totg + mtntf
	if frtv1=0  .and. frtv2=0
	   tofac=tofac+mtntf
        @ lg,10 SAY  numbf
        @ lg,25 SAY  datef
        @ lg,40 SAY  mtntf PICT '@Z 999 999 999,999'
	lg =lg + 1
	endif
	skip
ENDDO
set filt to
sele b
set filt to datd <= datea .and. datf >= datea
**DO WHILE .NOT. EOF()
if datd >datea
	skip
endif
if datf <datea
	skip
endif
DO WHILE .NOT. EOF()
	tottv1 = tottv1 - frtv1
	tottv2 = tottv2 - frtv2
	totg = totg - mtnta
	if frtv1=0  .and. frtv2=0
	   tofac=tofac-mtnta
        @ lg,10 SAY  numba
        @ lg,25 SAY  datea
        @ lg,40 SAY  mtnta PICT '@Z 999 999 999,999'
	lg =lg + 1
	endif
	skip
ENDDO
tv1=(tottv1*100)/17
tv2=(tottv2*100)/29
	lg =lg + 2
        @ lg,06 SAY  'MONTANT TOTAL 17%  : '
        @ lg,28 SAY  TV1 PICT '@Z 999 999 999,999'
	lg =lg + 1
        @ lg,06 SAY  'MONTANT TOTAL 29%  : '
        @ lg,28 SAY  TV2 PICT '@Z 999 999 999,999'
	lg =lg + 1
        @ lg,06 SAY  'MONTANT DES FACTURES HTVA : '
        @ lg,37 SAY  TOFAC PICT '@Z 999 999 999,999'
	lg =lg + 1
        @ lg,06 SAY  'MONTANT DES FACTURES TTC  : '
        @ lg,37 SAY  totg PICT '@Z 999 999 999,999'

set print off
set devi to scre
SET COLO TO /W
zv=" "
@24,0
*@24,0 SAY "                 TAPER  UNE  TOUCHE  POUR  CONTINUER       " get zv pict "!"
*read
@24,0
SET COLO TO W
STORE .F. TO SBOUC
ENDDO
set filt to
close data
return
***
**
*
