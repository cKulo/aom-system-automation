/* Rexx */                                                              00010000
                                                                        00020000
parse source Src.Env Src.Mode Src.Exec,                                 00021000
             Src.Dd Src.Dsn Src.Cmd Src.Hostcmd,                        00022000
             Src.Asidname Src.Token                                     00023000
                                                                        00024000
Parse Arg Socket.HostName Socket.Port                                   00025000
                                                                        00026000
Address SYSCALL                                                         00027000
                                                                        00028000
                                                                        00029000
Glb.$LinkId = "AOI2AOM"                                                 00030000
Glb.$ClientId = sysvar("SYSUID")                                        00040000
                                                                        00050000
                                                                        00060000
  Call Init                                                             00070000
  Call Connect                                                          00080000
                                                                        00090000
  Call SendId                                                           00100000
  Call ReceiveId                                                        00110000
                                                                        00120000
  Call DisplayMenu                                                      00130001
                                                                        00140000
  Call SendRequest "DISCONNECT"                                         00150000
  Call Disconnect                                                       00160000
  Call Terminate                                                        00170000
                                                                        00180000
Return                                                                  00190000
                                                                        00200000
                                                                        00210000
DisplayMenu:                                                            00211001
                                                                        00212001
   CUR = "ZCMD"                                                         00215001
   CSRROW = 0                                                           00216001
   Call CreateTable                                                     00219601
                                                                        00219701
/* Address ISPEXEC "CONTROL DISPLAY SAVE"*/                             00219802
   Address ISPEXEC "CONTROL ERRORS Return"                              00219901
   DRC = 0                                                              00220001
   Do Until DRC > 0                                                     00220101
      Address ISPEXEC "DISPLAY PANEL(AOINSRV)"                          00220704
      DRC = RC                                                          00220801
      IF DRC = 0 Then Do                                                00220901
         Select                                                         00221001
            When ZSEL = 'SERVICE' Then Call DisplayService              00221101
            When ZSEL = 'GROUP'   Then Call DisplayGroup                00221201
            When ZSEL = 'USER'    Then Call DisplayUser                 00221301
            When ZSEL = 'END'     Then DRC = 8                          00221401
            End                                                         00221501
         End                                                            00221601
      End                                                               00222001
   Call DropTable                                                       00223001
/* Address ISPEXEC "CONTROL DISPLAY RESTORE"*/                          00229102
   Return                                                               00229201
                                                                        00229301
                                                                        00229401
DisplayService:                                                         00229501
                                                                        00229601
/*Trace 'I'*/                                                           00229701
   TDTOP = 0                                                            00229801
   CUR = "ZCMD"                                                         00229901
   CSRROW = 0                                                           00230001
   Call AddService                                                      00230802
                                                                        00230902
/* Address ISPEXEC "CONTROL DISPLAY SAVE"*/                             00231002
                                                                        00231101
   TDRC = 0                                                             00231201
   Do Until TDRC >= 8                                                   00231301
/*    Address ISPEXEC "CONTROL ERRORS Return"*/                         00231405
      TBPANEL = ''                                                      00231501
      If TDRC < 4 Then Do                                               00231601
         Address ISPEXEC "TBTOP SERVICE"                                00231701
         Address ISPEXEC "TBSKIP SERVICE NUMBER("TDTOP")"               00231801
         TBPANEL = "PANEL(AOINS)"                                       00231904
         End                                                            00232001
      Address ISPEXEC "TBDISPL SERVICE" TBPANEL,                        00232101
                              "CURSOR("CUR")" ,                         00232201
                              "CSRROW("CSRROW")" ,                      00232301
                              "ROWID(CSRROW)" ,                         00232401
                              "AUTOSEL(NO)"                             00232501
      TDRC = RC                                                         00232601
      Address ISPEXEC "CONTROL ERRORS CANCEL"                           00232701
                                                                        00232801
      If TDRC > 8 Then Do                                               00232901
         Say "ISPEXEC TBDISPL failed, RC="TDRC                          00233001
         Leave                                                          00233101
         End                                                            00233201
                                                                        00233301
      TDTOP = ZTDTOP                                                    00233401
      TDSELS = ZTDSELS                                                  00233501
                                                                        00233601
      Parse Var ZCMD PCMD .                                             00233701
      Select                                                            00233801
         When PCMD = '' Then Nop                                        00233901
         When PCMD = 'ADD' Then Call AddVar                             00234001
         When PCMD = 'REFRESH' Then Do                                  00234101
            Call AddService                                             00234202
            ZCMD =                                                      00234301
            TDRC = 2                                                    00234401
            End                                                         00234501
         Otherwise                                                      00234601
         ZERRHM = "AOIH"                                                00234701
         ZERRALRM = "YES"                                               00234801
         ZERRSM = "Invalid command"                                     00234901
         ZERRLM = PCMD "is not a valid primary command"                 00235001
         CUR = "ZCMD"                                                   00235101
         Address ISPEXEC "SETMSG MSG(AOI000)"                           00235204
         TDRC = 2                                                       00235301
         End                                                            00235401
                                                                        00235501
      If TDRC = 4 ! TDSELS > 0 Then Do                                  00236901
         CUR = "LCMD"                                                   00237001
         If LCMD = "=" Then LCMD = OCMD                                 00237101
                       Else OCMD = LCMD                                 00237201
         Select                                                         00237301
            When LCMD = "/" Then Call PromptService                     00237403
            When LCMD = "A" Then Call AddService                        00239003
            When LCMD = "D" Then Call DeleteService                     00239403
            When LCMD = "E" Then Call EditService                       00240403
            Otherwise                                                   00241502
            End                                                         00241602
         End                                                            00241702
      End                                                               00241802
                                                                        00241902
/* Address ISPEXEC "CONTROL DISPLAY RESTORE"*/                          00242002
   Return                                                               00242102
                                                                        00242203
                                                                        00242303
PromptService:                                                          00242403
   TDRC = 0                                                             00242503
   SNAME =                                                              00242603
   SDESC =                                                              00242703
   STEL =                                                               00242803
   SAREA =                                                              00242903
   LCMD =                                                               00243003
   Address ISPEXEC "ADDPOP"                                             00243103
   Address ISPEXEC "DISPLAY PANEL(AOINSP)"                              00243204
   If RC = 0 Then Do                                                    00243303
      Address ISPEXEC "TBADD SERVICE"                                   00243403
      End                                                               00243503
                                                                        00243603
   Address ISPEXEC "REMPOP"                                             00243703
   Return                                                               00243803
                                                                        00243903
                                                                        00244003
AddService:                                                             00244103
   TDRC = 0                                                             00244203
   SNAME =                                                              00244303
   SDESC =                                                              00244403
   STEL =                                                               00244503
   SAREA =                                                              00244603
   LCMD =                                                               00244703
   Address ISPEXEC "ADDPOP"                                             00244803
   Address ISPEXEC "DISPLAY PANEL(AOINSE)"                              00244904
   If RC = 0 Then Do                                                    00245003
      Address ISPEXEC "TBADD SERVICE"                                   00245103
      End                                                               00245203
                                                                        00245303
   Address ISPEXEC "REMPOP"                                             00245403
   Return                                                               00245503
                                                                        00245603
DeleteService:                                                          00245703
   TDRC = 0                                                             00245803
   Address ISPEXEC "ADDPOP"                                             00245903
   Address ISPEXEC "DISPLAY PANEL(AOINSD)"                              00246004
   If RC = 0 Then Do                                                    00246103
      Address ISPEXEC "TBDELETE SERVICE"                                00246203
      End                                                               00246303
   Address ISPEXEC "REMPOP"                                             00246403
   Return                                                               00246503
                                                                        00246603
EditService:                                                            00246703
   TDRC = 0                                                             00246803
   Address ISPEXEC "ADDPOP"                                             00246903
   Address ISPEXEC "DISPLAY PANEL(AOINSE)"                              00247004
   If RC = 0 Then Do                                                    00247103
      LCMD =                                                            00247203
      Address ISPEXEC "TBMOD SERVICE"                                   00247303
      End                                                               00247403
   Address ISPEXEC "REMPOP"                                             00247503
   Return                                                               00247603
                                                                        00247703
                                                                        00247803
CreateTable:                                                            00247903
                                                                        00248003
   Address ISPEXEC "TBCREATE SERVICE NOWRITE REPLACE",                  00249003
                      "KEYS(SNAME)",                                    00250000
                      "NAMES(LCMD, CMD, SDESC, STEL, SAREA)"            00260000
   Address ISPEXEC "TBSORT   SERVICE FIELDS(SNAME)"                     00270000
                                                                        00271000
   Address ISPEXEC "TBCREATE GROUP NOWRITE REPLACE",                    00271100
                      "KEYS(GNAME)",                                    00271200
                      "NAMES(LCMD, CMD, GDESC, GUIDS, GVALIDS)"         00271300
   Address ISPEXEC "TBSORT   GROUP FIELDS(GNAME)"                       00271400
                                                                        00271500
   Address ISPEXEC "TBCREATE USER NOWRITE REPLACE",                     00272000
                      "KEYS(UID)",                                      00273000
                      "NAMES(LCMD, CMD, UNAME, UDESC, UNNAME,",         00274000
                                       "UEMAIL, UVOICE, UFAX,",         00274100
                                       "UMDEVS)"                        00274200
   Address ISPEXEC "TBSORT   USER FIELDS(UID)"                          00275000
                                                                        00275100
   Address ISPEXEC "TBCREATE MDEVS NOWRITE REPLACE",                    00276000
                      "KEYS(MUID, MID)",                                00277000
                      "NAMES(LCMD, CMD, MPROV, MVOICE1, MVOICE2,",      00278000
                                       "MVOICEBX, MFAX, MDATA)"         00279000
   Address ISPEXEC "TBSORT   MDEVS FIELDS(MUID,C,A,MID)"                00279102
   Return                                                               00280000
                                                                        00290000
                                                                        00300000
DropTable:                                                              00310001
                                                                        00320000
   Address ISPEXEC "TBEND SERVICE"                                      00320101
   Address ISPEXEC "TBEND GROUP"                                        00320201
   Address ISPEXEC "TBEND USER"                                         00320301
   Address ISPEXEC "TBEND MDEVS"                                        00320401
   Return                                                               00321001
                                                                        00322001
                                                                        00323001
LoadVars:                                                               00324001
                                                                        00325001
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 21 lSend 25 Data      00330000
   Parse Var Data dlm 2 Lines (dlm) Data                                00340000
                                                                        00350000
   Do While length(Data) > 0                                            00360000
      Parse Var Data lLine (dlm) KEY LINE  (dlm) Data                   00370000
      LCMD = ''                                                         00380000
      CMD = ''                                                          00390000
      Address ISPEXEC "TBADD TEMP ORDER"                                00400000
      End                                                               00410000
                                                                        00420000
   Return                                                               00430000
                                                                        00440000
                                                                        00450000
AddService:                                                             00460002
                                                                        00470000
   Mask = "AOM.SMS.SERVICE."                                            00480002
   Pool = "SYSPLEX"                                                     00490002
   Call DefineVars Mask, Pool                                           00491002
                                                                        00500002
   Do i = 1 To AOM.SMS.Service.0                                        00510002
      SNAME = AOM.SMS.Service.i.Name                                    00511002
      SDESC = AOM.SMS.Service.i.Description                             00512002
      STEL  = AOM.SMS.Service.i.ServiceNumber                           00513002
      SAREA = ''                                                        00513102
      Do a = 1 To AOM.SMS.Service.i.AreaCode.0                          00514002
         SAREA = SAREA AOM.SMS.Service.i.AreaCode.a                     00515002
         End                                                            00516002
      SAREA = space(SAREA)                                              00516102
      Address ISPEXEC "TBADD SERVICE ORDER"                             00516202
      End                                                               00517002
                                                                        00520002
                                                                        00550000
   Return                                                               00570000
                                                                        00580000
                                                                        00590000
DefineVars:                                                             00590102
                                                                        00590202
trace = trace('o')                                                      00590302
   Parse arg Mask, Pool                                                 00590402
                                                                        00590502
   Call SendRequest "SHARVLST . RSVS("Mask") POOL("Pool")"              00590602
   Call ReceiveData                                                     00590702
                                                                        00590802
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 21 lSend 25 Data      00590902
   Parse Var Data dlm 2 Lines (dlm) Data                                00591002
                                                                        00591102
   Do While length(Data) > 0                                            00591202
      Parse Var Data lLine (dlm) VarName VarValue (dlm) Data            00591302
      void = value(VarName, VarValue)                                   00591402
      End                                                               00591502
                                                                        00591602
trace = trace(trace)                                                    00591702
   Return                                                               00591902
                                                                        00592002
                                                                        00592102
AddVars:                                                                00592202
                                                                        00592302
   parse arg Mask, Opts, Pool                                           00593002
                                                                        00594002
trace = trace('o')                                                      00595002
   Call CreateTable                                                     00596002
   Call SendRequest "SHARVLST . RSVS("Mask") "Opts" POOL("Pool")"       00597002
   Call ReceiveData                                                     00598002
   Call LoadVars                                                        00599002
                                                                        00599102
trace = trace(trace)                                                    00599202
   Return                                                               00599302
                                                                        00599402
                                                                        00599502
SendRequest:                                                            00600000
                                                                        00610000
   Parse Arg Request                                                    00620000
                                                                        00630000
   dType = "EXEC"                                                       00640000
   lReply = 32767                                                       00650000
   Data = Request                                                       00660000
   lSend = length(Data)                                                 00670000
                                                                        00671000
   Buffer = ''                                                          00672000
   Buffer = overlay(Glb.$LinkId,   Buffer, 1, 8)                        00673000
   Buffer = overlay(dType,         Buffer, 9, 8)                        00674000
   Buffer = overlay(d2c(lReply,4), Buffer, 17, 4)                       00675000
   Buffer = overlay(d2c(lSend,4),  Buffer, 21, 4)                       00676000
   Buffer = overlay(Data,          Buffer, 25)                          00677000
                                                                        00678000
   Call SendData Buffer                                                 00679000
   Return RC                                                            00679100
                                                                        00679200
                                                                        00679300
DisplayVars:                                                            00679400
                                                                        00679500
/*Trace 'I'*/                                                           00679600
   TDTOP = 0                                                            00679700
   CUR = "ZCMD"                                                         00679800
   CSRROW = 0                                                           00679900
   ONAME =                                                              00680000
   XNAME =                                                              00681000
   OOPTS =                                                              00682000
   XOPTS =                                                              00683000
   OPOOL = "SYSTEM"                                                     00684000
   XPOOL = "SYSTEM"                                                     00685000
   OCMD =                                                               00686000
/* If ONAME <> XNAME Then Call AddVars XNAME, XOPTS, XPOOL*/            00687000
   Call CreateTable                                                     00688000
                                                                        00689000
   TDRC = 0                                                             00690000
   Do Until TDRC >= 8                                                   00700000
      Address ISPEXEC "CONTROL ERRORS Return"                           00710000
      TBPANEL = ''                                                      00720000
      If TDRC < 4 Then Do                                               00730000
         Address ISPEXEC "TBTOP TEMP"                                   00740000
         Address ISPEXEC "TBSKIP TEMP NUMBER("TDTOP")"                  00750000
         TBPANEL = "PANEL(AOIRSVS)"                                     00760004
         End                                                            00770000
      Address ISPEXEC "TBDISPL TEMP" TBPANEL,                           00780000
                              "CURSOR("CUR")" ,                         00790000
                              "CSRROW("CSRROW")" ,                      00800000
                              "ROWID(CSRROW)" ,                         00810000
                              "AUTOSEL(NO)"                             00820000
      TDRC = RC                                                         00830000
      Address ISPEXEC "CONTROL ERRORS CANCEL"                           00840000
                                                                        00850000
      If TDRC > 8 Then Do                                               00860000
         Say "ISPEXEC TBDISPL failed, RC="TDRC                          00870000
         Leave                                                          00880000
         End                                                            00890000
                                                                        00900000
      TDTOP = ZTDTOP                                                    00910000
      TDSELS = ZTDSELS                                                  00920000
                                                                        00930000
      Parse Var ZCMD PCMD .                                             00940000
      Select                                                            00950000
         When PCMD = '' Then Nop                                        00960000
         When PCMD = 'ADD' Then Call AddVar                             00970000
         When PCMD = 'REFRESH' Then Do                                  00980000
            Call AddVars ONAME, OOPTS, OPOOL                            00990000
            ZCMD =                                                      01000000
            TDRC = 2                                                    01010000
            End                                                         01020000
         Otherwise                                                      01030000
         ZERRHM = "AOIH"                                                01040000
         ZERRALRM = "YES"                                               01050000
         ZERRSM = "Invalid command"                                     01060000
         ZERRLM = PCMD "is not a valid primary command"                 01070000
         CUR = "ZCMD"                                                   01080000
         Address ISPEXEC "SETMSG MSG(AOI000)"                           01090004
         TDRC = 2                                                       01100000
         End                                                            01110000
                                                                        01120000
      If TDRC = 0 ! (TDRC <> 8 & TDSELS = 0) Then Do                    01130000
         If ONAME <> XNAME,                                             01140000
          ! OOPTS <> XOPTS,                                             01150000
          ! OPOOL <> XPOOL Then Do                                      01160000
            If pos('*',XNAME) > 0,                                      01170000
             & pos('PATTERN', XOPTS) = 0 Then XOPTS = XOPTS 'PATTERN'   01180000
            Call AddVars XNAME, XOPTS, XPOOL                            01190000
            ONAME = XNAME                                               01200000
            OOPTS = XOPTS                                               01210000
            OPOOL = XPOOL                                               01220000
            End                                                         01230000
         End                                                            01240000
                                                                        01250000
      If TDRC = 4 ! TDSELS > 0 Then Do                                  01260000
         CUR = "LCMD"                                                   01270000
         If LCMD = "=" Then LCMD = OCMD                                 01280000
                       Else OCMD = LCMD                                 01290000
         Select                                                         01300000
            When LCMD = "A" Then Do                                     01310000
               TDRC = 0                                                 01320000
               Call AddVar                                              01330000
               End                                                      01340000
            When LCMD = "B" Then Do                                     01350000
               TDRC = 0                                                 01360000
               Call LMinit 32756                                        01370000
               Call LMput KEY                                           01380000
               Call LMput LINE                                          01390000
               Call LMedit                                              01400000
               Call LMfree                                              01410000
               End                                                      01420000
            When LCMD = "D" Then Do                                     01430000
               Call DeleteVar                                           01440000
               End                                                      01450000
            When LCMD = "E" Then Do                                     01460000
               TDRC = 0                                                 01470000
               Call LMinit 32756                                        01480000
               Call LMput LINE                                          01490000
               If LMedit() = 0 Then Call UpdateVar                      01500000
               Else Call LMfree                                         01510000
               End                                                      01520000
            Otherwise                                                   01530000
            End                                                         01540000
         End                                                            01550000
                                                                        01560000
      If TDRC = 8 Then Do                                               01570000
         Address ISPEXEC "TBEND TEMP"                                   01580000
         End                                                            01590000
      End                                                               01600000
                                                                        01610000
/* Address ISPEXEC "CONTROL DISPLAY RESTORE"*/                          01620002
   Return                                                               01630000
                                                                        01640000
                                                                        01650000
DeleteVar:                                                              01660000
                                                                        01670000
   VarName = KEY                                                        01680000
   Address ISPEXEC "TBDELETE TEMP"                                      01690000
   Call SendRequest "SHARVDEL . "d2c(length(XPOOL),2) !! XPOOL !! ,     01700000
                                 d2c(length(VarName),2) !! VarName      01710000
   Call ReceiveData                                                     01720000
                                                                        01730000
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 21 lSend 25 Data      01740000
                                                                        01750000
   Call SetMessage Data                                                 01760000
   Return                                                               01770000
                                                                        01780000
                                                                        01790000
SetMessage: Procedure                                                   01790100
                                                                        01790200
   Parse Arg Data, Help, Alarm                                          01790300
                                                                        01790400
   If Arg(2, 'Omitted') then Help = "AOIH"                              01790500
   If Arg(3, 'Omitted') then Alarm = "YES"                              01790600
                                                                        01790700
   ZERRHM = Help                                                        01790800
   ZERRALRM = Alarm                                                     01790900
                                                                        01791000
   Parse Var Data dlm 2 Lines (dlm),                                    01791100
                          lSM (dlm) ZERRSM (dlm),                       01791200
                          lLM (dlm) ZERRLM (dlm)                        01791300
   Address ISPEXEC "SETMSG MSG(AOI000)"                                 01791404
   CUR = "ZCMD"                                                         01791500
                                                                        01791600
   Return                                                               01791700
                                                                        01791800
                                                                        01791900
AddVar:                                                                 01792000
                                                                        01792100
   Call LMinit 32756                                                    01792200
   Call LMedit                                                          01792300
   Call LMreopen                                                        01792400
   VarName = LMget()                                                    01792500
   VarValue = LMget()                                                   01792600
   If VarName >< '' Then Do                                             01792700
      Call LMfree                                                       01792800
      Call SendRequest "SHARVPUT . "d2c(length(XPOOL),2)!!XPOOL!!,      01792900
                                    d2c(length(VarName),2)!!VarName !!, 01793000
                                    d2c(length(VarValue),2)!!VarValue   01794000
      Call ReceiveData                                                  01794100
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 21 lSend 25 Data   01794200
      Call SetMessage Data                                              01794300
      End                                                               01794400
   Else Do                                                              01794500
      ZERRHM = "AOIH"                                                   01794600
      ZERRALRM = "YES"                                                  01794700
      ZERRSM = "Not added"                                              01794800
      ZERRLM = "No VarName defined"                                     01794900
      CUR = "ZCMD"                                                      01795000
      Address ISPEXEC "SETMSG MSG(AOI000)"                              01795104
      End                                                               01795200
                                                                        01795300
   Return                                                               01795400
                                                                        01795500
                                                                        01795600
UpdateVar:                                                              01795700
                                                                        01795800
   VarName = KEY                                                        01795900
   OldValue = LINE                                                      01796000
   Call LMreopen                                                        01796100
   NewValue = LMget()                                                   01796200
   Call LMfree                                                          01796300
   Call SendRequest "SHARVUPD . "d2c(length(XPOOL),2) !! XPOOL !! ,     01796400
                                 d2c(length(VarName),2) !! VarName !!,  01796500
                                 d2c(length(OldValue),2) !! OldValue !!,01796600
                                 d2c(length(NewValue),2) !! NewValue    01796700
   Call ReceiveData                                                     01796800
                                                                        01796900
   Parse Var Packet 1 LinkId 9 DataType 17 lReply 21 lSend 25 Data      01797000
   Call SetMessage Data                                                 01797100
                                                                        01797200
   Return                                                               01797300
                                                                        01797400
                                                                        01797500
Init:                                                                   01797600
   Parse Value Socket('Initialize',,                                    01797700
                      'RSCLIENT'),                                      01797800
          With API_RC,                                                  01797900
               API_Data                                                 01798000
                                                                        01799000
   If API_RC = 0 Then Do                                                01800000
      Parse Value API_Data,                                             01810000
             With Socket.SubTaskId,                                     01820000
                  Socket.MaxDesc,                                       01830000
                  Socket.Service                                        01840000
      End                                                               01850000
   Else Do                                                              01860000
      Parse Value API_Data,                                             01870000
             With Error.Name,                                           01880000
                  Error.Socket,                                         01890000
                  Error.Description                                     01900000
      Say "Socket(Initialize) failed,"                                  01910000
      Say "   Error Number" API_RC                                      01920000
      Say "   Message Name" Error.Name                                  01930000
      Say "   Socket Type " Error.Socket                                01940000
      Say "   Description " Error.Description                           01950000
      Exit API_RC                                                       01960000
      End                                                               01970000
                                                                        01980000
   Parse Value Socket('GetHostByName', Socket.HostName),                01990000
          With API_RC,                                                  02000000
               Socket.HostIpAddressList                                 02010000
                                                                        02020000
   If API_RC = 0 Then Do                                                02030000
      ips = words(Socket.HostIpAddressList)                             02040000
      Do i = 1 to ips                                                   02050000
         Socket.HostIpAddress.i = word(Socket.HostIpAddressList,i)      02060000
         End                                                            02070000
      Socket.HostIpAddress.0 = ips                                      02080000
      End                                                               02090000
                                                                        02100000
   Return API_RC                                                        02110000
                                                                        02120000
                                                                        02130000
Connect:                                                                02140000
                                                                        02150000
/*----------------------------------------------------------------*/    02160000
/*                                                                */    02170000
/* Connect to the server                                          */    02180000
/*                                                                */    02190000
/* If connect fails (ETIMEDOUT), we must close the socket,        */    02200000
/* get a new one and try to connect to the next IP Address        */    02210000
/* in the list, we received on the gethostbyname Call.            */    02220000
/*                                                                */    02230000
/*----------------------------------------------------------------*/    02240000
                                                                        02250000
   connected = 0                                                        02260000
                                                                        02270000
   Do i = 1 to Socket.HostIpAddress.0 Until(connected)                  02280000
                                                                        02290000
      Parse Value Socket('Socket',,                                     02300000
                         'AF_INET',,                                    02310000
                         'SOCK_STREAM'),                                02320000
             With API_RC,                                               02330000
                  API_Data                                              02340000
      If API_RC = 0 Then Do                                             02350000
         Parse Value API_Data,                                          02360000
                With Socket.SocketId                                    02370000
         End                                                            02380000
      Else Do                                                           02390000
         Parse Value API_Data,                                          02400000
                With Error.Name,                                        02410000
                     Error.Socket,                                      02420000
                     Error.Description                                  02430000
         Say "Socket(Socket) failed,"                                   02440000
         Say "   Error Number" API_RC                                   02450000
         Say "   Message Name" Error.Name                               02460000
         Say "   Socket Type " Error.Socket                             02470000
         Say "   Description " Error.Description                        02480000
         Exit API_RC                                                    02490000
         End                                                            02500000
                                                                        02510000
      Parse Value Socket('Connect',,                                    02520000
                          Socket.SocketId,,                             02530000
                         'AF_INET',                                     02540000
                          Socket.Port,                                  02550000
                          Socket.HostIpAddress.i),                      02560000
             With API_RC,                                               02570000
                  API_Data                                              02580000
      If API_RC = 0 Then Do                                             02590000
         connected = 1                                                  02600000
         End                                                            02610000
      Else Do                                                           02620000
         Parse Value API_Data,                                          02630000
                With Error.Name,                                        02640000
                     Error.Socket,                                      02650000
                     Error.Description                                  02660000
         Say "Socket(Connect) failed,"                                  02670000
         Say "   Error Number" API_RC                                   02680000
         Say "   Message Name" Error.Name                               02690000
         Say "   Socket Type " Error.Socket                             02700000
         Say "   Description " Error.Description                        02710000
         Say "   Socket Id   " Socket.SocketId                          02720000
         Say "   Port Number " Socket.Port                              02730000
         Say "   Host Address" Socket.HostIpAddress.i                   02740000
                                                                        02750000
         Parse Value Socket('Close',,                                   02760000
                             Socket.SocketId),                          02770000
                With API_RC,                                            02780000
                     API_Data                                           02790000
         If API_RC > 0 Then Do                                          02800000
            Parse Value API_Data,                                       02810000
                   With Error.Name,                                     02820000
                        Error.Socket,                                   02830000
                        Error.Description                               02840000
            Say "Socket(Close) failed,"                                 02850000
            Say "   Error Number" API_RC                                02860000
            Say "   Message Name" Error.Name                            02870000
            Say "   Socket Type " Error.Socket                          02880000
            Say "   Description " Error.Description                     02890000
            Exit API_RC                                                 02900000
            End                                                         02910000
         End                                                            02920000
      End                                                               02930000
                                                                        02940000
   If ^connected Then Exit API_RC                                       02950000
                                                                        02960000
   Return API_RC                                                        02970000
                                                                        02980000
                                                                        02990000
SendId:                                                                 03000000
                                                                        03010000
   dType = "ID"                                                         03020000
   lReply = 4096                                                        03030000
   Data = "NAME=AO/INTERACTIVE;" !! ,                                   03040000
          "Version=1;" !! ,                                             03050000
          "MAINTENANCE=INITIAL," !! ,                                   03060000
                      " (c) Copyright Christian Kulovits 2003;" !! ,    03070000
          "DATA=EBCDIC;" !! ,                                           03080000
          "CLIENTID="Glb.$ClientId";" !! ,                              03090000
          "REPLY=YES;"                                                  03100000
   lSend = length(Data)                                                 03110000
                                                                        03120000
   Buffer = ''                                                          03130000
   Buffer = overlay(Glb.$LinkId,   Buffer, 1, 8)                        03140000
   Buffer = overlay(dType,         Buffer, 9, 8)                        03150000
   Buffer = overlay(d2c(lReply,4), Buffer, 17, 4)                       03160000
   Buffer = overlay(d2c(lSend,4),  Buffer, 21, 4)                       03170000
   Buffer = overlay(Data,          Buffer, 25)                          03180000
                                                                        03190000
   Parse Value Socket('Send',,                                          03200000
                       Socket.SocketId,,                                03210000
                       Buffer),                                         03220000
          With API_RC,                                                  03230000
               API_Data                                                 03240000
   If API_RC > 0 Then Do                                                03250000
      Parse Value API_Data,                                             03260000
             With Error.Name,                                           03270000
                  Error.Socket,                                         03280000
                  Error.Description                                     03290000
      Say "Socket(Send) failed,"                                        03300000
      Say "   Error Number" API_RC                                      03310000
      Say "   Message Name" Error.Name                                  03320000
      Say "   Socket Type " Error.Socket                                03330000
      Say "   Description " Error.Description                           03340000
      End                                                               03350000
   Return API_RC                                                        03360000
                                                                        03370000
                                                                        03380000
ReceiveId:                                                              03390000
                                                                        03400000
   Parse Value Socket('Recv',,                                          03410000
                       Socket.SocketId),                                03420000
          With API_RC,                                                  03430000
               API_Data                                                 03440000
   If API_RC > 0 Then Do                                                03450000
      Parse Value API_Data,                                             03460000
             With Error.Name,                                           03470000
                  Error.Socket,                                         03480000
                  Error.Description                                     03490000
      Say "Socket(Recv) failed,"                                        03500000
      Say "   Error Number" API_RC                                      03510000
      Say "   Message Name" Error.Name                                  03520000
      Say "   Socket Type " Error.Socket                                03530000
      Say "   Description " Error.Description                           03540000
      End                                                               03550000
   Return API_RC                                                        03560000
                                                                        03570000
                                                                        03580000
SendData:                                                               03590000
                                                                        03600000
   Parse Arg Buffer                                                     03610000
                                                                        03620000
   Parse Value Socket('Send',,                                          03630000
                       Socket.SocketId,,                                03640000
                       Buffer),                                         03650000
          With API_RC,                                                  03660000
               API_Data                                                 03670000
                                                                        03680000
   If API_RC > 0 Then Do                                                03690000
      Parse Value API_Data,                                             03700000
             With Error.Name,                                           03710000
                  Error.Socket,                                         03720000
                  Error.Description                                     03730000
      Say "Socket(Send) failed,"                                        03740000
      Say "   Error Number" API_RC                                      03750000
      Say "   Message Name" Error.Name                                  03760000
      Say "   Socket Type " Error.Socket                                03770000
      Say "   Description " Error.Description                           03780000
      Exit API_RC                                                       03790000
      End                                                               03800000
   Return API_RC                                                        03810000
                                                                        03820000
                                                                        03830000
ReceiveData:                                                            03840000
                                                                        03850000
trace = trace('O')                                                      03860000
   Packet = ''                                                          03870000
   lSend = 0                                                            03880000
   Do While length(Packet) < lSend + 24                                 03890000
      Parse Value Socket('Recv',,                                       03900000
                          Socket.SocketId),                             03910000
             With API_RC,                                               03920000
                  API_Data                                              03930000
                                                                        03940000
      If API_RC = 0 Then Do                                             03950000
         Parse Var API_Data lData Data                                  03960000
         If Packet = '' Then Do                                         03970000
            Parse Var Data 1 LinkId 9 dType 17 lReply 21 lSend 25 .     03980000
            lSend = c2d(lSend)                                          03990000
            Packet = Data                                               04000000
            End                                                         04010000
         Else Packet = Packet !! Data                                   04020000
         End                                                            04030000
      Else Do                                                           04040000
         Say "Socket(Recv) failed,"                                     04050000
         Say "   Error Number" API_RC                                   04060000
         Say "   Error Text  " API_Data                                 04070000
         Leave                                                          04080000
         End                                                            04090000
      End                                                               04100000
                                                                        04110000
   trace = trace(trace)                                                 04120000
   Return API_RC                                                        04130000
                                                                        04140000
                                                                        04150000
Disconnect:                                                             04160000
                                                                        04170000
   Parse Value Socket('Close',,                                         04180000
                       Socket.SocketId),                                04190000
          With API_RC,                                                  04200000
               API_Data                                                 04210000
   If API_RC > 0 Then Do                                                04220000
      Parse Value API_Data,                                             04230000
             With Error.Name,                                           04240000
                  Error.Socket,                                         04250000
                  Error.Description                                     04260000
      Say "Socket(Close) failed,"                                       04270000
      Say "   Error Number" API_RC                                      04280000
      Say "   Message Name" Error.Name                                  04290000
      Say "   Socket Type " Error.Socket                                04300000
      Say "   Description " Error.Description                           04310000
      End                                                               04320000
                                                                        04330000
   Return API_RC                                                        04340000
                                                                        04350000
                                                                        04360000
Terminate:                                                              04370000
                                                                        04380000
   Parse Value Socket('Terminate',,                                     04390000
                       Socket.SubTaskId),                               04400000
          With API_RC,                                                  04410000
               API_Data                                                 04420000
   If API_RC > 0 Then Do                                                04430000
      Parse Value API_Data,                                             04440000
             With Error.Name,                                           04450000
                  Error.Socket,                                         04460000
                  Error.Description                                     04470000
      Say "Socket(Terminate) failed,"                                   04480000
      Say "   Error Number" API_RC                                      04490000
      Say "   Message Name" Error.Name                                  04500000
      Say "   Socket Type " Error.Socket                                04510000
      Say "   Description " Error.Description                           04520000
      Exit API_RC                                                       04530000
      End                                                               04540000
                                                                        04550000
   Return API_RC                                                        04560000
                                                                        04570000
                                                                        04580000
LMinit: Procedure expose AOICTL AOICTLID                                04590000
                                                                        04600000
   Parse Arg LRECL                                                      04610000
                                                                        04620000
   Address ISPEXEC "VGET (ZSCREEN)"                                     04630000
   AOICTL = "AOICTL" !! ZSCREEN                                         04640000
   Address TSO "ALLOC FILE("AOICTL") UNIT(SYSSQ) SP(1 1) TRACK",        04650000
                     "NEW DEL REUS",                                    04660000
                     "DSORG(PS) RECFM(V B)",                            04670000
                     "LRECL("LRECL") BLKSIZE(32760)"                    04680000
                                                                        04690000
   Address ISPEXEC "LMINIT DATAID(AOICTLID) DDNAME("AOICTL") ENQ(EXCLU)"04700000
   Address ISPEXEC "LMOPEN DATAID("AOICTLID") OPTION(OUTPUT)"           04710000
   Return                                                               04720000
                                                                        04730000
                                                                        04740000
LMput: Procedure expose AOICTLID                                        04750000
                                                                        04760000
   Parse Arg Line                                                       04770000
                                                                        04780000
   Address ISPEXEC "LMPUT DATAID("AOICTLID")",                          04790000
                   "MODE(INVAR)",                                       04800000
                   "DATALOC(LINE)",                                     04810000
                   "DATALEN("length(Line)")"                            04820000
                                                                        04830000
   Return                                                               04840000
                                                                        04850000
                                                                        04860000
LMreopen: Procedure expose AOICTLID                                     04870000
                                                                        04880000
   Address ISPEXEC "LMCLOSE DATAID("AOICTLID")"                         04890000
   Address ISPEXEC "LMOPEN DATAID("AOICTLID") OPTION(INPUT)"            04900000
   Return                                                               04910000
                                                                        04920000
                                                                        04930000
LMget: Procedure expose AOICTLID                                        04940000
                                                                        04950000
   Address ISPEXEC "LMGET DATAID("AOICTLID")",                          04960000
                   "MODE(INVAR)",                                       04970000
                   "DATALOC(LINE)",                                     04980000
                   "DATALEN(LLINE)",                                    04990000
                   "MAXLEN(32760)"                                      05000000
   If RC > 0 Then LINE = ''                                             05010000
   Return strip(LINE,'T')                                               05020000
                                                                        05030000
                                                                        05040000
LMedit: Procedure expose AOICTLID KEY                                   05050000
   Parse Arg PANEL, MACRO, PROFILE                                      05060000
                                                                        05070000
   If arg(1,'Exists') Then PANEL = "PANEL("PANEL")"                     05080000
   IF arg(2,'Exists') Then MACRO = "MACRO("MACRO")"                     05090000
   IF arg(3,'Exists') Then PROFILE = "PROFILE("PROFILE")"               05100000
                                                                        05110000
   Address ISPEXEC "LMCLOSE DATAID("AOICTLID")"                         05120000
/* Address ISPEXEC "CONTROL DISPLAY SAVE"*/                             05130002
   TITLE = KEY                                                          05140000
   Address ISPEXEC "EDIT DATAID("AOICTLID") PRESERVE",                  05150000
                         PANEL MACRO PROFILE                            05160000
   EDRC = RC                                                            05170000
/* Address ISPEXEC "CONTROL DISPLAY RESTORE"*/                          05180002
                                                                        05190000
   Return EDRC                                                          05200000
                                                                        05210000
                                                                        05220000
LMfree: Procedure expose AOICTL AOICTLID                                05230000
                                                                        05240000
   Address ISPEXEC "LMFREE DATAID("AOICTLID")"                          05250000
   Address TSO "FREE F("AOICTL")"                                       05260000
                                                                        05270000
   Return                                                               05280000
