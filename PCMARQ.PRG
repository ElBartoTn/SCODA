** D‚sindentation du programme effectu‚e le  1/ 1/1980
set talk off
set scor off
*USE MSFMAR INDEX MSMARQ
CLEAR
NOMST='S.T.P.C.M  Sfax'
k=0
ZZ=0
@0,0 TO 24,78 DOUBLE
LCOD=" "
        S=0
*        SET COLO TO /W
   @1,18 TO 3,57
@ 2,23 SAY "TENU  DES  MARQUES  ARTICLES"
        SET COLO TO W
set colo to gr/r
        @1,3 SAY nomst
        @1,58 SAY "Gestion des Marques"
set colo to w
@4,0 SAY CHR(204)+ REPLICATE(CHR(205),77)+ CHR(185)
@6,0 SAY CHR(204)+ REPLICATE(CHR(205),77)+ CHR(185)
@22,10 GET LCOD
READ