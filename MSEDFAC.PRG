SET TALK OFF
	SELECT 1
	USE FMVTA INDEX FMVTA
	SELECT 2
	USE FICHPFT
	SELECT 3
	USE MSFCLI INDEX MSDCLI,MSICLI
	SELECT 4
	USE MSFART INDEX MSIART
	SELECT 5
	USE FBLV INDEX IBLV,HBLV
	SELECT 8
        USE DCDCL
LIBA=SPACE(79)
LIBB=SPACE(79)
LIBC=SPACE(79)
l2= '-------------------------------'
L1 = '-------------------------------------------------------------------------------'
fint=0
NMFL=SPACE(6)
ETAF=SPACE(1)
WZ=0
STORE .T. TO DEB
DO WHILE DEB
XREP=0
GNUMBL=space(6)
CLEO=SPACE(4)
CLEO1=SPACE(7)
CLEAR 
@ 01,02 SAY 'STE CONFECTION OSMANI'
@ 01,65 SAY 'FACTURATION'
@ 05,32 SAY 'EDITION DES FACTURES'
@ 10,10 SAY 'Edition Totale .......................(1) '
@ 12,10 SAY 'Edition Partielle ....................(2) '
@ 14,10 SAY 'Fin De Travail .......................(3) '
@ 16,10 SAY '               Votre Choix S.V.P ........>  '
@ 16,56 GET XREP PICTURE '@Z 9' RANGE 1,3
READ
SELECT 5
IF XREP = 3
	SELECT 1
	USE 
	SELECT 2
	USE 
	SELECT 3
	USE 
	SELECT 4
	USE 
	SELECT 5
	USE 
	SELECT 8
        USE
RETURN
ENDIF
IF XREP = 2
   WZ = 1
   LD=5
   LF=9
   CD=0
   CF=78
   CLEAR
   DO CPTBOX
   @ 7,10 SAY 'DONNER LE Nø DE BON DE LIVRAISON SINON TAPER (RETURN):'
   STORE .T. TO CNBL
   DO WHILE CNBL
      STORE .F. TO CNBL
      @ 7,66 GET GNUMBL 
      READ
      @ 24,0
      @ 7,66 SAY GNUMBL 
      if gnumbl = space(6)
         fint = 1
	SELECT 1
	USE 
	SELECT 2
	USE 
	SELECT 3
	USE 
	SELECT 4
	USE 
	SELECT 5
	USE 
	SELECT 8
        USE
         RETURN
      endif
      SELECT 5
      SEEK GNUMBL
      IF EOF()
         @ 24,0 SAY 'PAS DE MVT POUR CE Nø DE BON DE LIVRAISON'
         STORE .T. TO CNBL
         LOOP
      ENDIF
   ENDDO 
   if fint=1
      exit
   endif
ENDIF
IF XREP= 1
   WZ=0
ENDIF
         if wz=0
            go top
         endif
         SET DEVICE TO PRINT
         SET TALK OFF
         ZIFCT=1
       DO WHILE .NOT. EOF ()
	select 5
                     if wz=0
                        if etal=1
                           skip
                           loop
                        endif
                     endif
                     IF nmfl = SPACE(6)
                         SELECT 2
                         WSEDFT = NFTPFT+1
                         ZNF1 = STR(WSEDFT,3) + SUBSTR(ANNPFT,1,3)
                         REPLACE NFTPFT WITH WSEDFT
                         else
                           SELECT 5
                           ZNF1=SUBSTR(NMFL,1,6)
                     ENDIF
           SELECT 5
           DO WHILE .NOT. EOF ()
                             STORE .T. TO TRAIT
                   DO WHILE TRAIT
                           IF EOF ()
                                   EXIT
                           ENDIF
                             STORE .F. TO TRAIT
                       IF WZ=0
                           IF NUMBL=space(6)
                                   SKIP
                             STORE .T. TO TRAIT
                                   LOOP
                           ENDIF
                           IF ETAF=1
                                   SKIP
                             STORE .T. TO TRAIT
                                   LOOP
                           ENDIF
                       ENDIF
                   ENDDO
            DO WHILE .NOT. EOF ()
                   CLEO=CDCLL
                   SELECT 3
                     SEEK CLEO
                     @ 2,0   SAY CHR (14)
                     @ 2,0   SAY 'C B S'
                     @ 2,25  SAY CHR(14)
                     @ 2,34  SAY 'Osmani'
                     @ 3,0   SAY CHR(18)
                     @ 3,0   SAY 'Confection Bonneterie Sport'
                     @ 4,0   SAY 'Ain Zaghouan Km11 Rte La Marsa TUNIS'
                     @ 5,0   SAY 'TEL:(01) 344 947'
                     @ 6,40  SAY 'Doit Mr: '
                     @ 6,49  SAY CLIE
                     @ 7,40  SAY 'Adresse:'
                     @ 7,49  SAY ADRE
                     @ 8,40  SAY 'Tel:'
                     @ 8,45  SAY NTEL
                 SELECT 5
                      @ 11,0   SAY CHR(14)
                      @ 11,14  SAY 'FACTURE Nø:'
                      @ 11,25  SAY CHR(14)
                      @ 11,26  SAY ZNF1 
                      @ 12,0  SAY CHR(18)
                           L0='*'
                           L1='---------'
                           L2='------'
                           L3='*---------*'
                           L4='---------------------------------------*'
                           L5='------*'
                           L6='---------*'
                           L7='-----------*'
                           L8=L3+L4+L5+L6+L7
                           L9=L0+L1+L1+L1+L1+L1+L1+L1+L1+L2+L0
                      @ 13,0  SAY L9
                      @ 14,0  SAY L0   
                      @ 14,5  SAY 'TUNIS LE:'
                      @ 14,19 SAY L0
                      @ 14,22 SAY '     BON DE LIVRAISON Nø'
                      @ 14,59 SAY L0
                      @ 14,65 SAY 'CODE CLIENT'
                      @ 14,79 SAY L0
                      @ 15,0  SAY L0  
                      @ 15,5  SAY DATE()
                      @ 15,19  SAY L0
                      @ 15,34 SAY NUMBL
                      @ 15,59 SAY L0
                      @ 15,65 SAY CDCLL
                      @ 15,79 SAY L0
                      @ 16,0   SAY L8
                      @ 17,0   SAY L0    
                      @ 17,1  SAY 'REFERENCE'
                      @ 17,10  SAY L0  
                      @ 17,24  SAY 'DESIGNATION'
                      @ 17,50 SAY L0 
                      @ 17,53  SAY 'QTE'
                      @ 17,57 SAY L0
                      @ 17,58  SAY  'PRIX UNIT'
                      @ 17,67  SAY L0
                      @ 17,70  SAY 'MONTANT'
                      @ 17,79  SAY L0
                      @ 18,0  SAY L8
                            J=19
                            I=0
                            TPT=0
                       CLEO1=NUMBL+'L'
			NBR=NBRLI
		SELECT 1
		 SEEK CLEO1
               STORE .T. TO BOUC
               DO WHILE I < NBR
                  STORE .F. TO BOUC
                  I=I+1
                  PT=0
                  IF CODO='L'
                     QTE=QTEA
                     PRU=PRUA
                     REF=REFA
                     SELECT 4
                     SEEK REF
                     DES=DESIG
                     PT=QTE*PRU
                     TPT=TPT+PT
                     @ J,0  SAY L0
                     @ J,2  SAY REF            
                     @ J,10  SAY L0
                     @ J,11  SAY DES
                     @ J,50  SAY L0
                     @ J,51  SAY QTE         PICTURE '@Z 999999'    
                     @ J,57  SAY L0
                     @ J,58  SAY PRU         PICTURE '@Z 99999.999'
                     @ J,67  SAY L0
                     @ J,69  SAY PT          PICTURE '@Z 999999.999'   
                     @ J,79  SAY L0
                        J=J+1
                  ENDIF
		SELECT 1
		SKIP
               ENDDO
                     @ J,0  SAY L0
                     @ J,10  SAY L0
                     @ J,50  SAY L0
                     @ J,57  SAY L0
                     @ J,67  SAY L0
                     @ J,79  SAY L0
                        J=J+1
                     @ J,0  SAY L0
                     @ J,10  SAY L0
                     @ J,50  SAY L0
                     @ J,57  SAY L0
                     @ J,67  SAY L0
                     @ J,79  SAY L0
                        J=J+1
                     @ J,0  SAY L0
                     @ J,10  SAY L0
                     @ J,50  SAY L0
                     @ J,57  SAY L0
                     @ J,67  SAY L0
                     @ J,79  SAY L0
                        J=J+1
                     @ J,0  SAY L0
                     @ J,10  SAY L0
                     @ J,50  SAY L0
                     @ J,57  SAY L0
                     @ J,67  SAY L0
                     @ J,79  SAY L0
                        J=J+1

                 @ J,0  SAY L8
                 @ J,0  SAY ' '
                  J=J+1
                  TPTT=0
                SELECT 5
                @ J,0  SAY L0
                @ J,1  SAY 'TAXES:t.t.c'
                @ J,14  SAY 'ESCOMPTE:'
                @ J,23  SAY  ESCPT
                IF REMS>0   
                    @ J,29  SAY 'REMISE:'
                    @ J,37  SAY REMS
                    TPTT=tpt-(TPT*((ESCPT+REMS)/100))
                  ELSE
                    TPTT=tpt-(TPT*(ESCPT/100))
                ENDIF
                    @ J,46  SAY 'MONTANT DE LA FACTURE:'
                    @ J,69  SAY TPTT    PICTURE '@Z 999999.999'
                    @ J,79  SAY L0
                       J=J+1
                    @ J,0   SAY L9
                      J=J+1
                    @ J,0  SAY L0
		  NPT = 0
                         IF MDPA1<>'N'
                            IF MDPA1='C'
                               LIBA= 'PREMIER VERSEMENT:CHEQUE Nø:'+NMCH1+ 'BANQUE:'+BNQE1+'MONTANT:'
                            ENDIF
                            IF MDPA1='T' 
                               LIBA= 'PREMIER VERSEMENT:         TRAITE Nø:'+NMCH1 + 'AU MONTANT DE: '
                            ENDIF
                            IF MDPA1='E'
                               LIBA= 'PREMIER VERSEMENT:              PAYER EN ESPESE UN MONTANT DE:'
                            ENDIF
			IF MDPA1 <> ' '
                           @ J,0  SAY L0
                           @ J,2  SAY LIBA
			   @ J,69 SAY MNTP1  PICTURE '@Z 999999.999' 
                           @ J,79 SAY L0
                           @ J,0  SAY ' '
			  J = J + 1    
			ENDIF
                        IF MDPA2 <>'N'
                            IF MDPA2='C'
                               LIBB='DEUSIEME VERSEMENT:CHEQUE Nø:'+NMCH2+'BANQUE:'+BNQE2+'MONTANT:'
                            ENDIF
                            IF MDPA2='T'
                               LIBB='DEUSIEME VERSEMENT:          TRAITE Nø:'+NMCH2+'AU MONTANT DE: '
                            ENDIF
                            IF MDPA2='E'
                               LIBB='DEUSIEME VERSEMENT:             PAYER EN ESPESE UN MONTANT DE:'
                            ENDIF
			IF MDPA2 <> ' '
                           @ J,0  SAY L0
                           @ J,2  SAY LIBB
                           @ J,69 SAY MNTP2    PICTURE '@Z 999999.999'
                           @ J,79 SAY L0
                           @ J,0  SAY ' '
			  J = J + 1
			ENDIF
                        IF MDPA3<>'N' .OR. MDPA3 <> ' '
                            IF MDPA3='C'
                               LIBC='TROISIEME VERSEMENT:CHEQUE Nø:'+NMCH3+'BANQUE:'+BNQE3+'MONTANT:'
                            ENDIF
                            IF MDPA3='T'
                               LIBC='TROISIEME VERSEMENT:          TRAITE Nø:'+NMCH3+'AU MONTANT DE: ' 
                            ENDIF
                            IF MDPA3='E'
                               LIBC='TROISIEME VERSEMENT:             PAYER EN ESPESE UN MONTANT DE:'
                            ENDIF
			IF MDPA3 <> ' '
                           @ J,0  SAY L0
                           @ J,2  SAY LIBC
                           @ J,69 SAY MNTP3   PICTURE '@Z 999999.999'
                           @ J,79 SAY L0
                           @ J,0  SAY ' '
			  J = J + 1
			ENDIF
 			ENDIF
			ENDIF
			ENDIF
               NPT=TPTT-(MNTP1+MNTP2+MNTP3)
                   @ J,0 SAY L9
                   J=J+1 
                   @ J,0  SAY L0
                   @ J,50 SAY 'LE NET A PAYER:'
                   IF NPT=0
                     @ J,65 SAY 'ZERO MILLIES'
                    ELSE
                     @ J,69 SAY NPT PICTURE '@Z 999999.999'
                   ENDIF
                   @ J,79  SAY L0
                           J=J+1
                   @ J,0   SAY L9
                          J=J+1
                   @ J,0  SAY L0
                   @ J,3  SAY 'Net en votre aimable reglement:'
                   IF NPT=0
                     @ J,40 SAY 'ZERO MILLIES'
                   ENDIF
                   @ J,79 SAY L0
                         J=J+1
                   @ J,0 SAY L0
                   @ J,1 SAY CHR(15)
                   NP=NPT
select 8
lib=' '
mf=str(np,10,3)
mia=substr(mf,1,3)
mi=val(mia)
mi1a=substr(mf,1,1)
mi1=val(mi1a)
mi2a=substr(mf,2,2)
mi2=val(mi2a)
dia=substr(mf,4,3)
di=val(dia)
di1a=substr(mf,4,1)
di1=val(di1a)
di2a=substr(mf,5,2)
di2=val(di2a)
mila=substr(mf,8,3)
miln=val(mila)
mil=str(miln,3)
if mi > 0
   if mi1 > 0
      if mi1=1
         lib=lib+' CENT'
         else
            goto mi1
            zf1=upper(lnumero)
            zf=trim(zf1)
            lib=lib+' '+zf+ ' CENTS'
      endif
   endif
   if mi2 > 1
      goto mi2
      zf1=upper(lnumero)
      zf=trim(zf1)
      lib=lib+' '+zf
   endif
   if di=0
      lib=lib+' MILLE DINARS'
      else
         lib=lib+' MILLE'
   endif
endif
if di > 0
   if di1 > 0
      if di1 = 1
         lib=lib+' CENT'
         else
            goto di1
            zf1=upper(lnumero)
            zf=trim(zf1)
            lib=lib+' '+zf+' CENTS'
      endif
   endif
   if di2 > 0
      goto di2
      zf1=upper(lnumero)
      zf=trim(zf1)
      lib=lib+' '+zf
   endif
   if di = 1
      lib=lib+' DINAR'
      else
         lib=lib+' DINARS'
   endif
endif
if miln > 0
   if np > 0
      lib=lib+' et'
   endif
   lib=lib+' '+mil
   if np > 0.001
      lib=lib+' MILLIMES'
      else
         lib=lib+' MILLIME'
   endif 
endif
@ j,2 say lib
@ J,178 SAY CHR(18)
@ J,79 SAY L0
         J=J+1
         @ J,0  SAY L9
         @ J,0  SAY ' '
        select 5
         REPLACE ETAF WITH ZIFCT
         IF NMFL = SPACE(6)
            REPLACE NMFL WITH ZNF1
         ENDIF
         IF WZ=0
            SKIP
         ENDIF
            exit
       ENDDO
        EXIT
   ENDDO
   IF WZ=1
      EXIT
   ENDIF
ENDDO
set print off
set device to screen
ENDDO

