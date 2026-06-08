*** D‚sindentation du programme effectu‚e le  1/ 1/1980
set date fren
SELE A
USE ffact
SELE B
USE FAVR
SELE A
SET TALK OFF
SET SCORE OFF
DO COLOR WITH "F"
CLEA
DATD=DATE()
DATF=DATE()
@ 5,3 TO 20,75 DOUBLE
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
 ZZ=0
 ZX=0
 LTVA = 0
 K=0
	@1,0
	@24,0
 DO COLOR WITH "I"
 @ 2,15 SAY "  CONSULTATION CHIFFRES D'AFFAIRES  "
	do color with "J"
	@0,0
	@0,63 SAY "Gestion De Stock"
	@3,0 TO 22,79 DOUBLE
 tottv1 = 0
 tottv2 = 0
 TOTTV3 = 0
 tottv4 = 0
 chif00 = 0
 chif06 = 0
 CHIF10 = 0
 chif17 = 0
 chif29 = 0
 chif0625=0
 chif1025=0
 chif1725=0
 chif2925=0
 totmajor =0
	tofac= 0
 totg = 0
*        set colo to /w
* @ 09,67 SAY space(11)
* set colo to w
STORE .T. TO SBOUC
DO WHILE SBOUC
	do color with "F"
	@ 7,08 SAY  'DATE DEBUT  : '
	@ 7,23 SAY DATD
	@ 7,40 SAY  'DATE FIN    : '
	@ 7,55 SAY DATF
	do color with "I"
	@ 9,06 say   " C.A.   HTVA : "
	@ 15,06 say  " C.A.  18 % : "
	@ 11,06 say  " C.A.  06 % : "
        @ 13,06 say  " C.A.  12 % : "
	@ 17,06 say  " C.A.  29 % : "
	@9,45	say  " MAJOR 25 %  : "
	@10,45	say  " TVA   06 %  : "
        @11,45  say  " TVA   12 %  : "
	@12,45	say  " TVA   18 %  : "
	@13,45	say  " TVA   29 %  : "
	@ 16,06 say  " T.V.A 18 % : "
	@ 12,06 say  " T.V.A 06 % : "
        @ 14,06 say  " T.V.A 12 % : "
	@ 18,06 say  " T.V.A 29 % : "
	@ 19,06 SAY  " TOTAL CHIFFRE D'AFFAIRES: "

set filt to datd <= datef .and. datf >= datef .AND. DECLARE=1
DO WHILE .NOT. EOF()
 do color with "F"
 if datef <  datd
  skip
 endif
 if datf < datef
   skip
 endif
 tottv1 = tottv1 + frtv1
 tottv2 = tottv2 + frtv2
 tottv3 = tottv3 + frtv3
 tottv4 = tottv4 + frtv4
  chif00 = chif00 + mtf00
  chif06 = chif06 + mtf06
  chif17 = chif17 + mtf17
  chif29 = chif29 + mtf29
  chif10 = chif10 + mtf10
  totmajor=totmajor+augtva
  if augtva>0
     chif0625=chif0625+frtv3
     chif1725=chif1725+frtv1
     chif2925=chif2925+frtv2
     chif1025=chif1025+frtv4
  endif
*if frtv1=0 .and. frtv2=0 .and. frtv3=0
*   chif00=chif00+mtntf
*endif
 totg = totg + mtntf
*chif06= (tottv3 * 100)/29
*chif17= (tottv1 * 100)/06
*chif29= (tottv2 * 100)/17
* chif00=totg-chif06-chif17-chif29
 @09,22 say chif00 pict '@z 999 999,999'
 @09,58 say totmajor pict '@z 999 999,999'
 @10,58 say chif0625 pict '@z 999 999,999'
 @11,58 say chif1025 pict '@z 999 999,999'
 @12,58 say chif1725 pict '@z 999 999,999'
 @13,58 say chif2925 pict '@z 999 999,999'
 @11,22 say chif06 pict '@z 999 999,999'
 @13,22 say chif10 pict '@z 999 999,999'
 @15,22 say chif17 pict '@z 999 999,999'
 @17,22 say chif29 pict '@z 999 999,999'
 @19,30 say totg   pict '@z 99 999 999,999'
 @12,22 say tottv3 pict '@z 999 999,999'
 @14,22 say tottv4 pict '@z 999 999,999'
 @16,22 say tottv1 pict '@z 999 999,999'
 @18,22 say tottv2 pict '@z 999 999,999'
 skip
ENDDO
SET FILT TO
SELE B
set filt to datd <= datea .and. datf >= datea
DO WHILE .NOT. EOF()
if datd >datea
 skip
endif
if datf <datea
 skip
endif
********   routine des avoirs ********** sign‚ mouldi
 tottv1 = tottv1 - frtv1
 tottv2 = tottv2 - frtv2
 tottv3 = tottv3 - frtv3
 tottv4 = tottv4 - frtv4
  chif00 = chif00 - mtf00
  chif06 = chif06 - mtf06
  chif17 = chif17 - mtf17
  chif29 = chif29 - mtf29
  chif10 = chif10 - mtf10
  totmajor=totmajor-augtva
  if augtva>0
     chif0625=chif0625-frtv3
     chif1725=chif1725-frtv1
     chif2925=chif2925-frtv2
     chif1025=chif1025-frtv4
  endif
 totg = totg - mtntA
 @09,22 say chif00 pict '@z 999 999,999'
 @09,58 say totmajor pict '@z 999 999,999'
 @10,58 say chif0625 pict '@z 999 999,999'
 @11,58 say chif1025 pict '@z 999 999,999'
 @12,58 say chif1725 pict '@z 999 999,999'
 @13,58 say chif2925 pict '@z 999 999,999'
 @11,22 say chif06 pict '@z 999 999,999'
 @13,22 say chif10 pict '@z 999 999,999'
 @15,22 say chif17 pict '@z 999 999,999'
 @17,22 say chif29 pict '@z 999 999,999'
 @19,30 say totg   pict '@z 99 999 999,999'
 @12,22 say tottv3 pict '@z 999 999,999'
 @14,22 say tottv4 pict '@z 999 999,999'
 @16,22 say tottv1 pict '@z 999 999,999'
 @18,22 say tottv2 pict '@z 999 999,999'
 skip
ENDDO
SET FILT TO

* tottv1 = tottv1 - frtv1
* tottv2 = tottv2 - frtv2
* if frtv1=0  .and. frtv2=0
*    tofac=tofac-mtnta
* endif
* totg = totg - mtnta
* skip
*ENDDO
*tv1=(tottv1*100)/17
*tv2=(tottv2*100)/29
*        @ 9,28 SAY  TV1 PICT '@Z 999 999 999,999'
*        @ 11,28 SAY  TV2 PICT '@Z 999 999 999,999'
*        @ 13,37 SAY  TOFAC PICT '@Z 999 999 999,999'
*        @ 15,37 SAY  totg PICT '@Z 999 999 999,999'
************  fin de routine des avoirs ********  sign‚ mouldi
SET COLO TO /W
zv=" "
@24,0
@24,0 SAY "                 TAPER  UNE  TOUCHE  POUR  CONTINUER       " get zv pict "!"
read
@24,0
SET COLO TO W
STORE .F. TO SBOUC
ENDDO
set filt to
close data
return
***
**
*
