
use msfmvt 
goto 1700
lcode='E'
do while .not. eof()
if lg<>0
repl codp with lcode
endif
skip
enddo
close data
