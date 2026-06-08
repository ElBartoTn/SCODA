* Indentation du programme effectu‚e le 27/12/1987
SET TALK OFF
SELECT 1
USE FMVTA INDEX FMVTA
SELECT 3
USE MSFCLI INDEX MSDCLI,MSICLI
SELECT 4
USE MSFART INDEX MSIART
SELECT 6
USE FAVR INDEX FAVR
STORE .T. TO TRAIT
DO WHILE TRAIT
   WETAA='1'
   CLEAR
   @2,2 SAY 'C. B. S.           s.a.r.l.'
   @3,1 SAY '---------------------------'
   @4,2 SAY 'Confection Bonneterie Sport'
   @8,25 SAY 'E D I T I O N   D E S   A V O I R S'
   STORE .T. TO TEST
   DO WHILE TEST
      @18,0
      @15,10 SAY 'Taper (T) pour Total ou (B) par Bon ou (Q)uitter'
      STORE .T. TO TOUB
      DO WHILE TOUB
         TB=' '
         @15,60 GET TB
         READ
         TB=UPPER(TB)
         @15,60 SAY TB
         IF TB='B'
            GNAV=SPACE(6)
            @16,10 SAY 'Donner le Num du bon avoire'
            @16,40 GET GNAV
            READ
            @16,40 SAY GNAV
            IF GNAV='      '
               SELECT 1
               USE
               SELECT 3
               USE
               SELECT 4
               USE
               SELECT 6
               USE
               RETURN
            ENDIF
            SELECT 6
            SEEK GNAV
            IF EOF()
               @18,10 SAY "Cet avoire n'existe pas"
               LOOP
            ENDIF
            EXIT
         ENDIF
         IF TB='T'
            EXIT
         ENDIF
         IF TB='Q'
            SELECT 1
            USE
            SELECT 3
            USE
            SELECT 4
            USE
            SELECT 6
            USE
            RETURN
         ENDIF
         LOOP
         STORE .F. TO TOUB
      ENDDO
      @23,0 SAY ' (C)correction (autre car) validation '
      REP=' '
      @23,40 GET REP
      READ
      REP=UPPER(REP)
      @23,40 SAY REP
      IF REP='C'
         LOOP
      ENDIF
      STORE .F. TO TEST
   ENDDO
   STORE .T. TO BOUCLE
   DO WHILE BOUCLE
      set print on
      set device to print
      IF TB='T'
         SELECT 6
         IF EOF()
            STORE .F. TO BOUCLE
            EXIT
         ENDIF
         IF ETAA ='1'
            SKIP
            LOOP
         ELSE
            GNAV=NUMA
            REPLACE ETAA WITH WETAA
         ENDIF
      endif
      WCODA=CODA
      WESCA=ESCA
      WREMA=REMA
      WMNTA=MNTA
      SELECT 3
      SEEK WCODA
      WCLIE=CLIE
      WADRE=ADRE
      WNTEL=NTEL
      @ 1,0 SAY CHR(14)
      @ 1,0 SAY "C  B  S"
      @ 2,0 SAY CHR(18)
      @ 2,0 SAY "Confection Bonneterie Sport"
      @ 2,27 SAY CHR(14)
      @ 2,46 SAY "Osmani"
      @ 3,0 SAY CHR(18)
      @ 3,0 SAY "Ain Zaghouan Km11 Rte La Marsa TUNIS"
      @ 4,0 SAY "TEL:(01) 344 947"
      @ 5,38 SAY "Doit Mr :"
      @ 5,49 SAY WCLIE
      @ 6,38 SAY "Adresse :"
      @ 6,49 SAY WADRE
      @ 7,38 SAY "Tel :"
      @ 7,45 SAY WNTEL
      @ 9,0 SAY CHR(14)
      @ 9,12 SAY "AVOIR  N :"
      @ 9,24 SAY GNAV
      @ 11,0 SAY CHR(18)
      @ 11,1 SAY "_______________________________________________________"
      @ 11,56 SAY "_______________________"
      @ 12,0 SAY "|                                       |"
      @ 12,79 SAY "|"
      @ 13,0 SAY "|     TUNIS LE   :"
      @ 13,21 SAY DATE()
      @ 13,40 SAY "| CODE CLIENT  :"
      @ 13,58 SAY WCODA
      @ 13,79 SAY "|"
      @ 14,0 SAY "|_______________________________________|______________"
      @ 14,55 SAY "________________________|"
      @ 15,0 SAY "|         |                                     |"
      @ 15,55 SAY "|          |            |"
      @ 16,0 SAY "|REFERENCE|          DESIGNATION                | QTE"
      @ 16,55 SAY "|PRIX UNIT |  MONTANT   |"
      @ 17,0 SAY "|_________|_____________________________________|______"
      @ 17,55 SAY "|__________|____________|"
      L=18
      SELECT 1
      ZA='A'
      QGNAV=SPACE(7)
      QGNAV=SUBSTR(GNAV,1,6)+SUBSTR(ZA,1,1)
      SEEK QGNAV
      STORE .T. TO BOUB
      DO WHILE BOUB
         NUCOD=SPACE(7)
         NUCOD=SUBSTR(NUMRA,1,6)+SUBSTR(CODO,1,1)
         IF EOF()
            STORE .F. TO BOUB
            EXIT
         ENDIF
         IF NUCOD<>QGNAV
            STORE .F. TO BOUB
            EXIT
         ENDIF
         WREFA=SPACE(6)
         WQTEA=0
         WPRUA=0.000
         WMNT=0.000
         WREFA=REFA
         WQTEA=QTEA
         WPRUA=PRUA
         WMNT=WPRUA*WQTEA
         SELECT 4
         SEEK WREFA
         WDESIG=DESIG
         @ L,0 SAY "|"
         @L,1 SAY WREFA
         @ L,10 SAY "|"
         @L,11 SAY WDESIG
         @ L,48 SAY "|"
         @L,49 SAY WQTEA PICTURE '@Z 999999'
         @ L,55 SAY "|"
         @L,56 SAY WPRUA PICTURE '@Z 99999.999'
         @ L,66 SAY "|"
         @L,67 SAY WMNT PICTURE '@Z 99999999.999'
         @ L,79 SAY "|"
         SELECT 1
         L=L+1
         SKIP
         LOOP
      ENDDO
         @ L,0 SAY "|"
         @ L,10 SAY "|"
         @ L,48 SAY "|"
         @ L,55 SAY "|"
         @ L,66 SAY "|"
         @ L,79 SAY "|"
	L = L + 1
         @ L,0 SAY "|"
         @ L,10 SAY "|"
         @ L,48 SAY "|"
         @ L,55 SAY "|"
         @ L,66 SAY "|"
         @ L,79 SAY "|"
	L = L + 1
         @ L,0 SAY "|"
         @ L,10 SAY "|"
         @ L,48 SAY "|"
         @ L,55 SAY "|"
         @ L,66 SAY "|"
         @ L,79 SAY "|"
	L = L + 1
         @ L,0 SAY "|"
         @ L,10 SAY "|"
         @ L,48 SAY "|"
         @ L,55 SAY "|"
         @ L,66 SAY "|"
         @ L,79 SAY "|"
	L = L + 1
      @ L,0 SAY "|_________|_____________________________________|______"
      @ L,55 SAY "|__________|____________|"
      L=L+1
      @ L,0 SAY "|"
      @ L,3 SAY 'Escompte : '
      @ L,15 say WESCA PICTURE '@Z 99.99'
      @ L,20 SAY '%'
      @ L,24 SAY ' Remise : '
      @ L,35 SAY WREMA PICTURE '@Z 99.99'
      @ L,40 SAY '%'
      @ L,44 SAY "Montant de l'avoire :"
      @ L,66 SAY WMNTA PICTURE '@Z 99999999.999'
      @ L,79 SAY "|"
      L=L+1
      @ L,0 SAY "|______________________________________________________"
      @ L,55 SAY "________________________|"
      @ L,0 SAY '    '
      IF TB='B'
         STORE .F. TO BOUCLE
         EXIT
      ELSE
         LOOP
      ENDIF
   ENDDO
   set print off
   set device to screen
   LOOP
   ENDDO
*

