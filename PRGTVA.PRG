SET TALK OFF
USE MSFART INDEX MSFART
ltva = 1
DO WHILE .NOT. EOF()
 repl ctva with ltva
 skip
enddo
return
