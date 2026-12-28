/* rexx */

Parse Source Src.Env Src.Mode Src.Exec

ProgramName = substr(Src.Exec,lastpos('\',Src.Exec)+1)
PathName = substr(Src.Exec,1,lastpos('\',Src.Exec)-1)

pm = .WindowsProgramManager~new

if pm~InitCode \= 0 then exit

pm~AddGroup("AOM Remote Services")
pm~ShowGroup("AOM Remote Services")

pm~AddShortCut( "AOM Remote Services Shell", "rexx.exe",,,PathName"\Scripts",   "CMD.rex" )

pm~AddShortCut( "AF/Operator P2P", "rexx.exe",,,PathName"\SMSTP",   "AFP2P.rex", ,"MINIMIZED" )
pm~AddShortCut( "SM(S)TP Server",  "rexx.exe",,,PathName"\SMSTP",   "SMSTPd.rex", ,"MINIMIZED" )
pm~AddShortCut( "SNPP Server",     "rexx.exe",,,PathName"\SMSTP",   "SNPPd.rex", ,"MINIMIZED" )
pm~AddShortCut( "SMS Server",      "rexx.exe",,,PathName"\SMSTP",   "SMSRV.rex COM1", ,"MINIMIZED" )
pm~AddShortCut( "SM(S)TP Server",  "rexx.exe",,,PathName"\SMSTP",   "SMSTPd.rex", ,"MINIMIZED" )

pm~AddShortCut( "HMC Console",     "rexx.exe",,,PathName"\HMC",     "HWMCCONS.rex 10.1.194.12 AOMRS2" )

pm~AddShortCut( "RXQ_CPCA_PRODA",  "rexx.exe",,,PathName"\Scripts", "QueryQueue.rex RXQ_CPCA_PRODA" )
pm~AddShortCut( "RXQ_CPCA_TESTA",  "rexx.exe",,,PathName"\Scripts", "QueryQueue.rex RXQ_CPCA_TESTA" )
pm~AddShortCut( "RXQ_CPCA_R3A",    "rexx.exe",,,PathName"\Scripts", "QueryQueue.rex RXQ_CPCA_R3A" )

pm~AddShortCut( "RXQ_CPCB_PRODB",  "rexx.exe",,,PathName"\Scripts", "QueryQueue.rex RXQ_CPCB_PRODB" )
pm~AddShortCut( "RXQ_CPCB_TESTB",  "rexx.exe",,,PathName"\Scripts", "QueryQueue.rex RXQ_CPCB_TESTB" )
pm~AddShortCut( "RXQ_CPCB_R3B",    "rexx.exe",,,PathName"\Scripts", "QueryQueue.rex RXQ_CPCB_R3B" )

pm~deinstall

::requires "winsystm.cls"

/*
'START "AOM Remote Services" /MIN'
'START "AOM Shell"           /MIN       /D'PathName'\Scripts   rexx CMD.rex'

'START "RXQ_CPCA_PRODA"           /HIGH /D'PathName'\Scripts   rexx QueryQueue.rex RXQ_CPCA_PRODA'
'START "RXQ_CPCA_TESTA"           /HIGH /D'PathName'\Scripts   rexx QueryQueue.rex RXQ_CPCA_TESTA'
'START "RXQ_CPCA_R3A"             /HIGH /D'PathName'\Scripts   rexx QueryQueue.rex RXQ_CPCA_R3A'
'START "RXQ_CPCB_PRODB"           /HIGH /D'PathName'\Scripts   rexx QueryQueue.rex RXQ_CPCB_PRODB'
'START "RXQ_CPCB_TESTB"           /HIGH /D'PathName'\Scripts   rexx QueryQueue.rex RXQ_CPCB_TESTB'
'START "RXQ_CPCB_R3B"             /HIGH /D'PathName'\Scripts   rexx QueryQueue.rex RXQ_CPCB_R3B'

'START "AF/Operator P2P"     /MIN /HIGH /D'PathName'\SMSTP     rexx AFP2P.rex'
'START "SM(S)TP Server"      /MIN /HIGH /D'PathName'\SMSTP     rexx SMSTPd.rex'
'START "SNPP Server"         /MIN /HIGH /D'PathName'\SMSTP     rexx SNPPd.rex'
'START "SMS Server"          /MIN /HIGH /D'PathName'\SMSTP     rexx SMSRV.rex COM1'

'START "AOMRS HWMCCONS"           /HIGH /D'PathName'\HMC       rexx HWMCCONS.rex 10.1.194.12 AOMRS2'
*/