********
Set talk off
set date fren
set score off
        S=0
wmtntf = 0
ZZ=0
zmtntf =0
rp=space(1)
datd=date()
datf=date()
	L = 6
WREP=0
	REP1 =" "
	STORE .T. TO SBOUC
        DO WHILE SBOUC
do color with "I"
CLEAR
        @1,0               
	@24,0
	do color with "F"
	@ 2,15 SAY " C O N S U L T A T I O N   D E S  F A C T U R E S "
	do color with "I"
        @0,0                
        @0,0 SAY nomst
        @0,63 SAY "Gestion De Stock"
        @3,0 TO 22,79 DOUBLE
	ZX = 0
	do color with "F"
	@ 09,10 say '                                       '
	@ 10,10 SAY 'CONSULTATION DES FACTURE  H TVA ....(1)'
	@ 11,10 say '                                       '
	@ 12,10 SAY 'CONSULTATION DES FACTURE  TTC ......(2)'
	@ 13,10 say '                                       '
	@ 16,10 SAY 'VOTRE CHOIX   S V P   :'GET ZX  pict '@z 9' range 1,2
	READ
	@ 16,36 SAY  ZX pict '@z 9'
	@ 09,10 say '                                       '
	@ 10,10 SAY '                                       '
	@ 11,10 say '                                       '
	@ 12,10 SAY '                                       '
	@ 13,10 say '                                       '
	@ 16,10 SAY '                              '

	@ 10,10 SAY 'DONNER LA DATE DEBUT SOUS/F JJ/MM/AA : '
	@ 12,10 SAY 'DONNER LA DATE FIN SOUS/F JJ/MM/AA   : '
	@ 10,50 GET datd
	READ
	@ 10,50 SAY datd
	@ 12,50 GET datf
	READ
	@ 12,50 SAY datf
	do color with "I"
	@ 09,10 say '                                       '
	@ 10,10 SAY '                                       '
	@ 11,10 say '                                       '
	@ 12,10 SAY '                                       '
	@ 13,10 say '                                       '
	@ 16,10 SAY '                              '
select a 
use ffact index fnfact
select b
use favr index favr2
select a
	do color with "I"
	@3,11 SAY 'Ñ'
	@3,22 SAY 'Ñ'
	@3,53 SAY 'Ñ'
	@3,63 SAY 'Ñ'
	@ 04,02 SAY 'No Facture'
	@ 04,11 SAY '³'
	@ 04,12 SAY 'No Client'
	@ 04,22 SAY '³'
	@ 04,33 SAY 'NOM Client '
	@ 04,53 SAY '³'
        @ 04,56 SAY 'Date'
        @ 04,63 SAY '³'
	@ 04,65 SAY '  Montant'
        @5,1 TO 5,78 DOUBLE
        @5,0 SAY "Ì"
        @5,79 SAY  "¹" 

@5,11 SAY 'Ø'
@5,22 SAY 'Ø'
@5,53 SAY 'Ø'
@5,63 SAY 'Ø'

DO WHILE  L<=21

@L,11 SAY '³'
@L,22 SAY '³'
@L,53 SAY '³'
@L,63 SAY '³'
L=L+1
ENDDO

@22,11 SAY 'Ï'
@22,22 SAY 'Ï'
@22,53 SAY 'Ï'
@22,63 SAY 'Ï'

L=6
set filt to datd <= datef .and. datf >= datef
if datd >datef
	skip
endif
if datf <datef
	skip
endif
DO WHILE .NOT. EOF()
    IF L<=20

	ZZ=ZZ+1
	@ 23,15 SAY ZZ PICT "@Z 999"
	@ L,02 SAY numbf
wcode=numbf
** L,11 SAY '³'
	@ L,12 SAY cdclf pict '@z 999999'
	@ L,20 SAY clclf
*@ L,23 SAY '³'
	@ L,23 SAY nmclf
*@ L,53 SAY '³'
	@ L,54 SAY datef
*@ L,63 SAY '³'
IF ZX = 2
	@ L,65 SAY mtntf pict '@z 999 999,999'
wmtntf =wmtntf + mtntf
ELSE
zmtntf = mtntf - (frtv1+frtv2)
	@ L,65 SAY Zmtntf pict '@z 999 999,999'
wmtntf =wmtntf + zmtntf
endif
	@ 23,65 SAY wmtntf pict '@z 999 999,999'
	L=L+1
	SKIP
        LOOP
Endif
	ZREP = ' '
	@ 24,0
        @ 24,20 SAY 'Taper (ENTER) Pour Continuer Sinon Taper (F) ?'  GET ZREP
        READ
	@ 24,0
        ZREP=UPPER(ZREP)
     IF ZREP = "F"
        STORE .F. TO SBOUC
        STORE .F. TO LEC
        set filt to
        S=1
	close data
	return
     ENDIF
	  L=6

DO WHILE L<=21
	@ L ,02 SAY SPACE(9)
	@ L ,12 SAY SPACE(9)
	@ L ,23 SAY SPACE(29)
	@ L ,54 SAY SPACE(8)
        @ L ,64 SAY SPACE(12)
    L=L+1
ENDDO
l=6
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
	@ L,12 SAY numbf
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

if l >= 20
	ZREP = ' '
	@ 24,0
        @ 24,20 SAY 'Taper (ENTER) Pour Continuer Sinon Taper (F) ?'  GET ZREP
        READ
	@ 24,0
        ZREP=UPPER(ZREP)
     IF ZREP = "F"
        STORE .F. TO SBOUC
        STORE .F. TO LEC
        set filt to
        S=1
	close data
	return
     ENDIF
	  L=6

DO WHILE L<=21
	@ L ,02 SAY SPACE(9)
	@ L ,12 SAY SPACE(9)
	@ L ,23 SAY SPACE(29)
	@ L ,54 SAY SPACE(8)
        @ L ,64 SAY SPACE(12)
    L=L+1
ENDDO
l=6
endif
L=L+1
skip
enddo
	@ 23,65 SAY wmtntf pict '@z 999 999,999'
REP1=" "
        @24,0            
	@ 24,10 SAY 'FIN FICHIER TAPEZ RETURN '  GET REP1
	READ
	set filt to
	close data
	return
ENDDO
set filt to
close data
return
**
*

