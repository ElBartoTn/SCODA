Set talk off
set score off
S=0
select a 
use ffact index fnfact
select b
use favr index favr2
select a
rp=space(1)
datd=date()
datf=date()
wmtntf=0
ZZ=0
WREP=0
l=66
PAG = 0
D1='-----------------------------------------------------------------------------------------------------------------------'
	REP1 =" "
	STORE .T. TO SBOUC
        DO WHILE SBOUC

CLEAR
        SET COLO TO /W
        @1,0               
        @24,0              
	@ 1,2 SAY "    E D I T I O N  T O T A L  D E S  F A C T U R E S "
        SET COLO TO W
	set colo to gr/r
        @0,0                
        @0,0 SAY nomst
        @0,63 SAY "Gestion De Stock"
	set colo to w	
        @3,0 TO 22,79 DOUBLE

	ZX = 0
	@ 10,10 SAY 'CONSULTATION DES FACTURE  H TVA ....(1)'
	@ 12,10 SAY 'CONSULTATION DES FACTURE  TTC ......(2)'
	@ 16,10 SAY 'VOTRE CHOIX   S V P   :'GET ZX  pict '@z 9' range 1,2
	READ
	@ 16,36 SAY  ZX pict '@z 9'

	@ 10,10 SAY '                                       '
	@ 12,10 SAY '                                       '
	@ 16,10 SAY '                              '
	@ 10,10 SAY 'DONNER LA DATE DEBUT SOUS/F JJ/MM/AA : '
	@ 12,10 SAY 'DONNER LA DATE FIN SOUS/F JJ/MM/AA : '
	@ 10,48 GET datd
	READ
	@ 10,48 SAY datd
	@ 12,46 GET datf
	READ
	@ 12,46 SAY datf
	@ 10,5 SAY SPACE(65)
	@ 12,5 SAY SPACE(65)
	@ 10,20 SAY 'EDITION EN COURS '
set filt to datd <= datef .and. datf >= datef
if datd >datef
	skip
endif
if datf <datef
	skip
endif
set print on 
set devi to print
@ 0,0 say chr(15)
DO WHILE .NOT. EOF()
    IF L>56
	PAG=PAG+1
        @0,0 SAY nomst
        @1,95 SAY "Gestion De Stock"
	@ 2,25 SAY "    E D I T I O N  T O T A L  D E S  F A C T U R E S "
        @2,95 SAY "PAGE : "
        @2,102 SAY  PAG PICT '@Z 9999'
	@ 03,01 SAY d1
	@ 04,01 SAY '³'
	@ 04,02 SAY 'N Facture'
	@ 04,11 SAY '³'
	@ 04,12 SAY 'No Client'
	@ 04,22 SAY '³'
	@ 04,33 SAY 'NOM Client '
	@ 04,53 SAY '³'
        @ 04,56 SAY 'Date'
        @ 04,63 SAY '³'
	@ 04,65 SAY 'Montant'
        @ 04,80 SAY '³'
	@ 04,82 SAY 'Mode de payment'
        @ 04,119 SAY '³'
	@ 05,01 SAY d1
	L = 6
    ENDIF
	@ L,01 SAY '³'
	@ L,02 SAY numbf
wcode=numbf
	@ L,11 SAY '³'
	@ L,12 SAY cdclf pict '@z 999999'
	@ L,20 SAY clclf
	@ L,22 SAY '³'
	@ L,23 SAY nmclf
	@ L,53 SAY '³'
	@ L,54 SAY datef
	@ L,63 SAY '³'
IF ZX = 2
	@ L,65 SAY mtntf pict '@z 999 999,999'
wmtntf =wmtntf + mtntf
ELSE
zmtntf = mtntf - (frtv1+frtv2)
	@ L,65 SAY Zmtntf pict '@z 999 999,999'
wmtntf =wmtntf + zmtntf
endif
        @ L,80 SAY '³'
if mtavr + mtdpf = mtntf
	@ L,82 SAY mpayf
endif
        @ L,119 SAY '³'
	L=L+1
	SKIP
Enddo

set filt to
close data
select a 
use ffact index fnfact
select b
use favr index favr2
   select b
set filt to datd <= datea .and. datf >= datea
if datd >datea
	skip
endif
if datf <datea
	skip
endif
DO WHILE .NOT. EOF()
	@ L,02 SAY numba
	@ L,02 SAY 'A'
wnumbf = numbf
SELE A
SEEK WNUMBF
	@ L,12 SAY cdclf pict '@z 999999'
	@ L,20 SAY clclf
	@ L,23 SAY nmclf
SELE B
	@ L,54 SAY datea

IF ZX = 2
	@ L,65 SAY mtnta pict '@z 999 999,999'
wmtntf =wmtntf - mtnta
ELSE
zmtntf = mtnta - (frtv1+frtv2)
	@ L,65 SAY Zmtntf pict '@z 999 999,999'
wmtntf =wmtntf - zmtntf
endif
	@ L,01 SAY '³'
	@ L,11 SAY '³'
	@ L,22 SAY '³'
	@ L,53 SAY '³'
	@ L,63 SAY '³'
        @ L,80 SAY '³'
        @ L,119 SAY '³'
SKIP
L=L+1
enddo
	@ l,01 SAY d1
	l=l+1
	@ l,01 SAY '³'
	@ l,30 SAY 'Montant Total : '
	@ l,65 SAY wmtntf pict '999 999,999'
        @ l,119 SAY '³'
	l=l+1
	@ l,01 SAY d1
@ l,10 say '    '
@ l,0 say chr(18)
set print off
set devi to scre
set filt to
STORE .F. TO SBOUC
enddo
close data
return
**
***
*
