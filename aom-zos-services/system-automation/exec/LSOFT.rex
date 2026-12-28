/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.24  2008.03.11   13:49:53.953404 */             00031023
/*                                                                      00040001
<help>                                                                  00041001
                                                                        00042004
   LSOFT                                                                00043004
                                                                        00044004
   designed for AO/Batch from System Automation, by Christian Kulovits  00045004
                                                                        00046004
                                                                        00047004
   Use LSOFT to start and stop Lasersoft Spooling for a specified       00048004
   CICS subsystem and to perform various tests.                         00049016
                                                                        00049104
   Available activities:                                                00049516
        START                                                           00049716
        STOP                                                            00049816
        START  SPOOL        cicsid                                      00049916
        STOP   SPOOL        cicsid                                      00050116
        STATUS SPOOL        cicsid                                      00050216
        STATUS PRINTER|PRT  cicsid printer                              00050316
        TEST   PRINTER|PRT  cicsid printer [TRACE]                      00050416
                                                                        00050604
     cicsid      e.g: CICST1, TCICS1, T1, ...                           00050716
                                                                        00051004
                                                                        00051104
   Usage from console:                                                  00051204
                                                                        00051304
     subsys EXEC LSOFT 'START SPOOL T1'                                 00051413
     subsys EXEC LSOFT 'STOP SPOOL T1'                                  00051513
     subsys EXEC LSOFT 'STATUS SPOOL T1'                                00051616
     subsys EXEC LSOFT 'TEST PRT T1 NP24'                               00051716
                                                                        00051816
         where subsys is the Subsystem name of the AF/Operator          00051916
         address space where you want the command to execute.           00052016
                                                                        00052116
   Usage from AOMBTCH:                                                  00052216
                                                                        00052316
     EXEC LSOFT 'START SPOOL T1'                                        00052416
     EXEC LSOFT 'STOP SPOOL T1'                                         00052516
     EXEC LSOFT 'STATUS SPOOL T1'                                       00052616
     EXEC LSOFT 'TEST PRT T1 NP24'                                      00052716
                                                                        00052816
                                                                        00052916
     mfg Kulovits/ITSOC                                                 00053020
                                                                        00053116
</help>                                                                 00053216
*/                                                                      00053316
/*%INCLUDE AO$EXC */                                                    00053416
/*%INCLUDE AO$TRACE */                                                  00053516
/*%INCLUDE AO$ARG */                                                    00054001
                                                                        00055001
Parse Upper Var Arg arg1 arg2 arg3 arg4 arg5                            00056016
                                                                        00057001
If arg2 = '.' Then arg2 = ''                                            00058001
activity = space(arg1 arg2)                                             00059001
                                                                        00060001
Call SYSVGET 'AOSYSID'                                                  00090001
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00100001
                                                                        00110001
If aottype = 'WTO' Then Do                                              00120001
                                                                        00130001
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00140001
   RC = enqueue('AFOPER',Src.Exec!!CICSId,'STEP','EXCL','WAIT',30)      00150001
   If RC = 100 Then Do                                                  00160001
      Queue '++' Src.Exec 'Enqueue timout expired, exec terminating'    00170001
      Exit                                                              00180001
      End                                                               00181001
                                                                        00182001
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00183001
                         Else Parse Var AOTEXT msgid .                  00184001
   If left(msgid,1) = '+' Then msgid = substr(msgid,2)                  00185001
   Select                                                               00186001
/*    When msgid = 'DFHSI1572'  Then Call .... */                       00189001
      When msgid = 'DFHSI1572'  Then Nop                                00190001
      Otherwise                                                         00220001
      End                                                               00230001
   End                                                                  00240001
                                                                        00250001
If aottype = 'CMD',                                                     00260001
 ! aottype = 'TOD' Then Do                                              00270001
                                                                        00280001
   MAXCC = 0                                                            00280104
                                                                        00280204
   If activity >< '?',                                                  00281004
    & activity >< 'HELP',                                               00282016
    & activity >< 'START',                                              00282116
    & activity >< 'STOP' Then Do                                        00282216
      If arg3 = '' Then Do                                              00283004
         Queue '++' Src.Exec 'Missing CICS System Name'                 00284004
         MAXCC = 8                                                      00285004
         End                                                            00286004
      Src.Resource = arg3                                               00287004
      CicsId = arg3                                                     00288004
                                                                        00289004
      Parse Value ZCICS(CicsId),                                        00289104
             With RC CicsEnv CicsJob CicsSys CicsStat CicsAppl .        00289218
      If CicsStat >< 'ACTIVE' Then Do                                   00289304
         Queue CicsId 'status' CicsStat,                                00289404
              'is not valid for requested Function'                     00289504
         MAXCC = 4                                                      00289604
         End                                                            00289704
      End                                                               00289804
                                                                        00289904
   If MAXCC = 0 Then Do                                                 00290004
      Msg.0 = 0                                                         00290104
      Select                                                            00291004
/*%INCLUDE AO$HELP */                                                   00300004
         When activity = 'START' Then Do                                00310004
            "TRAP DEL("Src.TrapId!!CICSId"*)"                           00320004
            End                                                         00790004
                                                                        00800004
         When activity = 'START SPOOL' Then Do                          00810004
            Call StartSpoolPovi                                         00820004
            Call WriteMsg                                               00821014
            If MAXCC > 0 Then Call WriteErrorMsg                        00822014
            End                                                         00830004
                                                                        00840004
         When activity = 'STOP' Then Do                                 00890004
            "TRAP DEL("Src.TrapId!!CICSId"*)"                           00900004
            End                                                         01120004
                                                                        01120104
         When activity = 'STOP SPOOL' Then Do                           01121004
            Call StopSpoolPovi                                          01122004
            Call WriteMsg                                               01122114
            If MAXCC > 0 Then Call WriteErrorMsg                        01122214
            End                                                         01123004
                                                                        01130004
         When activity = 'STATUS SPOOL' Then Do                         01131016
            Call TestSpoolPovi                                          01132016
            Call WriteMsg                                               01133016
            If MAXCC > 0 Then Call WriteErrorMsg                        01134016
            End                                                         01135016
                                                                        01136016
         When activity = 'STATUS PRT' ,                                 01140016
            ! activity = 'STATUS PRINTER' Then Do                       01140116
            PrinterName = translate(arg4)                               01141013
            Call StatusPrtPovi                                          01150016
            Call WriteMsg                                               01153014
            If MAXCC > 4 Then Call WriteErrorMsg                        01154014
            End                                                         01160013
                                                                        01170013
         When activity = 'TEST PRT' ,                                   01180016
            ! activity = 'TEST PRINTER' Then Do                         01190016
            PrinterName = translate(arg4)                               01200016
            If PrinterName >< '' Then Do                                01201016
               TraceOpt = arg5                                          01210016
               Call StatusPrtPovi                                       01211016
               If MAXCC < 8 then Call SendLprCommand                    01220022
               End                                                      01221016
            Else Do                                                     01222016
               Queue '++' Src.Exec 'Missing Printer Name'               01222116
               MAXCC = 8                                                01222416
               End                                                      01223016
            Call WriteMsg                                               01230016
            If MAXCC > 4 Then Call WriteErrorMsg                        01240016
            End                                                         01250016
                                                                        01260016
         Otherwise                                                      01445004
/*%INCLUDE AO$EVENT */                                                  01446004
         End                                                            01447004
      End                                                               01447104
   End                                                                  01448001
                                                                        01448104
If Src.Mode = 'COMMAND' Then Do                                         01448203
/*%INCLUDE AO$INFO */                                                   01449001
   End                                                                  01449103
Return MAXCC                                                            01450004
                                                                        01460001
                                                                        01470001
StartCicsTran:                                                          01471016
                                                                        01472000
   MAXCC = 0                                                            01477004
   E = Src.Exec':  ('CicsAppl') '                                       01478107
   RC = POVISEL(CicsEnv, CicsAppl, 'RECONNECT(Y)')                      01479018
   If RC <= 4 Then Do                                                   01479616
      If RC = 4 Then Do                                                 01479916
         Buffer = POVIKEY('PF3')                                        01480022
         If pos('DFHAC2001',translate(Buffer)) > 0 Then Do              01480222
            Call POVIKEY 'CLEAR'                                        01480322
            End                                                         01480422
         End                                                            01480516
      Call POVIKEY 'CLEAR'                                              01480616
      Call POVITYPE 'HERE', 'LPDM '                                     01480722
      Call POVIKEY 'ENTER'                                              01480816
      If pos('LASERSOFT',translate(POVILINE(,2))) > 0 Then Do           01480916
         MAXCC = 0                                                      01481016
         End                                                            01482016
      Else Do                                                           01486701
         Call qBuffer                                                   01486904
         Call qMsg E 'Cannot start LPDM'                                01487004
         MAXCC = 8                                                      01487104
         End                                                            01487901
      End                                                               01488601
   Else Do                                                              01488701
      MAXCC = RC                                                        01488804
      Call qMsg E 'POVI logon failed for applid' CicsAppl 'RC='RC       01488909
      End                                                               01489101
                                                                        01489201
   Return                                                               01489522
                                                                        01489603
                                                                        01489703
StopCicsTran:                                                           01489816
                                                                        01489916
   Call POVITYPE 'HOME', '=X'                                           01492316
   Call POVIKEY 'ENTER'                                                 01492416
                                                                        01492616
   Call POVIKEY 'CLEAR'                                                 01492716
/* Call POVITYPE 'HERE','CESF LOGO'                                     01492816
   Call POVIKEY 'ENTER'                                                 01492916
   "WAIT SECONDS(2)"*/                                                  01493016
   Call POVIEND                                                         01494016
                                                                        01494116
   Return                                                               01494416
                                                                        01494516
                                                                        01494616
StartSpoolPovi:                                                         01494716
                                                                        01494816
   Call StartCicsTran                                                   01494916
   If MAXCC = 0 Then Do                                                 01495016
      Call POVITYPE 'HERE', '=5.1'                                      01495716
      Call POVIKEY 'ENTER'                                              01495816
      Msg = POVILINE(,1)                                                01495916
      /* LPOP010 I Spooling gestartet */                                01496016
      /* LPDM010 I Spooling gestartet */                                01496116
      If pos('010 I SPOOLING GESTARTET', translate(Msg)) > 0 Then Do    01496216
         Call qMsg E Msg                                                01496316
         MAXCC = 0                                                      01496416
         End                                                            01496516
      Else Do                                                           01496616
         Call qBuffer                                                   01496716
         Call qMsg E 'Cannot start LaserSoft Spooling'                  01496816
         MAXCC = 8                                                      01496916
         End                                                            01497016
      Call TestSpool                                                    01497516
      Call StopCicsTran                                                 01497616
      End                                                               01497716
   Return                                                               01499216
                                                                        01499316
                                                                        01499416
StopSpoolPovi:                                                          01499516
                                                                        01499616
   Call StartCicsTran                                                   01499716
   If MAXCC = 0 Then Do                                                 01499816
      Call POVITYPE 'HERE', '=5.2'                                      01560016
      Call POVIKEY 'ENTER'                                              01570016
      Msg = POVILINE(,1)                                                01580016
      /* LPOP011 I Spooling gestoppt */                                 01581016
      /* LPDM011 I Spooling gestoppt */                                 01581116
      If pos('011 I SPOOLING GESTOPPT', translate(Msg)) > 0 Then Do     01582016
         Call qMsg E Msg                                                01583016
         MAXCC = 0                                                      01584016
         End                                                            01585016
      Else Do                                                           01586016
         Call qBuffer                                                   01587116
         Call qMsg E 'Cannot stop LaserSoft Spooling'                   01587216
         MAXCC = 8                                                      01588016
         End                                                            01589016
                                                                        01589104
      Call TestSpool                                                    01589216
      Call StopCicsTran                                                 01589316
      End                                                               01591204
   Return                                                               01591614
                                                                        01591704
                                                                        01591804
TestSpoolPovi:                                                          01591916
                                                                        01592016
   Call StartCicsTran                                                   01592116
   If MAXCC = 0 Then Do                                                 01592216
      Call TestSpool                                                    01592316
      Call StopCicsTran                                                 01594916
      End                                                               01596416
   Return                                                               01597016
                                                                        01597116
                                                                        01597216
TestSpool:                                                              01597316
                                                                        01597416
   Call POVITYPE 'HOME', '=5.I'                                         01597616
   Call POVIKEY 'ENTER'                                                 01597716
   Msg = POVILINE(,2)                                                   01597816
   Token = 'SPOOLING-SYSTEM STATUS'                                     01597916
   If pos(Token, translate(Msg)) > 0 Then Do                            01598016
      Call qMsg strip(POVILINE(,6))                                     01598116
      Do l = 11 To 21                                                   01598216
         Line = strip(POVILINE(,l))                                     01598316
         If Line <> '' Then Call qMsg left(Line, 69)                    01598419
         End                                                            01598516
      MAXCC = 0                                                         01598616
      End                                                               01598716
   Else Do                                                              01598816
      Call qBuffer                                                      01598916
      Call qMsg E 'Cannot access Spooling-System Status'                01599016
      MAXCC = 8                                                         01599116
      End                                                               01599216
   Return                                                               01599416
                                                                        01599516
                                                                        01599616
StatusPrtPovi:                                                          01599716
                                                                        01599816
   Call StartCicsTran                                                   01599916
   If MAXCC = 0 Then Do                                                 01600016
      Call GetPrtDef                                                    01600116
      If MAXCC = 0 Then Do                                              01600216
         Call GetPrtReq                                                 01600316
         Call GetPrtStat                                                01600416
         End                                                            01600516
      Call StopCicsTran                                                 01600616
      End                                                               01600716
   Return                                                               01600916
                                                                        01601016
                                                                        01601116
GetPrtDef:                                                              01602516
                                                                        01602616
   Call POVITYPE 'HOME', '=S.2'                                         01602716
   Call POVIKEY 'ENTER'                                                 01602816
   Msg = POVILINE(,2)                                                   01602916
   If pos('DEVICE DEFINITIONS', translate(Msg)) > 0 Then Do             01603016
      Call POVITYPE 'HERE', 'L'PrinterName                              01603116
      Call POVIKEY 'ENTER'                                              01603216
      Msg = POVILINE(,6)                                                01603316
      If pos(PrinterName, translate(Msg)) > 0 Then Do                   01603416
         PrinterDesc = substr(POVILINE(,6), 24, 32)                     01603516
         Call POVIKEY 'TAB'                                             01603616
         Call POVITYPE 'HERE', 'S'                                      01603716
         Call POVIKEY 'ENTER'                                           01603816
         Call POVIKEY 'PF11'                                            01603916
         Msg = POVILINE(,2)                                             01604016
         If pos('TCP/IP DEFINITION', translate(Msg)) > 0 Then Do        01604116
            ServerName = word(POVILINE(,14), 1)                         01604216
            QueueName = word(POVILINE(,17), 1)                          01604316
            MAXCC = 0                                                   01604416
            Call qMsg 'Printer:' PrinterName PrinterDesc                01604516
            Call qMsg ' Server:' ServerName                             01604616
            Call qMsg '  Queue:' QueueName                              01605016
            End                                                         01605916
         Else Do                                                        01606016
            Call qBuffer                                                01606116
            Call qMsg E 'Cannot access TCP/IP Definition'               01606216
            MAXCC = 8                                                   01606316
            End                                                         01606416
         End                                                            01606516
      Else do                                                           01606616
         Call qBuffer                                                   01606716
         Call qMsg E PrinterName ,                                      01606816
                   'not found in Device Definitions of' CicsJob         01606916
         MAXCC = 8                                                      01607016
         End                                                            01607116
      End                                                               01607216
   Else Do                                                              01607316
      Msg = POVILINE(,1)                                                01607419
      Token = 'LPOP004'                                                 01607519
      If pos(Token, translate(Msg)) > 0 Then Do                         01607619
         Call qMsg E 'Device Definition is unavailable (R/O)'           01607719
         End                                                            01607919
      Else Do                                                           01608019
         Call qBuffer                                                   01608119
         Call qMsg E 'Cannot access Device Definitions'                 01608219
         MAXCC = 8                                                      01608319
         End                                                            01608419
      End                                                               01609019
   Return                                                               01609616
                                                                        01609716
                                                                        01609816
GetPrtReq:                                                              01609916
                                                                        01610016
   Call POVITYPE 'HOME', '=5.O'                                         01612516
   Call POVIKEY 'ENTER'                                                 01612616
   Msg = POVILINE(,2)                                                   01612716
   Token = 'AKTUELLE DRUCKAUFTR'                                        01612816
   If pos(Token, translate(Msg)) > 0 Then Do                            01612916
      Call POVITYPE 'HOME', '*'                                         01613116
      Call POVIKEY 'TAB'                                                01613216
      Call POVIKEY 'TAB'                                                01613316
      Call POVITYPE 'HERE', PrinterName                                 01613416
      Call POVIKEY 'ENTER'                                              01613516
      Line.0 = 0                                                        01613816
      Do i = 9 To 21                                                    01613916
         Line = strip(substr(POVILINE(,i), 5, 69), 'T')                 01614019
         If Line >< '' Then Do                                          01614116
            l = Line.0 + 1                                              01614216
            Line.0 = l                                                  01614316
            Line.l = Line                                               01614416
            End                                                         01614516
         End                                                            01614716
      If Line.0 > 0 Then Do                                             01614816
         Call qMsg left(POVILINE(,2),69)                                01615019
         Call qMsg left(POVILINE(,8),69)                                01615119
         Do l = 1 to Line.0                                             01615216
            Call qMsg Line.l                                            01615319
            End                                                         01615416
         End                                                            01615516
      Else Do                                                           01615616
         Token = '-- No current Printrequests ' copies('-',69)          01615719
         Call qMsg left(Token, 69)                                      01615819
         End                                                            01615916
      End                                                               01616016
   Else Do                                                              01616116
      Call qBuffer                                                      01616216
      Call qMsg E 'Cannot access Current Printrequests'                 01616316
      MAXCC = 4                                                         01616416
      End                                                               01616516
                                                                        01616616
   Return                                                               01616816
                                                                        01616916
                                                                        01617016
GetPrtStat:                                                             01617116
                                                                        01617216
   Call POVITYPE 'HOME', '=5.P'                                         01617716
   Call POVIKEY 'ENTER'                                                 01617816
   Header = POVILINE(,2)                                                01617916
   Token = 'DEVICE STATUSANZEIGE'                                       01618016
   If pos(Token, translate(Header)) > 0 Then Do                         01618116
      Call POVITYPE 'HOME', 'L'PrinterName                              01619016
      Call POVIKEY 'ENTER'                                              01619116
      Status = POVILINE(,7)                                             01619216
      If pos(PrinterName, translate(left(Status,16))) > 0 Then Do       01619316
         Call qMsg left(Header, 69)                                     01619419
         Call qMsg substr(POVILINE(,6), 7, 69)                          01619519
         Call qMsg substr(Status, 7, 69)                                01619619
         End                                                            01621316
      Else do                                                           01621416
         Call qBuffer                                                   01621516
         Call qMsg E PrinterName ,                                      01621616
                   'not found in Device Status of' CicsJob              01621716
         MAXCC = 8                                                      01621816
         End                                                            01621916
      End                                                               01622016
   Else Do                                                              01622116
      Call qBuffer                                                      01622819
      Call qMsg E 'Cannot access Device Status'                         01622919
      MAXCC = 8                                                         01623019
      End                                                               01623216
   Return                                                               01623316
                                                                        01623416
                                                                        01623516
SendLprCommand:                                                         01623616
                                                                        01623716
   MAXCC = 0                                                            01623816
   TsoAppl = "TSO"                                                      01623916
   E = Src.Exec':  ('TsoAppl') '                                        01624016
   RC = POVISEL(TsoAppl, TsoAppl, 'RECONNECT(Y)')                       01624116
   If RC <= 4 Then Do                                                   01624216
      Command = 'lpr lib.data(hello) at ',                              01624316
                 ServerName 'Printer' QueueName TraceOpt                01624416
      Call POVIKEY 'CLEAR'                                              01624516
      Call POVITYPE 'HOME', Command                                     01624616
      Call POVIKEY 'ENTER'                                              01624716
                                                                        01624816
      Call PressEnter                                                   01624916
                                                                        01625016
      Call POVIKEY 'CLEAR'                                              01625116
/*    Call POVITYPE 'HERE','LOGOFF'                                     01625216
      Call POVIKEY 'ENTER'                                              01625316
      "WAIT SECONDS(2)"*/                                               01625416
      Call POVIEND                                                      01625516
      End                                                               01625616
   Else Do                                                              01625716
      MAXCC = RC                                                        01625816
      Call qMsg E 'POVI logon failed for applid' TsoAppl 'RC='RC        01625923
      End                                                               01626016
                                                                        01626116
   Return                                                               01626216
                                                                        01626316
                                                                        01626416
PressEnter: Procedure Expose Msg.                                       01626516
                                                                        01626616
   Call POVIKEY 'ENTER'                                                 01626716
   Call 'GLBVGET' 'LINE#'                                               01626816
   Do i = 1 to line#                                                    01626916
      Call 'GLBVGET' 'LINE'i, 'NOTRUNC'                                 01627016
      line = value('LINE'i)                                             01627116
      Select                                                            01627216
         When line = 'READY' Then Return                                01627316
         When line = '***' Then Call PressEnter                         01627416
         Otherwise Do                                                   01627516
            Call 'GLBVGET' 'LINE'i, 'NOTRUNC'                           01627616
            Call qMsg left(line,132)                                    01627716
            End                                                         01627816
         End                                                            01627916
      End                                                               01628016
   Return                                                               01628116
                                                                        01628216
                                                                        01628316
/*%INCLUDE AO$BTCH */                                                   01629016
/*%INCLUDE AO$ERROR */                                                  01630016
