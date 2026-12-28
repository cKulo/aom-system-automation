/* Rexx */                                                              00010000
/*%Copyright Copyright (c)  2005.  Christian Kulovits  */               00011017
/*%Copyright All Rights Reserved.  */                                   00012017
/*%Copyright Version 01.20  2005.02.17   10:05:09.943041 */             00013020
                                                                        00020011
Parse Source Src.Env Src.Mode Src.Exec,                                 00021014
             Src.Dd Src.Dsn Src.Cmd Src.Hostcmd,                        00022007
             Src.Asidname Src.Token                                     00023007
                                                                        00025007
Parse Arg argHostName argPort                                           00030019
                                                                        00040000
Address SYSCALL                                                         00050000
                                                                        00060000
Address ISPEXEC "VGET ZSCREEN"                                          00061020
                                                                        00070000
Socket. = ''                                                            00071019
Socket.LinkId = "AOI2AOM"                                               00072019
Socket.ClientId = sysvar("SYSUID")ZSCREEN                               00073020
                                                                        00074019
If Socket.SocketId = '' Then Do                                         00075019
   LASTCC = SockInit()                                                  00076019
   If LASTCC = 0 Then Do                                                00077019
      LASTCC = SockConnect(argHostName, argPort, 3 20)                  00078019
      If LASTCC = 0 Then Do                                             00079019
         LASTCC = SockSendId()                                          00079119
         If LASTCC = 0 Then LASTCC = SockReceiveId()                    00079219
         End                                                            00079319
      End                                                               00079419
   If LASTCC = 0 Then Call DisplayVars                                  00079519
                                                                        00079619
   If Socket.SocketId >< '' Then Do                                     00079719
      Call SockSendRequest "DISCONNECT"                                 00079819
      Call SockDisconnect                                               00079919
      Call SockTerminate                                                00080019
      End                                                               00080119
   End                                                                  00080219
                                                                        00080319
Return                                                                  00080419
                                                                        00220000
                                                                        00230000
CreateTable:                                                            00240000
                                                                        00250000
   Address ISPEXEC "TBCREATE TEMP NOWRITE REPLACE",                     00260000
                      "KEYS(KEY)",                                      00270000
                      "NAMES(LCMD, CMD, LINE)"                          00280000
   Address ISPEXEC "TBSORT   TEMP FIELDS(KEY)"                          00290000
   Return                                                               00300000
                                                                        00310000
                                                                        00320000
AddVars:                                                                00510000
                                                                        00520000
   Parse arg Mask, Opts, Pool                                           00530019
                                                                        00540000
trace = trace('O')                                                      00541008
   Call CreateTable                                                     00550000
   Call SockSendRequest "SHARVLST . RSVS("Mask") "Opts" POOL("Pool")"   00560019
   Call SockReceiveData                                                 00570019
   Parse Var RESULT LASTCC Packet                                       00571019
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data      00583019
   Parse Var Data dlm 2 Lines (dlm) Data                                00584019
                                                                        00585019
   Do While length(Data) > 0                                            00586019
      Parse Var Data lLine (dlm) KEY LINE  (dlm) Data                   00587019
      LCMD = ''                                                         00588019
      CMD = ''                                                          00589019
      Address ISPEXEC "TBADD TEMP ORDER"                                00589119
      End                                                               00589219
                                                                        00589319
trace = trace(trace)                                                    00591008
   Return                                                               00600000
                                                                        00610000
                                                                        00620000
DisplayVars:                                                            00683200
                                                                        00683308
/*Trace 'I'*/                                                           00683408
   TDTOP = 0                                                            00683500
   CUR = "ZCMD"                                                         00683600
   CSRROW = 0                                                           00683710
   ONAME =                                                              00683800
   XNAME =                                                              00683900
   OOPTS =                                                              00684000
   XOPTS =                                                              00684100
   OPOOL = "SYSTEM"                                                     00685000
   XPOOL = "SYSTEM"                                                     00686000
   OCMD =                                                               00687000
/* If ONAME <> XNAME Then Call AddVars XNAME, XOPTS, XPOOL*/            00688000
   Call CreateTable                                                     00689000
                                                                        00690000
   Address ISPEXEC "CONTROL DISPLAY SAVE"                               00691011
                                                                        00692011
   TDRC = 0                                                             00700000
   Do Until TDRC >= 8                                                   00710000
/*    Address ISPEXEC "CONTROL ERRORS Return"*/                         00720013
      TBPANEL = ''                                                      00721010
      If TDRC < 4 Then Do                                               00730010
         Address ISPEXEC "TBTOP TEMP"                                   00740000
         Address ISPEXEC "TBSKIP TEMP NUMBER("TDTOP")"                  00750008
/*       TBPANEL = "PANEL(AOI$RSVS)" */                                 00751017
         TBPANEL = "PANEL(AOIRSVS)"                                     00752017
         End                                                            00820000
      Address ISPEXEC "TBDISPL TEMP" TBPANEL,                           00830010
                              "CURSOR("CUR")" ,                         00831010
                              "CSRROW("CSRROW")" ,                      00832010
                              "ROWID(CSRROW)" ,                         00833010
                              "AUTOSEL(NO)"                             00870010
      TDRC = RC                                                         00880000
      Address ISPEXEC "CONTROL ERRORS CANCEL"                           00890000
                                                                        00900000
      If TDRC > 8 Then Do                                               00901007
         Say "ISPEXEC TBDISPL failed, RC="TDRC                          00902007
         Leave                                                          00903007
         End                                                            00904007
                                                                        00905007
      TDTOP = ZTDTOP                                                    00910000
      TDSELS = ZTDSELS                                                  00920000
                                                                        00930006
      Parse Upper Var ZCMD PCMD .                                       00950015
      Select                                                            00970006
         When PCMD = '' Then Nop                                        01272007
         When PCMD = 'BROWSE' Then Call BrowseVars                      01272115
         When PCMD = 'EDIT' Then Call BrowseVars                        01272215
         When PCMD = 'ADD' Then Call AddVar                             01272315
         When PCMD = 'REFRESH' Then Do                                  01272415
            Call AddVars ONAME, OOPTS, OPOOL                            01273010
            ZCMD =                                                      01279408
            TDRC = 2                                                    01279610
            End                                                         01279806
         Otherwise                                                      01280006
         ZERRHM = "AOIH"                                                01281010
         ZERRALRM = "YES"                                               01290006
         ZERRSM = "Invalid command"                                     01300006
         ZERRLM = PCMD "is not a valid primary command"                 01310006
         CUR = "ZCMD"                                                   01320010
         Address ISPEXEC "SETMSG MSG(AOI000)"                           01330012
         TDRC = 2                                                       01340006
         End                                                            01360000
                                                                        01370000
      If TDRC = 0 ! (TDRC <> 8 & TDSELS = 0) Then Do                    01390000
         If ONAME <> XNAME,                                             01400000
          ! OOPTS <> XOPTS,                                             01410000
          ! OPOOL <> XPOOL Then Do                                      01420000
            If pos('*',XNAME) > 0,                                      01421010
             & pos('PATTERN', XOPTS) = 0 Then XOPTS = XOPTS 'PATTERN'   01422010
            Call AddVars XNAME, XOPTS, XPOOL                            01430000
            ONAME = XNAME                                               01440000
            OOPTS = XOPTS                                               01451006
            OPOOL = XPOOL                                               01452006
            End                                                         01460000
         End                                                            01470000
                                                                        01480000
      If TDRC = 4 ! TDSELS > 0 Then Do                                  01490000
         CUR = "LCMD"                                                   01500010
         If LCMD = "=" Then LCMD = OCMD                                 01520000
                       Else OCMD = LCMD                                 01530000
         Select                                                         01540000
            When LCMD = "A" Then Do                                     01550010
               TDRC = 0                                                 01550110
               Call AddVar                                              01550210
               End                                                      01550310
            When LCMD = "B" Then Do                                     01550410
               TDRC = 0                                                 01550510
               Call LMinit 32756                                        01550610
               Call LMput KEY                                           01550710
               Call LMput LINE                                          01550810
               Call LMedit                                              01550910
               Call LMfree                                              01551010
               End                                                      01551110
            When LCMD = "D" Then Do                                     01551210
               Call DeleteVar                                           01551310
               End                                                      01552010
            When LCMD = "E" Then Do                                     01560010
               TDRC = 0                                                 01561010
               Call LMinit 32756                                        01570008
               Call LMput LINE                                          01610004
               If LMedit() = 0 Then Call UpdateVar                      01631008
               Else Call LMfree                                         01640004
               End                                                      01650000
            Otherwise                                                   01660000
            End                                                         01670000
         End                                                            01680000
                                                                        01690000
      If TDRC = 8 Then Do                                               01700000
         Address ISPEXEC "TBEND TEMP"                                   01710000
         End                                                            01720000
      End                                                               01730000
                                                                        01740000
   Address ISPEXEC "CONTROL DISPLAY RESTORE"                            01750000
   Return                                                               01760000
                                                                        01770000
                                                                        01780000
DeleteVar:                                                              01781010
                                                                        01782004
   VarName = KEY                                                        01783004
   Address ISPEXEC "TBDELETE TEMP"                                      01784010
   Call SockSendRequest "SHARVDEL . "d2c(length(XPOOL),2) !! XPOOL !! , 01787019
                                     d2c(length(VarName),2) !! VarName  01788019
   Call SockReceiveData                                                 01789219
   Parse Var RESULT LASTCC Packet                                       01789419
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data      01789519
                                                                        01789604
   Call SetMessage Data                                                 01789710
   Return                                                               01789810
                                                                        01789910
                                                                        01790010
SetMessage: Procedure                                                   01790110
                                                                        01790210
   Parse Arg Data, Help, Alarm                                          01790310
                                                                        01790410
   If Arg(2, 'Omitted') then Help = "AOIH"                              01790510
   If Arg(3, 'Omitted') then Alarm = "YES"                              01790610
                                                                        01790710
   ZERRHM = Help                                                        01790810
   ZERRALRM = Alarm                                                     01790910
                                                                        01791010
   Parse Var Data dlm 2 Lines (dlm),                                    01791110
                          lSM (dlm) ZERRSM (dlm),                       01791310
                          lLM (dlm) ZERRLM (dlm)                        01791410
   Address ISPEXEC "SETMSG MSG(AOI000)"                                 01791912
   CUR = "ZCMD"                                                         01792010
                                                                        01792110
   Return                                                               01792210
                                                                        01792310
                                                                        01792410
AddVar:                                                                 01792510
                                                                        01792610
   Call LMinit 32756                                                    01792710
   Call LMedit                                                          01792910
   Call LMreopen                                                        01793310
   VarName = LMget()                                                    01793410
   VarValue = LMget()                                                   01793510
   If VarName >< '' Then Do                                             01793610
      Call LMfree                                                       01793710
      Call SockSendRequest "SHARVPUT . "d2c(length(XPOOL),2)!!XPOOL!!,  01793819
                                    d2c(length(VarName),2)!!VarName !!, 01793910
                                    d2c(length(VarValue),2)!!VarValue   01794010
      Call SockReceiveData                                              01794119
      Parse Var RESULT LASTCC Packet                                    01794219
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   01794319
      Call SetMessage Data                                              01794410
      End                                                               01794510
   Else Do                                                              01794610
      ZERRHM = "AOIH"                                                   01794710
      ZERRALRM = "YES"                                                  01794810
      ZERRSM = "Not added"                                              01794910
      ZERRLM = "No VarName defined"                                     01795010
      CUR = "ZCMD"                                                      01795110
      Address ISPEXEC "SETMSG MSG(AOI000)"                              01795212
      End                                                               01795310
                                                                        01795410
   Return                                                               01795510
                                                                        01795610
                                                                        01795710
UpdateVar:                                                              01795810
                                                                        01795910
   VarName = KEY                                                        01796010
   OldValue = LINE                                                      01796110
   Call LMreopen                                                        01796210
   NewValue = LMget()                                                   01796310
   Call LMfree                                                          01796410
   Call SockSendRequest "SHARVUPD . "d2c(length(XPOOL),2) !! XPOOL !! , 01796519
                                 d2c(length(VarName),2) !! VarName !!,  01796610
                                 d2c(length(OldValue),2) !! OldValue !!,01796710
                                 d2c(length(NewValue),2) !! NewValue    01796810
   Call SockReceiveData                                                 01796919
   Parse Var RESULT LASTCC Packet                                       01797019
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data      01797119
   Call SetMessage Data                                                 01797210
                                                                        01797310
   Return                                                               01797410
                                                                        01797510
                                                                        01797610
BrowseVars:                                                             01797715
   Address ISPEXEC "TBTOP TEMP"                                         01798015
   Call LMinit 32756                                                    01798115
   Address ISPEXEC "TBSKIP TEMP"                                        01798215
   Do While RC = 0                                                      01798315
      Call LMput KEY'='LINE                                             01798415
      Address ISPEXEC "TBSKIP TEMP"                                     01798515
      End                                                               01798615
   Call LMedit                                                          01798715
   Call LMfree                                                          01798815
   Return                                                               01798915
                                                                        01799015
                                                                        01799115
LMinit: Procedure expose AOICTL AOICTLID                                04780004
                                                                        04790004
   Parse Arg LRECL                                                      04791004
                                                                        04792004
   Address ISPEXEC "VGET (ZSCREEN)"                                     04800004
   AOICTL = "AOICTL" !! ZSCREEN                                         04810009
   Address TSO "ALLOC FILE("AOICTL") UNIT(SYSSQ) SP(1 1) TRACK",        04820004
                     "NEW DEL REUS",                                    04821004
                     "DSORG(PS) RECFM(V B)",                            04830008
                     "LRECL("LRECL") BLKSIZE(32760)"                    04840008
                                                                        04850004
   Address ISPEXEC "LMINIT DATAID(AOICTLID) DDNAME("AOICTL") ENQ(EXCLU)"04860004
   Address ISPEXEC "LMOPEN DATAID("AOICTLID") OPTION(OUTPUT)"           04870004
   Return                                                               04880004
                                                                        04890004
                                                                        04891004
LMput: Procedure expose AOICTLID                                        04900004
                                                                        04910004
   Parse Arg Line                                                       04920004
                                                                        04930008
   If length(Line) = 0 then Line = ' '                                  04940016
                                                                        04950016
   Address ISPEXEC "LMPUT DATAID("AOICTLID")",                          05040004
                   "MODE(INVAR)",                                       05050004
                   "DATALOC(LINE)",                                     05060004
                   "DATALEN("length(Line)")"                            05070004
                                                                        05071008
   Return                                                               05080004
                                                                        05090004
                                                                        05100004
LMreopen: Procedure expose AOICTLID                                     05101010
                                                                        05102004
   Address ISPEXEC "LMCLOSE DATAID("AOICTLID")"                         05103004
   Address ISPEXEC "LMOPEN DATAID("AOICTLID") OPTION(INPUT)"            05103104
   Return                                                               05103210
                                                                        05103310
                                                                        05103410
LMget: Procedure expose AOICTLID                                        05103510
                                                                        05103610
   Address ISPEXEC "LMGET DATAID("AOICTLID")",                          05104004
                   "MODE(INVAR)",                                       05105004
                   "DATALOC(LINE)",                                     05106004
                   "DATALEN(LLINE)",                                    05107004
                   "MAXLEN(32760)"                                      05107108
   If RC > 0 Then LINE = ''                                             05107210
   Return strip(LINE,'T')                                               05108008
                                                                        05109004
                                                                        05109104
LMedit: Procedure expose AOICTLID KEY                                   05110010
   Parse Arg PANEL, MACRO, PROFILE                                      05111004
                                                                        05120004
   If arg(1,'Exists') Then PANEL = "PANEL("PANEL")"                     05130004
   IF arg(2,'Exists') Then MACRO = "MACRO("MACRO")"                     05150004
   IF arg(3,'Exists') Then PROFILE = "PROFILE("PROFILE")"               05160004
                                                                        05170004
   Address ISPEXEC "LMCLOSE DATAID("AOICTLID")"                         05190004
   Address ISPEXEC "CONTROL DISPLAY SAVE"                               05200004
   TITLE = KEY                                                          05201010
   Address ISPEXEC "EDIT DATAID("AOICTLID") PRESERVE",                  05210008
                         PANEL MACRO PROFILE                            05210108
   EDRC = RC                                                            05211004
   Address ISPEXEC "CONTROL DISPLAY RESTORE"                            05220004
                                                                        05221004
   Return EDRC                                                          05230004
                                                                        05240004
                                                                        05241004
LMfree: Procedure expose AOICTL AOICTLID                                05250004
                                                                        05260004
   Address ISPEXEC "LMFREE DATAID("AOICTLID")"                          05270004
   Address TSO "FREE F("AOICTL")"                                       05280004
                                                                        05281004
   Return                                                               05290004
                                                                        05291018
/*%INCLUDE AO$SOCK  */                                                  05300018
                                                                        05310018
