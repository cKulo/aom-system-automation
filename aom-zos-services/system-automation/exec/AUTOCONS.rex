/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.16  2005.03.01   08:45:42.107199 */             00003116
/*                                                                      00004000
<help>                                                                  00005011
                                                                        00006200
IEA099A JOBNAME= NET      ASID= 0066 HAS REACHED THE WTO BUFFER LIMIT   00006302
D C,B AUTOMATICALLY ISSUED BY MVS FOR WTO BUFFER SHORTAGE               00006402
D EMCS,ST=B,L=Z AUTOMATICALLY ISSUED BY MVS FOR WTO BUFFER SHORTAGE     00006502
*IEE141A MASTER AND ALL ALTERNATES UNAVAILABLE, REASON=IOER 477         00006615
 ISSUE VARY MSTCONS OR LOG ON TO A MASTER AUTHORITY SMCS CONSOLE        00006715
                                                                        00006802
</help>                                                                 00006911
*/                                                                      00007000
/*%INCLUDE AO$EXC */                                                    00007100
/*%INCLUDE AO$TRACE */                                                  00007200
/*%INCLUDE AO$ARG */                                                    00007300
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009001
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009201
activity = space(arg1 arg2)                                             00009301
                                                                        00009400
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'                             00009501
                                                                        00009600
If AOTTYPE = 'WTO' Then Do                                              00009706
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009801
                         Else Parse Var AOTEXT msgid .                  00009901
   Select                                                               00010001
      When msgid = 'IEA230E'  Then Call WTOShortage                     00020001
      When msgid = 'IEA231A'  Then Call WTOShortage                     00020101
      When msgid = 'IEA232I'  Then Call WTOShortageRelieved             00020201
                                                                        00020301
      When msgid = 'IEA654A'  Then Call WTOshortage                     00020401
      When msgid = 'IEA405E'  Then Call WTOShortage                     00020501
      When msgid = 'IEA404A'  Then Call WTOShortage                     00020601
      When msgid = 'IEA406I'  Then Call WTOShortageRelieved             00020701
      When msgid = 'IEE501I'  Then Call ReActivateConsole               00020808
      Otherwise                                                         00020908
      End                                                               00021008
   End                                                                  00021108
                                                                        00021208
If AOTTYPE = 'CMD',                                                     00021308
 ! AOTTYPE = 'TOD' Then Do                                              00022006
                                                                        00022111
   Select                                                               00023001
/*%INCLUDE AO$HELP */                                                   00023111
                                                                        00023211
      When activity = 'START' Then Do                                   00024001
         RC = SHARVDEL("SYSTEM", "RSV."Src.Exec".")                     00024103
         "TRAP DEL("Src.TrapId"*)"                                      00025005
                                                                        00026000
/*                                                                      00026100
IEA230E WTOR BUFFER SHORTAGE. 80% FULL                                  00026200
*/                                                                      00026500
         "TRAP ADD("Src.TrapId"IEA230E)",                               00026605
          "WTO('IEA230E *')",                                           00026700
          "ACTION('EX "Src.Exec"')",                                    00026800
          "LOG",                                                        00026900
          "ENABLE"                                                      00027000
                                                                        00032000
/*                                                                      00032100
IEA231A SEVERE WTOR BUFFER SHORTAGE. 100% FULL                          00032200
*/                                                                      00032300
         "TRAP ADD("Src.TrapId"IEA231A)",                               00032405
          "WTO('IEA231A *')",                                           00032500
          "ACTION('EX "Src.Exec"')",                                    00032600
          "LOG",                                                        00032700
          "ENABLE"                                                      00032800
                                                                        00032900
/*                                                                      00033000
IEA232I WTOR BUFFER SHORTAGE RELIEVED                                   00033100
*/                                                                      00033200
         "TRAP ADD("Src.TrapId"IEA232I)",                               00033305
          "WTO('IEA232I *')",                                           00033400
          "ACTION('EX "Src.Exec"')",                                    00033500
          "LOG",                                                        00033600
          "ENABLE"                                                      00033700
                                                                        00033800
/*                                                                      00033900
IEA654A WTO BUFFER SHORTAGE ON SYSTEM sysname1 IS AFFECTING MESSAGES ON 00034000
       SYSTEM sysname2                                                  00034100
*/                                                                      00034200
         "TRAP ADD("Src.TrapId"IEA654A)",                               00034305
          "WTO('IEA654A *')",                                           00034400
          "ACTION('EX "Src.Exec"')",                                    00034500
          "LOG",                                                        00034600
          "ENABLE"                                                      00034700
                                                                        00034800
/*                                                                      00034900
IEA405E WTO BUFFER SHORTAGE - 80% FULL                                  00035000
*/                                                                      00035100
         "TRAP ADD("Src.TrapId"IEA405E)",                               00035205
          "WTO('IEA405E *')",                                           00035300
          "ACTION('EX "Src.Exec"')",                                    00035400
          "LOG",                                                        00035500
          "ENABLE"                                                      00035600
                                                                        00035700
/*                                                                      00035800
IEA404A SEVERE WTO BUFFER SHORTAGE - 100% FULL                          00035900
*/                                                                      00036000
         "TRAP ADD("Src.TrapId"IEA404A)",                               00036105
          "WTO('IEA404A *')",                                           00036200
          "ACTION('EX "Src.Exec"')",                                    00036300
          "LOG",                                                        00036400
          "ENABLE"                                                      00036500
                                                                        00036600
/*                                                                      00036700
IEA406I WTO BUFFER SHORTAGE RELIEVED                                    00036800
*/                                                                      00036900
         "TRAP ADD("Src.TrapId"IEA406I)",                               00037005
          "WTO('IEA406I *')",                                           00037100
          "ACTION('EX "Src.Exec"')",                                    00037200
          "LOG",                                                        00037300
          "ENABLE"                                                      00037400
                                                                        00037500
/*                                                                      00037608
IEE501I CONSOLE CONSCB10 FAILED, REASON=IOER  .  ALL ALTERNATES         00037908
        UNAVAILABLE, CONSOLE IS NOT SWITCHED                            00038008
*/                                                                      00038308
         "TRAP ADD("Src.TrapId"IEE501I)",                               00038408
          "WTO('IEE501I * REASON=IOER *')",                             00038508
          "ACTION('EX "Src.Exec"')",                                    00038608
          "LOG",                                                        00038708
          "ENABLE"                                                      00038808
                                                                        00038908
         End                                                            00039008
                                                                        00039108
      When activity = 'VARY CONSOLE' Then Do                            00039208
         Call VaryConsole                                               00039308
         End                                                            00039408
                                                                        00039508
      When activity = 'RECOVER' Then Do                                 00039608
         Parse Upper Var Arg . . Dev Cid Pass Retry                     00039708
         Select                                                         00039808
            When Pass = 1 Then Do                                       00039908
               "OPER 'K S,RTME=001,DEL=RD,L="Cid"'"                     00040008
               "OPER 'K E,D,L="Cid"'"                                   00040108
               "OPER 'K A,NONE,L="Cid"'"                                00040208
               End                                                      00040308
            When Pass = 2 Then Do                                       00040408
               "OPER 'K S,RTME=001,DEL=R,L="Cid"'"                      00040508
               "OPER 'K E,D,L="Cid"'"                                   00040608
               "OPER 'K A,NONE,L="Cid"'"                                00040708
               End                                                      00040808
            When Pass = 3 Then Do                                       00040908
               "OPER 'K Q,L="Cid"'"                                     00041008
               End                                                      00041108
            Otherwise                                                   00041208
            End                                                         00041308
                                                                        00041408
         SrcExec = Src.Exec                                             00041508
         RSV.SrcExec.CIDS = ""                                          00041608
         RC = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT')       00041708
         RC = SHARVGET("SYSTEM", "RSV."Src.Exec".CIDS")                 00041808
         RSV.SrcExec.CIDS = RSV.SrcExec.CIDS Cid                        00041908
         RC = SHARVPUT("SYSTEM", "RSV."Src.Exec".CIDS")                 00042008
         RC = dequeue('AFOPER', Src.Exec, 'STEP')                       00042108
                                                                        00042208
         If Pass < 3 Then Do                                            00042308
            Pass = Pass + 1                                             00042408
            "TRAP ADD("Src.TrapId"RECOVER"Dev"PASS"Pass")",             00042508
              "TOD("time('S') + Retry")",                               00042608
              "ENABLE",                                                 00042708
              "ACTION('EX "Src.Exec" ",                                 00042808
                          "''RECOVER . "Dev Cid Pass Retry"'''"         00042908
            End                                                         00043008
         End                                                            00043108
                                                                        00043208
      When activity = 'TEST 1' Then Do                                  00043308
         Call WTOShortage                                               00043408
         End                                                            00043508
                                                                        00043608
      When activity = 'TEST 2' Then Do                                  00043708
         Call WTOShortageRelieved                                       00043808
         End                                                            00043908
                                                                        00044008
      When activity = 'STOP' Then Do                                    00044108
         RC = SHARVDEL("SYSTEM", "RSV."Src.Exec".")                     00044208
         "TRAP DEL("Src.TrapId"*)"                                      00044308
         End                                                            00044408
                                                                        00044508
      Otherwise                                                         00044608
/*%INCLUDE AO$EVENT */                                                  00044710
      End                                                               00044808
   End                                                                  00044908
                                                                        00045008
/*%INCLUDE AO$INFO */                                                   00045111
Return                                                                  00045208
                                                                        00045308
                                                                        00045408
                                                                        00045508
VaryConsole: Procedure expose Src.                                      00045608
                                                                        00045708
/* rc = REDIRECT("line.", "*")                                          00045808
   "OPER 'D C' RESP"                                                    00045908
                                                                        00046008
   do i = 1 to line.0                                                   00046108
      end*/                                                             00046208
   call SYSVGET 'AOSYSID'                                               00046308
   Select                                                               00046408
      When AOSYSID = 'SY1' then do                                      00046508
         c.1 = 'CA10'                                                   00046608
         c.2 = 'CA11'                                                   00046708
         c.3 = 'CA12'                                                   00046814
         c.0 = 3                                                        00046908
         end                                                            00047008
      When AOSYSID = 'SY2' then do                                      00047108
         c.1 = 'CB10'                                                   00047208
         c.2 = 'CB11'                                                   00047308
         c.3 = 'CB12'                                                   00047414
         c.0 = 3                                                        00047508
         end                                                            00047608
      When AOSYSID = 'SY3' then do                                      00047708
         c.1 = 'CB20'                                                   00047813
         c.2 = 'CB21'                                                   00047913
         c.0 = 2                                                        00048008
         end                                                            00048108
      When AOSYSID = 'SY4' then do                                      00048208
         c.1 = 'CB20'                                                   00048308
         c.2 = 'CB21'                                                   00048408
         c.0 = 2                                                        00048508
         end                                                            00048608
      When AOSYSID = 'SY5' then do                                      00048708
         c.1 = 'CA30'                                                   00048808
         c.2 = 'CA31'                                                   00048908
         c.0 = 2                                                        00049008
         end                                                            00049108
      otherwise                                                         00049208
      c.0 = 0                                                           00049308
      end                                                               00049408
   Do i = 1 To c.0                                                      00049508
      "OPER 'V "c.i",CONSOLE'"                                          00049608
      end                                                               00049708
   Return                                                               00049808
                                                                        00049908
                                                                        00050008
                                                                        00050108
WTOShortage: Procedure expose Src.                                      00050208
                                                                        00050308
   Retry = 60   /* seconds */                                           00050408
                                                                        00050508
   RC = REDIRECT("line.", "*")                                          00050608
   "OPER 'D C,B' RESP"                                                  00050708
                                                                        00050808
   Do i = 1 To line.0                                                   00050908
      Parse Var line.i cons cid 'COND=' cond 'AUTH=' auth 'NBUF=' nbuf .00051008
      cond = space(cond)                                                00051108
      Select                                                            00051208
         When cond = 'A' ,                                              00051308
           !  cond = 'M' Then Do                                        00051408
            Parse Var cons consname '/' altname                         00051508
            nbuf = space(nbuf)                                          00051608
                                                                        00051708
            If nbuf < 100 Then Iterate                                  00051808
                                                                        00051908
            i = i+1                                                     00052008
            Parse Var line.i dev 'AREA=' area 'MFORM=' mform .          00052108
            dev = space(dev)                                            00052208
            i = i+1                                                     00052308
            Parse Var line.i sysname 'DEL=' del 'RTME=' rtme .          00052408
            sysname = space(sysname)                                    00052508
            del = space(del)                                            00052608
            rtme = space(rtme)                                          00052708
            If rtme = '1/4' Then rtme = 0.25                            00052808
            If rtme = '1/2' Then rtme = 0.5                             00052908
                                                                        00053008
            Select                                                      00053108
               When del = 'RD' Then Pass = 2                            00053208
               When del = 'R' & rtme > 1 Then Pass = 2                  00053308
               When del = 'R' & rtme <= 1 Then Pass = 3                 00053408
               Otherwise                                                00053508
               Pass = 1                                                 00053608
               End                                                      00053708
                                                                        00053808
            "TRAP ADD("Src.TrapId"RECOVER"Dev"PASS"Pass")",             00053908
              "TOD(*)",                                                 00054008
              "ENABLE",                                                 00054108
              "ACTION('EX "Src.Exec" ",                                 00054208
                          " ''RECOVER . "Dev Cid Pass Retry"''')"       00054308
            End                                                         00054408
         Otherwise                                                      00054508
         Iterate                                                        00054608
         End                                                            00054708
      End                                                               00054808
   Return                                                               00054908
                                                                        00055008
                                                                        00055108
WTOShortageRelieved: Procedure expose Src.                              00055208
                                                                        00055308
   "TRAP DEL("Src.TrapId"RECOVER*)"                                     00055408
   RC = SHARVGET("SYSTEM", "RSV."Src.Exec".CIDS")                       00055508
   If RC = 0 Then Do                                                    00055608
      cids = value("RSV."Src.Exec".CIDS")                               00055708
      Do i = 1 to words(cids)                                           00055808
         cid = word(cids,i)                                             00055908
         "OPER 'K S,RTME=001,DEL=RD,L="Cid"'"                           00056008
         "OPER 'K A,15,L="Cid"'"                                        00056108
         End                                                            00056208
      RC = SHARVDEL("SYSTEM", "RSV."Src.Exec".CIDS")                    00056308
      End                                                               00057001
   Return                                                               00060001
                                                                        00064701
                                                                        00064808
ReActivateConsole: Procedure expose Src. AOTEXT                         00064908
                                                                        00067208
   Parse Var AOTEXT msgid . ConsName .                                  00067308
                                                                        00067408
   RC = enqueue('AFOPER', Src.Exec'REACT'ConsName,,                     00067512
                          'STEP', 'EXCL', 'USE')                        00067611
   If RC <> 0 Then Do                                                   00067711
      Queue "++" Src.Exec": Console automation already active for",     00067812
                           "console" ConsName                           00067912
      Queue "++" Src.Exec": Enqueue return code was" RC                 00068012
      Return                                                            00068211
      End                                                               00068311
                                                                        00068411
   RSVq = "RSV."Src.Exec".CN."ConsName                                  00068511
   RSV.RSVq.RETRY = 0                                                   00068611
   RC = SHARVGET("SYSTEM", "RSV."RSVq".RETRY")                          00068811
   IF RSV.RSVq.RETRY >= 5 Then Do                                       00068911
      Queue "++" Src.Exec": Retry limit exceeded for",                  00069012
                           "console" ConsName                           00069112
      Return                                                            00069211
      End                                                               00069311
                                                                        00069411
   RSV.RSVq.RETRY = RSV.RSVq.RETRY + 1                                  00069511
   RC = SHARVPUT("SYSTEM", "RSV."RSVq".RETRY")                          00069611
                                                                        00069711
   "WAIT SECONDS(20)"                                                   00069811
                                                                        00069911
   "WAIT WTO('IEE501I CONSOLE" ConsName "*')",                          00070011
        "AFTER('OPER ''V CN("ConsName"),ONLINE''')",                    00070111
        "SYSID(&AOSYSID)",                                              00070211
        "SECONDS(20)"                                                   00070311
                                                                        00070411
   RC = GLBVGET('AOCASE')                                               00070511
                                                                        00070611
   Select                                                               00070711
      When AOCASE = 11 Then Do   /* time out */                         00070811
         /* No error message received, check console status             00071011
            N   Inactive console.                                       00072311
                                                                        00072411
            N,P In the process of becoming a non-active console.        00072611
                This condition will be indicated only when the          00072711
                console is active on the system where the command       00072811
                is processing.                                          00072911
*/                                                                      00074011
         RC = REDIRECT("line.", "*")                                    00074111
         "OPER 'D C,CN="ConsName"' RESP"                                00074211
                                                                        00074311
         Do i = 1 To line.0                                             00074411
            Parse Var line.i cons cid 'COND=' cond 'AUTH=' .            00074511
            cond = space(cond)                                          00074711
                                                                        00074811
            If cond = '' Then Iterate                                   00074911
                                                                        00075011
            If pos('N', cond) > 0 Then Do                               00079211
               Queue "++" Src.Exec": Console automation failed for",    00079312
                                    "console" ConsName                  00079412
               Queue "++" Src.Exec": Console is inactive again"         00079512
                                                                        00079611
               "TRAP ADD("Src.TrapId"VCN"ConsName")",                   00080111
                          "TOD("ZSECONDS(60)")",                        00080212
                          "INTERVAL(1) MATCHLIM(2)",                    00080312
                          "ALTACT('TRAP DELETE(&&AOTRAP)')",            00080416
                          "ENABLE LOG",                                 00080511
                          "ACTION('OPER ''V CN("ConsName"),ONLINE''')"  00080611
               End                                                      00080711
            Else Do                                                     00080811
               RC = SHARVDEL("SYSTEM", "RSV."RSVq".RETRY")              00081111
               Leave                                                    00081311
               End                                                      00081411
            End                                                         00081511
         End                                                            00081611
      Otherwise                                                         00081711
      Queue "++" Src.Exec": Console activation failed for",             00081812
                           "console" ConsName                           00081912
      Queue "++" Src.Exec": Please check console hard- and software"    00082012
      Queue "++" Src.Exec":     or the IBM 2174 Communication",         00082212
                           "Controller"                                 00082312
      End                                                               00082512
                                                                        00082612
   Return                                                               00082712
                                                                        00082812
/*%INCLUDE AO$ERROR */                                                  00083011
                                                                        00090000
