ECHO off
CLS
IF "%1==" GOTO nodir
copy AUTOR.PRG %1
copy PROCS.PRG %1
copy COLOR.PRG %1
copy STC01.PRG %1
copy STC03.PRG %1
copy STC02.PRG %1
copy HELP1.PRG %1
copy MSW.PRG %1
copy EDTOTVA.PRG %1
copy TOTVA.PRG %1
copy MSCRAS.PRG %1
copy MSSUAS.PRG %1
copy MSCOAS.PRG %1
copy MSCRCL.PRG %1
copy MSSUCL.PRG %1
copy MSCOCL.PRG %1
copy MSCRFR.PRG %1
copy MSMOFR.PRG %1
copy MSSUFR.PRG %1
copy MSCOFR.PRG %1
copy MSCOAT.PRG %1
copy MSMVTS.PRG %1
copy MSMVTM.PRG %1
copy MSMVTC.PRG %1
copy BONLI.PRG %1
copy REEDF.PRG %1
copy PAYEM.PRG %1
copy AVOIR.PRG %1
copy EDIFIMP.PRG %1
copy CONRELE.PRG %1
copy RELEVE.PRG %1
copy EDBLCL.PRG %1
copy CTFIMP.PRG %1
copy CONFIMP.PRG %1
copy HELP3.PRG %1
copy EDMVTT.PRG %1
copy MSMVTT.PRG %1
copy MSEDST.PRG %1
copy MSEDSTM.PRG %1
copy MSMVA.PRG %1
copy MSMVJ.PRG %1
copy MSEDCL.PRG %1
copy MSEDFN.PRG %1
copy GCEDBA.PRG %1
copy MSCON1.PRG %1
copy GCEDF.PRG %1
copy GCCONF.PRG %1
copy MSCON3.PRG %1
copy HELP2.PRG %1
copy D:\SCODA\TREE.DOC     %1
copy D:\SCODA\FILELIST.DOC %1
copy D:\SCODA\PRCSUMRY.DOC %1
copy D:\SCODA\ERROR.DOC %1
goto END
:nodir
Echo La syntaxe est 
Echo    UPDATE d: 
Echo o— d: est la d‚signation du lecteur suivi de ":"
:end
