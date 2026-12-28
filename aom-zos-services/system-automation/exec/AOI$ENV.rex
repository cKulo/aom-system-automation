/* Rexx */                                                              00010000
/*%Copyright Copyright (c)  2005.  Christian Kulovits  */               00011000
/*%Copyright All Rights Reserved.  */                                   00012000
/*%Copyright Version 01.04  2005.02.22   10:48:54.880312 */             00013004
                                                                        00014000
Parse Source Src.Env Src.Mode Src.Exec,                                 00015000
             Src.Dd Src.Dsn Src.Cmd Src.Hostcmd,                        00016000
             Src.Asidname Src.Token                                     00017000
                                                                        00018000
Parse Arg argHostName argPort                                           00019001
                                                                        00020000
Address SYSCALL                                                         00030000
                                                                        00040000
Address ISPEXEC "VGET ZSCREEN"                                          00050003
                                                                        00050103
Socket. = ''                                                            00051001
Socket.LinkId = "AOI2AOM"                                               00052001
Socket.ClientId = sysvar("SYSUID")ZSCREEN                               00053003
                                                                        00080000
If Socket.SocketId = '' Then Do                                         00091001
   LASTCC = SockInit()                                                  00092001
   If LASTCC = 0 Then Do                                                00093001
      LASTCC = SockConnect(argHostName, argPort, 3 20)                  00094001
      If LASTCC = 0 Then Do                                             00095001
         LASTCC = SockSendId()                                          00096001
         If LASTCC = 0 Then LASTCC = SockReceiveId()                    00097001
         End                                                            00098001
      End                                                               00099001
   If LASTCC = 0 Then Call DisplayAppls                                 00099101
                                                                        00099401
   If Socket.SocketId >< '' Then Do                                     00099501
      Call SockSendRequest "DISCONNECT"                                 00099601
      Call SockDisconnect                                               00099701
      Call SockTerminate                                                00099801
      End                                                               00099901
   End                                                                  00100001
                                                                        00150000
Return                                                                  00175000
                                                                        00176000
                                                                        00177000
CreateTable:                                                            00178000
                                                                        00179000
   Address ISPEXEC "TBCREATE TEMP NOWRITE REPLACE",                     00180000
                      "KEYS(LNAME)",                                    00190002
                      "NAMES(LCMD, LID, LTYPE, LDATA, LINTV, LTERM,",   00200002
                            "LUSER, LPASS, LRESP, LSIZE, LTRACE,",      00201004
                            "LDIAG, LDLM, LERRET)"                      00202004
   Address ISPEXEC "TBSORT   TEMP FIELDS(LNAME)"                        00210002
   Return                                                               00220000
                                                                        00230000
                                                                        00240000
AddAppls:                                                               00400000
                                                                        00410000
   parse arg Mask, Opts, Pool                                           00420000
                                                                        00430000
   Call SockSendRequest "SHARVLST . RSVS(AOM.ENV.*)",                   00460003
                        "PATTERN LIMIT(0) POOL(SYSTEM)"                 00461002
   Call SockReceiveData                                                 00470000
   Parse Var RESULT LASTCC Packet                                       00470101
   If LASTCC = 0 Then Do                                                00470301
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   00471001
      Parse Var Data dlm 2 Lines (dlm) Data                             00472001
                                                                        00473001
      AOM.ENV.1 = "AFGATE"                                              00473304
      AOM.ENV.2 = "OMCICS"                                              00473404
      AOM.ENV.3 = "OMDB2"                                               00473504
      AOM.ENV.4 = "OMIMS"                                               00473604
      AOM.ENV.5 = "OMMVS"                                               00473704
      AOM.ENV.6 = "OMVIEW"                                              00473804
      a = 6                                                             00473904
      Do While length(Data) > 0                                         00474001
         Parse Var Data lLine (dlm) VNAME VVALUE (dlm) Data             00475001
         Parse Var VNAME 'AOM.ENV.' ApplName '.' VNSUFF                 00476001
         If VNSUFF = 'APPLID' Then Do                                   00477001
            If wordpos(ApplName,,                                       00477104
                      "AFGATE OMCICS OMDB2 OMIMS OMMVS OMVIEW") = 0,    00477204
            Then Do                                                     00477304
               a = a + 1                                                00478004
               AOM.ENV.a = ApplName                                     00478104
               End                                                      00478204
            End                                                         00478304
         void = value(VNAME, VVALUE)                                    00478404
         End                                                            00479001
      AOM.ENV.0 = a                                                     00479101
                                                                        00479202
      Call CreateTable                                                  00479401
                                                                        00479502
      Do a = 1 to AOM.ENV.0                                             00479701
         LCMD = ''                                                      00479801
         LNAME = AOM.ENV.a                                              00479902
         If LNAME = "AFGATE",                                           00480004
          ! LNAME = "OMCICS",                                           00480104
          ! LNAME = "OMDB2",                                            00480204
          ! LNAME = "OMIMS",                                            00480304
          ! LNAME = "OMMVS",                                            00480404
          ! LNAME = "OMVIEW" Then LTYPE = LNAME                         00480504
         Else Do                                                        00480604
            LID   = value("AOM.ENV."LNAME".APPLID")                     00483604
            LTYPE = value("AOM.ENV."LNAME".TYPE")                       00483704
            End                                                         00483804
                                                                        00483904
         Select                                                         00484004
            When LTYPE = "AFGATE" Then Do                               00484104
               LID = set(LNAME, "APPLID", "OVIAO")                      00484204
               LDIAG = set(LNAME, "DIAGNOSELEVEL", "100")               00484404
               LDLM = set(LNAME, "DLM", d2c(255))                       00484504
               LERRET = set(LNAME, "RETURNONERROR", 0)                  00484604
               LRESP = ''                                               00485004
               End                                                      00485104
            When LNAME = "OMCICS" Then Do                               00485204
               LID = set(LNAME, "APPLID", LNAME)                        00485304
               LINTV = set(LNAME, "INTERVAL", "")                       00485504
               End                                                      00485704
            When LNAME = "OMDB2" Then Do                                00485804
               LID = set(LNAME, "APPLID", LNAME)                        00485904
               End                                                      00486004
            When LNAME = "OMIMS" Then Do                                00486104
               LID = set(LNAME, "APPLID", LNAME)                        00486204
               End                                                      00486304
            When LNAME = "OMMVS" Then Do                                00486404
               LID = set(LNAME, "APPLID", LNAME)                        00486504
               End                                                      00486604
            When LNAME = "OMVIEW" Then Do                               00486704
               LID = set(LNAME, "APPLID", LNAME)                        00486804
               LRESP = set(LNAME, "RESPTIME", 0)                        00486904
               End                                                      00487004
            Otherwise                                                   00487104
            End                                                         00487204
                                                                        00487304
         LDATA = set(LNAME, "USERDATA", "")                             00487404
         LUSER = set(LNAME, "USERID", "")                               00487504
         LPASS = set(LNAME, "PASSWORD", "")                             00487604
         LTERM = set(LNAME, "TERMINAL", "")                             00487704
         LSIZE = set(LNAME, "SCREENSIZE", 2)                            00487804
         LTRACE = set(LNAME, "TRACE", "")                               00487904
                                                                        00488004
         Address ISPEXEC "TBADD TEMP ORDER"                             00488104
         End                                                            00488204
      End                                                               00489004
                                                                        00490000
   Return                                                               00510000
                                                                        00520000
                                                                        00530000
Set: Procedure expose AOM.ENV.                                          00540004
                                                                        00541004
   Parse arg argName, argSuffix, argDefault                             00550004
   If symbol("AOM.ENV."argName"."argSuffix) = "VAR",                    00560004
   Then Return value("AOM.ENV."argName"."argSuffix)                     00570004
   Else Return argDefault                                               00580004
                                                                        00590004
                                                                        00600004
DisplayAppls:                                                           00677000
                                                                        00678000
/* Trace 'I'*/                                                          00678101
                                                                        00678201
   TDTOP = 0                                                            00680000
   CUR = "ZCMD"                                                         00681000
   CSRROW = 0                                                           00682000
   OCMD = ""                                                            00683000
   Call AddAppls                                                        00683900
                                                                        00684000
   Address ISPEXEC "CONTROL DISPLAY SAVE"                               00684100
                                                                        00685000
   TDRC = 0                                                             00686000
   Do Until TDRC >= 8                                                   00687000
/*    Address ISPEXEC "CONTROL ERRORS Return"*/                         00688000
      TBPANEL = ''                                                      00689000
      If TDRC < 4 Then Do                                               00690000
         Address ISPEXEC "TBTOP TEMP"                                   00700000
         Address ISPEXEC "TBSKIP TEMP NUMBER("TDTOP")"                  00710000
         TBPANEL = "PANEL(AOIENV)"                                      00730000
         End                                                            00740000
      Address ISPEXEC "TBDISPL TEMP" TBPANEL,                           00750000
                              "CURSOR("CUR")" ,                         00760000
                              "CSRROW("CSRROW")" ,                      00770000
                              "ROWID(CSRROW)" ,                         00780000
                              "AUTOSEL(NO)"                             00790000
      TDRC = RC                                                         00800000
      Address ISPEXEC "CONTROL ERRORS CANCEL"                           00810000
                                                                        00820000
      If TDRC > 8 Then Do                                               00830000
         Say "ISPEXEC TBDISPL failed, RC="TDRC                          00840000
         Leave                                                          00850000
         End                                                            00860000
                                                                        00870000
      TDTOP = ZTDTOP                                                    00880000
      TDSELS = ZTDSELS                                                  00890000
                                                                        00900000
      Parse Upper Var ZCMD PCMD .                                       00910000
      Select                                                            00920000
         When PCMD = '' Then Nop                                        00930000
         When PCMD = 'BROWSE' Then Call BrowseVars                      00940000
         When PCMD = 'EDIT' Then Call BrowseVars                        00950000
         When PCMD = 'ADD' Then Call AddVar                             00960000
         When PCMD = 'REFRESH' Then Do                                  00970000
            Call AddAppls                                               00980000
            ZCMD =                                                      00990000
            TDRC = 2                                                    01000000
            End                                                         01010000
         Otherwise                                                      01020000
         ZERRHM = "AOIH"                                                01030000
         ZERRALRM = "YES"                                               01040000
         ZERRSM = "Invalid command"                                     01050000
         ZERRLM = PCMD "is not a valid primary command"                 01060000
         CUR = "ZCMD"                                                   01070000
         Address ISPEXEC "SETMSG MSG(AOI000)"                           01080000
         TDRC = 2                                                       01090000
         End                                                            01100000
                                                                        01110000
      If TDRC = 0 ! (TDRC <> 8 & TDSELS = 0) Then Do                    01120000
         End                                                            01230000
                                                                        01240000
      If TDRC = 4 ! TDSELS > 0 Then Do                                  01250000
         CUR = "LCMD"                                                   01260000
         If LCMD = "=" Then LCMD = OCMD                                 01270000
                       Else OCMD = LCMD                                 01280000
         Select                                                         01290000
            When LCMD = "A" Then Do                                     01300000
               TDRC = 0                                                 01310000
               Call AddAppl                                             01320002
               End                                                      01330000
            When LCMD = "B" Then Do                                     01340000
               TDRC = 0                                                 01350000
               Call BrowseAppl                                          01351002
               End                                                      01410000
            When LCMD = "C" Then Do                                     01420002
               Call CopyAppl                                            01430002
               End                                                      01440000
            When LCMD = "D" Then Do                                     01441002
               Call DeleteAppl                                          01442002
               End                                                      01443002
            When LCMD = "M" Then Do                                     01450002
               TDRC = 0                                                 01460000
               Call ModifyVar                                           01490002
               End                                                      01510000
            Otherwise                                                   01520000
            End                                                         01530000
         End                                                            01540000
                                                                        01550000
      If TDRC = 8 Then Do                                               01560000
         Address ISPEXEC "TBEND TEMP"                                   01570000
         End                                                            01580000
      End                                                               01590000
                                                                        01600000
   Address ISPEXEC "CONTROL DISPLAY RESTORE"                            01610000
   Return                                                               01620000
                                                                        01630000
                                                                        01640000
SetMessage: Procedure                                                   01790000
                                                                        01790100
   Parse Arg Data, Help, Alarm                                          01790200
                                                                        01790300
   If Arg(2, 'Omitted') then Help = "AOIH"                              01790400
   If Arg(3, 'Omitted') then Alarm = "YES"                              01790500
                                                                        01790600
   ZERRHM = Help                                                        01790700
   ZERRALRM = Alarm                                                     01790800
                                                                        01790900
   Parse Var Data dlm 2 Lines (dlm),                                    01791000
                          lSM (dlm) ZERRSM (dlm),                       01791100
                          lLM (dlm) ZERRLM (dlm)                        01791200
   Address ISPEXEC "SETMSG MSG(AOI000)"                                 01791300
   CUR = "ZCMD"                                                         01791400
                                                                        01791500
   Return                                                               01791600
                                                                        01791700
                                                                        01791800
AddVar:                                                                 01791900
                                                                        01792000
   Call LMinit 32756                                                    01792100
   Call LMedit                                                          01792200
   Call LMreopen                                                        01792300
   VarName = LMget()                                                    01792400
   VarValue = LMget()                                                   01792500
   If VarName >< '' Then Do                                             01792600
      Call LMfree                                                       01792700
      Call SendRequest "SHARVPUT . "d2c(length(XPOOL),2)!!XPOOL!!,      01792800
                                    d2c(length(VarName),2)!!VarName !!, 01792900
                                    d2c(length(VarValue),2)!!VarValue   01793000
      Call ReceiveData                                                  01794000
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   01794101
      Call SetMessage Data                                              01794200
      End                                                               01794300
   Else Do                                                              01794400
      ZERRHM = "AOIH"                                                   01794500
      ZERRALRM = "YES"                                                  01794600
      ZERRSM = "Not added"                                              01794700
      ZERRLM = "No VarName defined"                                     01794800
      CUR = "ZCMD"                                                      01794900
      Address ISPEXEC "SETMSG MSG(AOI000)"                              01795000
      End                                                               01795100
                                                                        01795200
   Return                                                               01795300
                                                                        01795400
                                                                        01795500
BrowseAppl:                                                             01795602
   Address ISPEXEC "ADDPOP"                                             01796202
   Address ISPEXEC "DISPLAY PANEL(AOIENVD)"                             01796302
   Return                                                               01796602
                                                                        01796702
                                                                        01796802
CopyVars:                                                               01796902
   Address ISPEXEC "TBTOP TEMP"                                         01797002
   Call LMinit 32756                                                    01797102
   Address ISPEXEC "TBSKIP TEMP"                                        01797202
   Do While RC = 0                                                      01797302
      Call LMput KEY'='LINE                                             01797402
      Address ISPEXEC "TBSKIP TEMP"                                     01797502
      End                                                               01797602
   Call LMedit                                                          01797702
   Call LMfree                                                          01797802
   Return                                                               01797902
                                                                        01798002
                                                                        01798102
DeleteVar:                                                              01798202
                                                                        01798302
   VarName = KEY                                                        01798402
   Address ISPEXEC "TBDELETE TEMP"                                      01798502
   Call SendRequest "SHARVDEL . "d2c(length(XPOOL),2) !! XPOOL !! ,     01798602
                                 d2c(length(VarName),2) !! VarName      01798702
   Call ReceiveData                                                     01798802
                                                                        01798902
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data      01799002
                                                                        01799102
   Call SetMessage Data                                                 01799202
   Return                                                               01799302
                                                                        01799402
                                                                        01799502
ModifyVar:                                                              01799602
                                                                        01799702
   VarName = KEY                                                        01799802
   OldValue = LINE                                                      01799902
   Call LMreopen                                                        01800002
   NewValue = LMget()                                                   01800102
   Call LMfree                                                          01800202
   Call SendRequest "SHARVUPD . "d2c(length(XPOOL),2) !! XPOOL !! ,     01800302
                                 d2c(length(VarName),2) !! VarName !!,  01800402
                                 d2c(length(OldValue),2) !! OldValue !!,01800502
                                 d2c(length(NewValue),2) !! NewValue    01800602
   Call ReceiveData                                                     01800702
                                                                        01800802
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data      01800902
   Call SetMessage Data                                                 01801002
                                                                        01801102
   Return                                                               01801202
                                                                        01801302
                                                                        01802002
LMinit: Procedure expose AOICTL AOICTLID                                04620000
                                                                        04630000
   Parse Arg LRECL                                                      04640000
                                                                        04650000
   Address ISPEXEC "VGET (ZSCREEN)"                                     04660000
   AOICTL = "AOICTL" !! ZSCREEN                                         04670000
   Address TSO "ALLOC FILE("AOICTL") UNIT(SYSSQ) SP(1 1) TRACK",        04680000
                     "NEW DEL REUS",                                    04690000
                     "DSORG(PS) RECFM(V B)",                            04700000
                     "LRECL("LRECL") BLKSIZE(32760)"                    04710000
                                                                        04720000
   Address ISPEXEC "LMINIT DATAID(AOICTLID) DDNAME("AOICTL") ENQ(EXCLU)"04730000
   Address ISPEXEC "LMOPEN DATAID("AOICTLID") OPTION(OUTPUT)"           04740000
   Return                                                               04750000
                                                                        04760000
                                                                        04770000
LMput: Procedure expose AOICTLID                                        04780000
                                                                        04790000
   Parse Arg Line                                                       04800000
                                                                        04810000
   If length(Line) = 0 then Line = ' '                                  04820000
                                                                        04830000
   Address ISPEXEC "LMPUT DATAID("AOICTLID")",                          04840000
                   "MODE(INVAR)",                                       04850000
                   "DATALOC(LINE)",                                     04860000
                   "DATALEN("length(Line)")"                            04870000
                                                                        04880000
   Return                                                               04890000
                                                                        04900000
                                                                        04910000
LMreopen: Procedure expose AOICTLID                                     04920000
                                                                        04930000
   Address ISPEXEC "LMCLOSE DATAID("AOICTLID")"                         04940000
   Address ISPEXEC "LMOPEN DATAID("AOICTLID") OPTION(INPUT)"            04950000
   Return                                                               04960000
                                                                        04970000
                                                                        04980000
LMget: Procedure expose AOICTLID                                        04990000
                                                                        05000000
   Address ISPEXEC "LMGET DATAID("AOICTLID")",                          05010000
                   "MODE(INVAR)",                                       05020000
                   "DATALOC(LINE)",                                     05030000
                   "DATALEN(LLINE)",                                    05040000
                   "MAXLEN(32760)"                                      05050000
   If RC > 0 Then LINE = ''                                             05060000
   Return strip(LINE,'T')                                               05070000
                                                                        05080000
                                                                        05090000
LMedit: Procedure expose AOICTLID KEY                                   05100000
   Parse Arg PANEL, MACRO, PROFILE                                      05110000
                                                                        05120000
   If arg(1,'Exists') Then PANEL = "PANEL("PANEL")"                     05130000
   IF arg(2,'Exists') Then MACRO = "MACRO("MACRO")"                     05140000
   IF arg(3,'Exists') Then PROFILE = "PROFILE("PROFILE")"               05150000
                                                                        05160000
   Address ISPEXEC "LMCLOSE DATAID("AOICTLID")"                         05170000
   Address ISPEXEC "CONTROL DISPLAY SAVE"                               05180000
   TITLE = KEY                                                          05190000
   Address ISPEXEC "EDIT DATAID("AOICTLID") PRESERVE",                  05200000
                         PANEL MACRO PROFILE                            05210000
   EDRC = RC                                                            05211000
   Address ISPEXEC "CONTROL DISPLAY RESTORE"                            05212000
                                                                        05213000
   Return EDRC                                                          05214000
                                                                        05215000
                                                                        05216000
LMfree: Procedure expose AOICTL AOICTLID                                05217000
                                                                        05218000
   Address ISPEXEC "LMFREE DATAID("AOICTLID")"                          05219000
   Address TSO "FREE F("AOICTL")"                                       05220000
                                                                        05230000
   Return                                                               05240000
                                                                        05250000
/*%INCLUDE AO$SOCK  */                                                  05260000
                                                                        05270000
