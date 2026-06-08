     RESTORE FROM comp ADDITIVE
   IF MCODE2=DATE()
     RETURN
   ENDIF      
   set procedure to bqfich
   USE DUCOMP1
   do effac
   USE DUCOMP2
   do effac
   USE DUCOMP3
   do effac
   USE DUCOMP5
   do effac
   USE DUCOMP6
   do effac
   USE DUCOMP7
   do effac
   MCODE2=DATE()
   SAVE TO comp ALL LIKE MCODE2
     RETURN
