ECHO off
CLS
IF "%1==" GOTO nodir
goto END
:nodir
Echo La syntaxe est 
Echo    BACKDBF d: 
Echo o— d: est la d‚signation du lecteur suivi de ":"
:end
