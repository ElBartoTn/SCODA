use msfmvt 
mmp = 89
do while .not. eof()
repl aa with mmp
skip
enddo
close data
