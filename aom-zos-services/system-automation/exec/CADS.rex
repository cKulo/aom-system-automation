/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021002
/*%Copyright All Rights Reserved.  */                                   00022000
/*%Copyright Version 01.44  2008.09.16   13:44:35.047213 */             00022143
/*                                                                      00022212
<help>                                                                  00022312
                                                                        00022412
   CADS                                                                 00022512
   designed for AO/Batch from System Automation, by Christian Kulovits  00022612
                                                                        00022712
   CA-Dispatch is a report distribution management system. It manages   00022812
   report production and distribution from the moment the report is     00022912
   planned to the time the printed report is dropped in the end user's  00023012
   mailbox. CA-Dispatch takes the report management information you     00023112
   enter into the database and uses it to control the report production 00023212
   process.                                                             00023312
                                                                        00023412
   arg3    Instance Id, eg I1, I2, ...                                  00023540
                                                                        00023612
   Available Activities                                                 00023912
                                                                        00024712
     START                                                              00024812
     START   SUCCESS        setup automation and monitoring             00024917
     START   VTAM           /99,99dcmt vary line VTMSYS01 disconnect    00025020
     STOP                                                               00025220
     STOP    EXTRACT        MODE(CONSOLE/JOB/POVI)                      00025320
     STOP    ARCHIVE        MODE(CONSOLE/JOB/POVI)                      00025420
     RELEASE BUNDLE                                                     00025620
     SHOW    RETENTION                                                  00025740
     DELETE  RETENTION                                                  00025840
     CLEANUP RETENTION                                                  00025940
                                                                        00026012
     mfg Kulovits/ITSOC                                                 00026319
                                                                        00026412
</help>                                                                 00026512
*/                                                                      00026612
                                                                        00026700
/*%INCLUDE AO$EXC */                                                    00026802
/*%INCLUDE AO$TRACE */                                                  00026904
/*%INCLUDE AO$ARG */                                                    00027002
                                                                        00027100
Parse Upper Var Arg arg1 arg2 arg3 arg4 arg5                            00027238
                                                                        00027300
If arg2 = '.' Then arg2 = ''                                            00027406
activity = space(arg1 arg2)                                             00027506
                                                                        00027600
If arg3 = '.' Then arg3 = ''                                            00027726
Suffix = arg3                                                           00027823
JobName = "CADS"Suffix                                                  00027924
Src.Resource = JobName                                                  00028024
/*%INCLUDE AO$TRPID */                                                  00028124
                                                                        00028223
Select                                                                  00028335
   When Suffix = 'I1' Then SPLx = 'SPLA'                                00028435
   When Suffix = 'I2' Then SPLx = 'SPLB'                                00028535
   Otherwise                                                            00028635
   SPLx = ''                                                            00028735
   End                                                                  00028835
                                                                        00028935
Call SYSVGET 'AOSYSID'                                                  00029035
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOTIME'                     00029135
                                                                        00029235
MAXCC = 0                                                               00029335
                                                                        00029435
If AOTTYPE = 'WTO' Then Do                                              00029535
                                                                        00029635
   RC = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT')             00029735
                                                                        00029835
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . AOTEXT                 00029935
   Parse Var AOTEXT msgid .                                             00030035
   If length(msgid) <= 4 Then Do                                        00030135
      Parse Var AOTEXT V AOTEXT                                         00030235
      Parse Var AOTEXT msgid .                                          00030335
      End                                                               00030435
                                                                        00030535
   Select                                                               00030635
      When msgid = 'DC980086' Then Call StopIdleTaskPovi word(AOTEXT,3) 00030735
      When msgid = 'DC980087' Then Call StopIdleTaskPovi 'EXTRACT'      00030835
      Otherwise                                                         00030935
      End                                                               00031035
   End                                                                  00031135
                                                                        00031235
If AOTTYPE = 'CMD',                                                     00031335
 ! AOTTYPE = 'TOD' Then Do                                              00031435
                                                                        00031535
   Parse Var arg4 arg4 'MODE(' ProcMode ')'                             00031635
   Select                                                               00031735
      When abbrev('JOB',ProcMode) Then ProcMode = 'Job'                 00031835
      When abbrev('POVI',ProcMode) Then ProcMode = 'Povi'               00031935
      When abbrev('CONSOLE',ProcMode) Then ProcMode = 'Console'         00032035
      Otherwise                                                         00032135
      ProcMode = 'Povi'                                                 00032235
      End                                                               00032335
                                                                        00032435
   Select                                                               00032535
   /*%INCLUDE AO$HELP */                                                00032635
      When activity = 'START' Then Do                                   00032735
         "TRAP DEL("Src.TrapId"*)"                                      00033025
         "OPER 'S "JobName"'"                                           00036017
         End                                                            00036111
                                                                        00036211
      When activity = 'START SUCCESS' Then Do                           00036317
         "OPER 'F "SPLx",START ALL,SAPI'"                               00036436
         "TRAP DEL("Src.TrapId"*)"                                      00037035
/*                                                                      00037135
    DC980086 ARCHIVE HAS BEEN IDLE FOR    5 MINUTES    r5.1             00037235
    DC980086 Archive Has Been Idle For   45 Minutes    r11              00037335
*/                                                                      00037435
         "TRAP ADD("Src.TrapId"DC980086)",                              00037535
          "WTO('DS?? DC980086 *')",                                     00037635
          "JOBNAME("JobName")",                                         00037735
          "ACTION('EX "Src.Exec" ''. . "Suffix"''')",                   00037835
          "LOG",                                                        00037935
          "ENABLE"                                                      00038035
                                                                        00038135
/*                                                                      00038332
    DC980087 EXTRACT HAS BEEN IDLE FOR    5 MINUTES     r5.1            00038432
    DC980087 Extract Has Been Idle For  145 Minutes     r11             00038532
*/                                                                      00038632
         "TRAP ADD("Src.TrapId"DC980087A)",                             00038734
          "WTO('DS?? DC980087 *')",                                     00038834
          "JOBNAME("JobName")",                                         00038932
          "ACTION('EX "Src.Exec" ''. . "Suffix"''')",                   00039032
          "LOG",                                                        00039132
          "ENABLE"                                                      00039232
                                                                        00039332
         "TRAP ADD("Src.TrapId"DC980087B)",                             00039434
          "WTO('DC980087 *')",                                          00039534
          "JOBNAME("JobName")",                                         00039634
          "ACTION('EX "Src.Exec" ''. . "Suffix"''')",                   00039734
          "LOG",                                                        00039834
          "ENABLE"                                                      00039934
                                                                        00040034
         StartTime = '05:30:00'                                         00040134
         EndTime = '16:00:00'                                           00040234
         If zbetween(seconds(AOTIME),,                                  00040334
                     seconds(StartTime),,                               00040434
                     seconds(EndTime)) > 0,                             00040534
            Then TrapStatus = 'ENABLE'                                  00040634
            Else TrapStatus = 'DISABLE'                                 00040734
                                                                        00040834
         "TRAP ADD("Src.TrapId"RELEASEBUNDLE)",                         00040934
          "TOD("StartTime") INTERVAL(01:00:00)",                        00041034
          "ACTION('EX "Src.Exec" ''RELEASE BUNDLE "Suffix"''')",        00041134
          "LOG",                                                        00041234
          TrapStatus                                                    00041334
                                                                        00041434
         "TRAP ADD("Src.TrapId"RELEASEBUNDLEENA)",                      00041534
          "TOD("HHMMSS(seconds(StartTime)-15)") INTERVAL(24:00:00)",    00041634
          "ACTION('TRAP ENABLE("Src.TrapId"RELEASEBUNDLE)')",           00041734
          "LOG",                                                        00041834
          "ENABLE"                                                      00041934
                                                                        00042034
         "TRAP ADD("Src.TrapId"RELEASEBUNDLEDIS)",                      00042134
          "TOD("HHMMSS(seconds(EndTime)+15)") INTERVAL(24:00:00)",      00042234
          "ACTION('TRAP DISABLE("Src.TrapId"RELEASEBUNDLE)')",          00042334
          "LOG",                                                        00042434
          "ENABLE"                                                      00042534
         End                                                            00042634
                                                                        00042734
      When activity = 'START VTAM' Then Do                              00042834
         End                                                            00042934
                                                                        00043034
      When activity = 'STOP' Then Do                                    00043134
         "TRAP DEL("Src.TrapId"*)"                                      00043234
         "OPER 'F "SPLx",STOP ALL'"                                     00043336
         ReplyId = repid(JobName)                                       00044535
         If ReplyId <> '' Then "OPER 'R "ReplyId",99STOPCADS'"          00044635
                          Else Call INFO "WTOR missing for STC" JobName 00044735
         End                                                            00044835
                                                                        00044935
      When activity = 'STOP ARCHIVE' Then Do                            00045035
         Interpret "Call StopIdleTask"ProcMode "'ARCHIVE'"              00045135
         End                                                            00045235
                                                                        00045335
      When activity = 'STOP EXTRACT' Then Do                            00045435
         Interpret "Call StopIdleTask"ProcMode "'EXTRACT'"              00045535
         End                                                            00045635
                                                                        00045735
      When activity = 'RELEASE BUNDLE' Then Do                          00045835
         Call ReleaseBundlePovi                                         00045935
         End                                                            00046035
                                                                        00046135
      When activity = 'DELETE RETENTION' Then Do                        00046237
         Call HandleRetention 'D', arg4, arg5                           00046338
         End                                                            00046437
                                                                        00046537
      When activity = 'SHOW RETENTION' Then Do                          00046638
         Call HandleRetention 'S', arg4, arg5                           00046738
         End                                                            00046838
                                                                        00046938
      When activity = 'CLEANUP RETENTION' Then Do                       00047040
         Call CleanupRetention                                          00047140
         End                                                            00047240
                                                                        00047340
      Otherwise                                                         00047440
   /*%INCLUDE AO$EVENT */                                               00047540
      End                                                               00047640
   End                                                                  00047740
                                                                        00047840
If Src.Mode = 'COMMAND' Then Do                                         00047940
/*%INCLUDE AO$INFO */                                                   00048040
   End                                                                  00048140
Return MAXCC                                                            00048240
                                                                        00049040
                                                                        00057836
StopIdleTaskConsole:                                                    00057936
                                                                        00058036
   Parse Arg TaskId                                                     00058136
                                                                        00058236
   RC = SHARVGET("SYSTEM",value("AOM.RACF."))                           00058336
                                                                        00058436
   ReplyId = repid(JobName)                                             00058536
   If ReplyId <> '' Then Do                                             00058636
                                                                        00058736
      "WAIT WTO('DS?? DC074100 V1 T0 ^?')",                             00058836
           "AFTER('OPER ''R "ReplyId",99HI",                            00058936
            AOM.RACF.Userid AOM.RACF.PAssword"''')",                    00059036
           "JOBNAME("JobName")",                                        00059136
           "SECONDS(120)"                                               00059236
                                                                        00059336
      RC = GLBVGET('AOCASE')                                            00059436
      If AOCASE = 1 Then Do                                             00059536
         ReplyId = repid(JobName)                                       00059636
         "WAIT WTO('DS?? DC074100 V1 T0 ^?')",                          00059736
              "AFTER('OPER ''R "ReplyId",99E "TaskId"''')",             00059836
              "JOBNAME("JobName")",                                     00059936
              "SECONDS(120)"                                            00060036
                                                                        00060136
         ReplyId = repid(JobName)                                       00060236
         "WAIT WTO('DS?? DC074100 V1 T0 ^?')",                          00060336
              "AFTER('OPER ''R "ReplyId",99BYE''')",                    00060436
              "JOBNAME("JobName")",                                     00060536
              "SECONDS(120)"                                            00060636
         MAXCC = 0                                                      00060736
         End                                                            00060836
      End                                                               00060936
   Else Do                                                              00061036
      Queue 'No WTOR outstanding for STC' JobName                       00061136
      MAXCC = 8                                                         00061236
      End                                                               00061336
   Return                                                               00061436
                                                                        00061536
                                                                        00061636
StopIdleTaskJob:                                                        00061736
                                                                        00061836
   Parse Arg TaskId                                                     00061936
                                                                        00062036
   RC = SHARVGET("SYSTEM",value("AOM.RACF."))                           00062136
                                                                        00062236
   RC = max(ENQUEUE('DDNAME','SYSIPT','STEP','EXCL','WAIT'),,           00062336
            ENQUEUE('DDNAME','SYSLST','STEP','EXCL','WAIT'),,           00062436
            ENQUEUE('DDNAME','CAICTL','STEP','EXCL','WAIT'))            00062536
   If RC = 0 Then Do                                                    00062636
      Signal Off Error                                                  00062736
      "FREE FILE(SYSIPT)"                                               00062836
      "ALLOC DDNAME(SYSIPT) DSN('&&SYSIPT')",                           00062936
            "NEW SPACE(1,1) TRACKS UNIT(VIO)",                          00063036
            "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(240)"               00063136
                                                                        00063236
      Queue 'SET OPTIONS NOECHO'                                        00063336
      Queue 'HI' AOM.RACF.Userid AOM.RACF.Password                      00063436
      Queue 'E' TaskId                                                  00063536
      Queue 'BYE'                                                       00063636
      Queue ''                                                          00063736
      Address MVS "EXECIO * DISKW SYSIPT (FINIS)"                       00063836
                                                                        00063936
      "FREE FILE(SYSLST)"                                               00064036
      "ALLOC DDNAME(SYSLST) DSN('&&SYSLST')",                           00064136
            "NEW SPACE(1,1) TRACKS UNIT(VIO)"                           00064236
                                                                        00064336
      "FREE FILE(CAICTL)"                                               00064436
      "ALLOC DDNAME(CAICTL) DSN('CAIM.DISP.SYSCTL') SHR"                00064536
                                                                        00064636
      "AFCALL UCFBAT"                                                   00064736
      MAXCC = RC                                                        00064836
                                                                        00064936
      Address MVS "EXECIO * DISKR SYSLST (STEM Line. FINIS)"            00065036
                                                                        00065136
      Do l = 1 To Line.0                                                00065236
         If pos(TaskId, Line.l) > 0 Then Do                             00065336
            Queue Line.l                                                00065436
            Leave                                                       00065536
            End                                                         00065636
         End                                                            00065736
                                                                        00065836
      FreeFiles:                                                        00065936
      "FREE DDNAME(SYSIPT)"                                             00066036
      "FREE DDNAME(SYSLST)"                                             00066136
      "FREE DDNAME(CAICTL)"                                             00066236
                                                                        00066336
      End                                                               00066436
   Else Do                                                              00066536
      Queue '++' Src.Exec ':  File Enqueue failed, RC='RC               00066636
      MAXCC = 12                                                        00066736
      End                                                               00066836
   Return                                                               00066936
                                                                        00067036
                                                                        00067136
StopIdleTaskPovi:                                                       00067236
                                                                        00067336
   Parse Arg TaskId                                                     00067436
                                                                        00067536
   MAXCC = 0                                                            00067636
   Msg.0 = 0                                                            00067736
   PoviAppl = JobName                                                   00067836
   E = '('PoviAppl') '                                                  00067936
   Command = 'E' TaskId                                                 00068036
                                                                        00068136
   RC = POVISEL(PoviAppl, PoviAppl)                                     00068236
   If RC = 0 Then Do                                                    00068336
      Call qMsg E Command                                               00068436
      Call POVITYPE 'HOME', Command                                     00068536
      Call POVIKEY 'ENTER'                                              00068636
                                                                        00068736
      Pattern.1 = "DC900279 * Ended"                                    00068836
      Pattern.2 = "DC900279 * is Not Active"                            00068936
/*    Pattern.3 = "SHUTDOWN OF *" TaskId "HAS BEEN COMPLETED"           00069036
      Pattern.4 = TaskId "IS NOT ACTIVE COMMAND REJECTED"     r5.1*/    00069136
      If POVIWAIT(1, 15, Pattern.1, Pattern.2) > 0 Then Do              00069236
         Call qMsg POVILINE(,1)                                         00069336
         MAXCC = 0                                                      00069436
         End                                                            00069536
      Else Do                                                           00069636
         Call qBuffer                                                   00069736
         Call qMsg E Command 'was not successful'                       00069836
         MAXCC = 8                                                      00069936
         End                                                            00070036
                                                                        00070136
      Call POVITYPE 'HOME','BYE'                                        00070236
      Call POVIKEY 'ENTER'                                              00070336
      "WAIT SECONDS(2)"                                                 00070436
      Call POVIEND                                                      00070536
      End                                                               00070636
                                                                        00070736
   Else Do                                                              00070836
      Call qBuffer                                                      00070936
      Call qMsg E 'POVI logon failed for applid' PoviAppl 'RC='RC       00071036
      MAXCC = 8                                                         00071136
      End                                                               00071236
                                                                        00071336
   Call WriteMsg                                                        00071436
   If MAXCC > 0 Then Call WriteErrorMsg                                 00071536
   Return                                                               00071636
                                                                        00071736
                                                                        00071836
ReleaseBundlePovi:                                                      00071936
                                                                        00072036
   MAXCC = 0                                                            00072136
   Msg.0 = 0                                                            00072236
   PoviAppl = JobName                                                   00072336
   E = '('PoviAppl') '                                                  00072436
                                                                        00072536
   RC = POVISEL(PoviAppl, PoviAppl)                                     00072636
   If RC = 0 Then Do                                                    00072836
      Call POVITYPE 'HOME', 'CA'                                        00072936
      Call POVIKEY 'ENTER'                                              00073036
      Nested = 1                                                        00073136
                                                                        00073236
      If pos('VRDMI000',POVILINE(,1)) > 0 Then Do                       00073336
         /* CA-Dispatch r5.1 Version Start */                           00073436
         If pos('CA-DISPATCH 5.1',POVILINE(,1)) > 0 Then Do             00073536
            Call POVITYPE 'HOME', '8'                                   00073636
            Call POVIKEY 'ENTER'                                        00073736
            Nested = Nested + 1                                         00073836
            If pos('VRDMI800',POVILINE(,1)) > 0 Then Do                 00073936
               Call POVITYPE 'HOME', 'X1'                               00074036
               Call POVIKEY 'ENTER'                                     00074136
               Nested = Nested + 1                                      00074236
               If pos('VRDMU820',POVILINE(,1)) > 0 Then Do              00074336
                  done = 0                                              00074436
                  b# = 0                                                00074536
                  Bundles = ''                                          00074636
                  Do While(done = 0)                                    00074736
                     Do l = 7 to 23 While(done = 0)                     00074836
                        Call GLBVGET value('LINE'l)                     00074936
                        Parse Value value('LINE'l),                     00075036
                              With '==> _ ' Bundle .,                   00075136
                                   '==>' . '==> ' time                  00075236
                        If Bundle >< '' Then Do                         00075336
                           If strip(time) > 1 Then Do                   00075436
                              Call POVITYPE 'ROW' l 'COL' 6, 'R'        00075536
                              If pos(Bundle,Bundles) = 0 Then Do        00075636
                                 Bundles = Bundles Bundle               00075736
                                 b# = b# + 1                            00075836
                                 End                                    00075936
                              End                                       00076036
                           End                                          00076136
                        Else done = 1                                   00076236
                        End                                             00076336
                     If b# > 0 Then Call POVIKEY 'ENTER'                00076436
                     If done = 0 Then Do                                00076536
                        "WAIT SECONDS(5)"                               00076636
                        Call POVIKEY 'ENTER'                            00076736
                        End                                             00076836
                     End                                                00076936
                  If b# > 0 Then Do                                     00077036
                     Call qMsg E b# left('bundles',5+min(2,b#)),        00077136
                                    'released'                          00077236
                     MAXCC = 0                                          00077336
                     End                                                00077436
                  Else Do                                               00077536
                     Call qMsg E 'There are no active bundles to',      00077636
                                 'release'                              00077736
                     MAXCC = 4                                          00077836
                     End                                                00077936
                  End                                                   00078036
               Else Do                                                  00078136
                  Call qBuffer                                          00078236
                  Call qMsg E 'Panel VRDMU820 match failed'             00078336
                  MAXCC = 8                                             00078436
                  End                                                   00078536
               End                                                      00078636
            Else Do                                                     00078736
               Call qBuffer                                             00078836
               Call qMsg E 'Panel VRDMI800 match failed'                00078936
               MAXCC = 8                                                00079036
               End                                                      00079136
            End                                                         00079236
         /* CA-Dispatch r5.1 Version End */                             00079336
                                                                        00079436
         /* CA-Dispatch r11 Version Start */                            00079536
         If pos('Output Management r11',POVILINE(,1)) > 0 Then Do       00079636
            Call POVITYPE 'HOME', '8'                                   00079736
            Call POVIKEY 'ENTER'                                        00079836
            Nested = Nested + 1                                         00079936
            If pos('VOPMI000',POVILINE(,1)) > 0 Then Do /* r11 */       00080036
               Call POVITYPE 'HOME', '3'                                00080136
               Call POVIKEY 'ENTER'                                     00080236
               Nested = Nested + 1                                      00080336
               End                                                      00080436
            If pos('VRDMI800',POVILINE(,1)) > 0 Then Do                 00080536
               Call POVITYPE 'HOME', '1'                                00080636
               Call POVIKEY 'ENTER'                                     00080736
               Nested = Nested + 1                                      00080836
               If pos('VRDMU820',POVILINE(,1)) > 0 Then Do              00080936
                  done = 0                                              00081036
                  b# = 0                                                00081136
                  Bundles = ''                                          00081236
                  Do While(done = 0)                                    00081336
                     Do l = 8 to 22 While(done = 0)                     00081436
                        Call GLBVGET value('LINE'l)                     00081536
                        Parse Value value('LINE'l),                     00081636
                              With 9 Bundle 18 . 66 time                00081736
                        If Bundle >< '' Then Do                         00081836
                           If strip(time) > 1 Then Do                   00081936
                              Call POVITYPE 'ROW' l 'COL' 6, 'R'        00082036
                              If pos(Bundle,Bundles) = 0 Then Do        00082136
                                 Bundles = Bundles Bundle               00082236
                                 b# = b# + 1                            00082336
                                 End                                    00082436
                              End                                       00082536
                           End                                          00082636
                        Else done = 1                                   00082736
                        End                                             00082836
                     If b# > 0 Then Call POVIKEY 'ENTER'                00082936
                     If done = 0 Then Do                                00083036
                        "WAIT SECONDS(5)"                               00083136
                        Call POVIKEY 'ENTER'                            00083236
                        End                                             00083336
                     End                                                00083436
                  If b# > 0 Then Do                                     00083536
                     Call qMsg E b# left('bundles',5+min(2,b#)),        00083636
                                         'released'                     00083736
                     MAXCC = 0                                          00083836
                     End                                                00083936
                  Else Do                                               00084036
                     Call qMsg E 'There are no active bundles to',      00084136
                                 'release'                              00084236
                     MAXCC = 4                                          00084336
                     End                                                00084436
                  End                                                   00084536
               Else Do                                                  00084636
                  Call qBuffer                                          00084736
                  Call qMsg E 'Panel VRDMU820 match failed'             00084836
                  MAXCC = 8                                             00084936
                  End                                                   00085036
               End                                                      00085136
            Else Do                                                     00085236
               Call qBuffer                                             00085336
               Call qMsg E 'Panel VRDMI800 match failed'                00085436
               MAXCC = 8                                                00085536
               End                                                      00085636
            End                                                         00085736
         /* CA-Dispatch r11 Version End */                              00085836
                                                                        00085936
         End                                                            00086036
                                                                        00086136
      Else Do                                                           00086236
         Call qBuffer                                                   00086336
         Call qMsg E 'Panel VRDMI000 match failed'                      00086436
         MAXCC = 8                                                      00086536
         End                                                            00086636
                                                                        00086736
      Do Nested                                                         00086836
         Call POVIKEY 'PF3'                                             00086936
         End                                                            00087036
                                                                        00087136
      Call POVITYPE 'HOME','BYE'                                        00087236
      Call POVIKEY 'ENTER'                                              00087336
      "WAIT SECONDS(2)"                                                 00087436
      Call POVIEND                                                      00087536
      End                                                               00087636
                                                                        00087736
   Else Do                                                              00087836
      Call qBuffer                                                      00087936
      Call qMsg E 'POVI logon failed for applid' PoviAppl', RC='RC      00088036
      MAXCC = 8                                                         00088136
      End                                                               00088236
                                                                        00088336
   Call WriteMsg                                                        00088436
   If MAXCC > 4 Then Call WriteErrorMsg                                 00088536
   Return                                                               00088636
                                                                        00088736
                                                                        00088837
HandleRetention:                                                        00088938
                                                                        00089037
   Parse Arg Option, sJobName, eJobName                                 00089138
                                                                        00089238
   If eJobName = '' Then eJobName = '99999999'                          00089338
   done = 0                                                             00089439
   sJobs = 0                                                            00089539
   dJobs = 0                                                            00089639
   eJobs = 0                                                            00089739
   gJobs = 0                                                            00089839
   dRetDays = 0                                                         00089938
   dRetGens = 0                                                         00090038
   MAXCC = 0                                                            00090138
   Msg.0 = 0                                                            00090238
   PoviAppl = JobName                                                   00090338
   E = '('PoviAppl') '                                                  00090438
                                                                        00090538
   RC = POVISEL(PoviAppl, PoviAppl)                                     00090638
   If RC = 0 Then Do                                                    00090738
      oLOG = log('ACTIVE')                                              00090839
      If oLOG = 'ON' & $TR = 'O' Then Call log('OFF')                   00090939
                                                                        00091039
      Call POVITYPE 'HOME', 'CA'                                        00091138
      Call POVIKEY 'ENTER'                                              00091238
      Nested = 1                                                        00091338
                                                                        00091438
      If pos('VRDMI000',POVILINE(,1)) > 0 Then Do                       00092039
         Call POVITYPE 'HOME', '9'                                      00096938
         Call POVIKEY 'ENTER'                                           00097038
         If pos('VSGMI100',POVILINE(,1)) > 0 Then Do                    00097238
            Call POVITYPE 'HOME', '1'                                   00097339
            Call POVIKEY 'ENTER'                                        00097438
            If pos('VSGMU110',POVILINE(,1)) > 0 Then Do                 00097639
               Parse Value POVILINE(,8) With 40 lGenJob 41 .            00097739
               Call POVIKEY 'PF3'                                       00098138
               End                                                      00098238
            Call POVITYPE 'HOME', '9'                                   00098339
            Call POVIKEY 'ENTER'                                        00098439
            If pos('VSGMU190',POVILINE(,1)) > 0 Then Do                 00098539
               Parse Value POVILINE(,18) With 66 dRetDays 69 .          00098639
               Parse Value POVILINE(,19) With 66 dRetGens 69 .          00098739
               dRetDays = strip(dRetDays)                               00098839
               dRetGens = strip(dRetGens)                               00098939
               Call POVIKEY 'PF3'                                       00099039
               End                                                      00099139
            Call POVIKEY 'PF3'                                          00099239
            End                                                         00099339
         Call qMsg E 'Ca-Dispatch Default Values:'                      00099439
         t = 'Generic Jobname Length                          (1-8) ==>'00099639
         Call qMsg E t'   'lGenJob                                      00099739
         t = 'Number Of Days To Hold MSGCLASS Online        (0-999) ==>'00099839
         Call qMsg E t right(dRetDays,3)                                00099939
         t = 'Number Of Generations To Hold MSGCLASS Online (0-999) ==>'00100039
         Call qMsg E t right(dRetGens,3)                                00100139
         Call qMsg E 'Jobname Range ==>' sJobName '-' eJobName          00100239
         End                                                            00100339
                                                                        00100439
      If pos('VRDMI000',POVILINE(,1)) > 0 Then Do                       00100539
         Call POVITYPE 'HOME', 'B'                                      00100639
         Call POVIKEY 'ENTER'                                           00100739
         Nested = Nested + 1                                            00100839
         If pos('VOVMI000',POVILINE(,1)) > 0 Then Do                    00100939
            Call POVITYPE 'HOME', '2'                                   00101039
            Call POVIKEY 'ENTER'                                        00101139
            Nested = Nested + 1                                         00101239
            If pos('VOVMI200',POVILINE(,1)) > 0 Then Do                 00101339
               If sJobName >< '' Then Do                                00101939
                  Call POVITYPE 'ROW' 5 'COL' 26, sJobName              00102039
                  Call POVIKEY 'ENTER'                                  00102139
                  End                                                   00102239
               cJobName = ''                                            00102339
               l1 = 9                                                   00102439
               Do While(done = 0)                                       00102539
                  Do l = l1 to 23 While(done = 0)                       00102639
                     Parse Value POVILINE(,l),                          00102739
                           With 10 JobName 18 .                         00102839
                     JobName = strip(JobName)                           00102939
                     GenJob = left(JobName,lGenJob)                     00103039
                     If JobName = '' !,                                 00103139
                        Jobname > eJobName Then Do                      00103239
                        done = 1                                        00103339
                        Leave                                           00103439
                        End                                             00103539
                     If JobName >< cJobName Then Do                     00103639
                        cJobName = JobName                              00103739
                        sJobs = sJobs + 1                               00103839
  Parse Value POVILINE(,l) With . /* for debugging only */              00104039
                        Call POVITYPE 'ROW' l 'COL' 6, 'X'              00104139
                        Call POVIKEY 'ENTER'                            00104239
                        Select                                          00104339
                           When Option = 'S' Then Do                    00104439
                              If ScanRet() = 0 Then Do                  00104539
                                 dJobs = dJobs + 1                      00104639
                                 Call qMsg E left(cJobName,8),          00104739
                                             "Days("jRetDays")",        00104839
                                             "Gens("jRetGens")"         00104939
                                 End                                    00105039
                              Else Do                                   00105139
                                 If GetGenJob() = 0 Then Do             00105239
                                    gJobs = gJobs + 1                   00105339
                                    Call qMsg E left(cJobName,8),       00105439
                                                "Days("jRetDays")",     00105539
                                                "Gens("jRetGens")",     00105639
                                   "Generic Job Name ("tJobName")"      00105739
                                    End                                 00105839
                                 Else Do                                00105939
                                    /* Default Retention is used */     00106039
                                    End                                 00106139
                                 End                                    00106239
                              End                                       00106339
                           When Option = 'D' Then Do                    00106439
                              Call DelRet                               00106539
                              End                                       00106639
                           Otherwise                                    00106739
                           End                                          00106839
                        l1 = 10                                         00106939
                        Leave                                           00107039
                        End                                             00107139
                     Else Do                                            00107239
                        If l = 23 Then Do                               00107339
                           Call POVIKEY 'PF8'                           00107439
                           l1 = 9                                       00107539
                           End                                          00107639
                        End                                             00107739
                     End                                                00107839
                  End                                                   00107939
               End                                                      00108039
            Else Do                                                     00108139
               Call qBuffer                                             00108239
               Call qMsg E 'Panel VOVMI200 match failed'                00108339
               MAXCC = 8                                                00108439
               End                                                      00108539
            If oLOG = 'ON' & $TR = 'O' Then Call log('ON')              00108639
            Select                                                      00108739
               When Option = 'S' Then Do                                00108839
                  Call qMsg E sJobs 'Jobs processed,',                  00108939
                              dJobs 'Job Retentions found,',            00109039
                              gJobs 'Job Group Retentions found'        00109139
                  End                                                   00109239
               When Option = 'D' Then Do                                00109339
                  Call qMsg E sJobs 'Jobs processed,',                  00109439
                              dJobs 'Job Retentions deleted,',          00109539
                              eJobs 'not deleted'                       00109639
                  End                                                   00109739
               Otherwise                                                00109839
               End                                                      00109939
            End                                                         00110039
         Else Do                                                        00110139
            Call qBuffer                                                00110239
            Call qMsg E 'Panel VOVMI000 match failed'                   00110339
            MAXCC = 8                                                   00110439
            End                                                         00110539
         End                                                            00110639
                                                                        00110739
      Else Do                                                           00110839
         Call qBuffer                                                   00110939
         Call qMsg E 'Panel VRDMI000 match failed'                      00111039
         MAXCC = 8                                                      00111139
         End                                                            00111239
                                                                        00111339
      Do Nested                                                         00111439
         Call POVIKEY 'PF3'                                             00111539
         End                                                            00111639
                                                                        00111739
      Call POVITYPE 'HOME','BYE'                                        00111839
      Call POVIKEY 'ENTER'                                              00111939
      "WAIT SECONDS(2)"                                                 00112039
      Call POVIEND                                                      00112139
      End                                                               00112239
                                                                        00112339
   Else Do                                                              00112439
      Call qBuffer                                                      00112539
      Call qMsg E 'POVI logon failed for applid' PoviAppl', RC='RC      00112639
      MAXCC = 8                                                         00112739
      End                                                               00112839
                                                                        00112939
   Call WriteMsg                                                        00113039
   If MAXCC > 4 Then Call WriteErrorMsg                                 00113139
   Return                                                               00113239
                                                                        00113339
                                                                        00113439
CleanupRetention:                                                       00113540
                                                                        00113640
   RC = ENQUEUE('DDNAME','PPOPTION','STEP','EXCL','WAIT')               00113940
   "ALLOC DSN('AOM.LIB.DATA(CADSRDJ)') DDNAME(PPOPTION) SHR"            00114040
   Address MVS "EXECIO * DISKR PPOPTION (STEM JobName. FINIS)"          00114140
   "FREE DDNAME(PPOPTION)"                                              00114340
   RC = DEQUEUE('DDNAME','PPOPTION','STEP')                             00114440
                                                                        00114540
   done = 0                                                             00114640
   dJobs = 0                                                            00114740
   eJobs = 0                                                            00114840
   MAXCC = 0                                                            00115140
   Msg.0 = 0                                                            00115240
   PoviAppl = JobName                                                   00115340
   E = '('PoviAppl') '                                                  00115440
                                                                        00115540
   RC = POVISEL(PoviAppl, PoviAppl)                                     00115640
   If RC = 0 Then Do                                                    00115740
      oLOG = log('ACTIVE')                                              00115840
      If oLOG = 'ON' & $TR = 'O' Then Call log('OFF')                   00115940
                                                                        00116040
      Call POVITYPE 'HOME', 'CA'                                        00116140
      Call POVIKEY 'ENTER'                                              00116240
      Nested = 1                                                        00116340
                                                                        00116440
      If pos('VRDMI000',POVILINE(,1)) > 0 Then Do                       00119640
         Call POVITYPE 'HOME', 'B'                                      00119740
         Call POVIKEY 'ENTER'                                           00119840
         Nested = Nested + 1                                            00119940
         If pos('VOVMI000',POVILINE(,1)) > 0 Then Do                    00120040
            Call POVITYPE 'HOME', '2'                                   00120140
            Call POVIKEY 'ENTER'                                        00120240
            Nested = Nested + 1                                         00120340
            If pos('VOVMI200',POVILINE(,1)) > 0 Then Do                 00120440
               Do j = 1 to JobName.0                                    00120540
                  Call POVITYPE 'HOME', 'X1'                            00120640
                  Call POVIKEY 'TAB'                                    00120740
                  Call POVITYPE 'HERE', word(JobName.j,1)               00120840
                  Call POVIKEY 'ENTER'                                  00120940
                                                                        00121040
                  If pos('VOVMU210',POVILINE(,1)) > 0 Then Do           00121140
                     Call POVITYPE 'HOME', 'DEL'                        00121240
                     Call POVIKEY 'ENTER'                               00121340
                     Token = 'DC900010 TO CONFIRM DELETE PLEASE PRESS', 00121440
                             'THE ENTER KEY'                            00121540
                     If pos(Token,POVILINE(,2)) > 0 Then Do             00121640
                        Call POVIKEY 'ENTER'                            00122140
                        dJobs = dJobs + 1                               00122241
                        Iterate                                         00122340
                        End                                             00122440
                     Token = 'DC900007 THE RECORD DOES NOT EXIST'       00122540
                     If pos(Token,POVILINE(,2)) > 0 Then Do             00122640
                        Call POVIKEY 'PF3'                              00122740
                        eJobs = eJobs + 1                               00122941
                        Iterate                                         00123040
                        End                                             00123140
                     Call qBuffer                                       00123240
                     Call qMsg E 'unexpected response received'         00123340
                     Call POVIKEY 'PF3'                                 00123440
                     MAXCC = 8                                          00123540
                     Leave                                              00123640
                     End                                                00123740
                  Else Do                                               00123840
                     Call qBuffer                                       00123940
                     Call qMsg E 'Panel VOVMU210 match failed'          00124040
                     MAXCC = 8                                          00124140
                     End                                                00124240
                                                                        00124340
                  End                                                   00125040
               End                                                      00126540
            Else Do                                                     00126640
               Call qBuffer                                             00126740
               Call qMsg E 'Panel VOVMI200 match failed'                00126840
               MAXCC = 8                                                00126940
               End                                                      00127040
            If oLOG = 'ON' & $TR = 'O' Then Call log('ON')              00127140
            Call qMsg E JobName.0 'Jobs processed,',                    00127941
                        dJobs 'Job Retentions deleted,',                00128040
                        eJobs 'not found'                               00128142
            End                                                         00128540
         Else Do                                                        00128640
            Call qBuffer                                                00128740
            Call qMsg E 'Panel VOVMI000 match failed'                   00128840
            MAXCC = 8                                                   00128940
            End                                                         00129040
         End                                                            00129140
                                                                        00129240
      Else Do                                                           00129340
         Call qBuffer                                                   00129440
         Call qMsg E 'Panel VRDMI000 match failed'                      00129540
         MAXCC = 8                                                      00129640
         End                                                            00129740
                                                                        00129840
      Do Nested                                                         00129940
         Call POVIKEY 'PF3'                                             00130040
         End                                                            00130140
                                                                        00130240
      Call POVITYPE 'HOME','BYE'                                        00130340
      Call POVIKEY 'ENTER'                                              00130440
      "WAIT SECONDS(2)"                                                 00130540
      Call POVIEND                                                      00130640
      End                                                               00130740
                                                                        00130840
   Else Do                                                              00130940
      Call qBuffer                                                      00131040
      Call qMsg E 'POVI logon failed for applid' PoviAppl', RC='RC      00131140
      MAXCC = 8                                                         00131240
      End                                                               00131340
                                                                        00131440
   Call WriteMsg                                                        00131540
   If MAXCC > 4 Then Call WriteErrorMsg                                 00131640
   Return                                                               00131740
                                                                        00131840
                                                                        00131940
DelRet:                                                                 00132039
                                                                        00132139
   If pos('VOVMU210',POVILINE(,1)) > 0 Then Do                          00132239
      Parse Value POVILINE(, 7) With 14 tJobName 22 .                   00132339
      Parse Value POVILINE(,11) With 30 jRetDays 33 .                   00132439
      Parse Value POVILINE(,12) With 30 jRetGens 33 .                   00132539
      jRetDays = strip(jRetDays)                                        00132639
      jRetGens = strip(jRetGens)                                        00132739
      If jRetDays >< dRetDays ! jRetGens >< dRetGens Then Do            00132839
         Call POVITYPE 'HOME', 'DEL'                                    00132939
         Call POVIKEY 'ENTER'                                           00133039
         Token = 'DC900010 TO CONFIRM DELETE PLEASE PRESS'              00133139
         If pos(Token,POVILINE(,2)) > 0 Then Do                         00133239
            Call POVIKEY 'ENTER'                                        00133339
            dJobs = dJobs + 1                                           00133439
            Call qMsg E left(cJobName,8),                               00133539
                        "Days("jRetDays") Gens("jRetGens")  removed"    00133639
            Return                                                      00133739
            End                                                         00133839
         Token = 'DC900007 THE RECORD DOES NOT EXIST'                   00133939
         If pos(Token,POVILINE(,2)) > 0 Then Do                         00134039
            eJobs = eJobs + 1                                           00134139
            Call qMsg E left(cJobName,8),                               00134239
                 "Days("jRetDays") Gens("jRetGens")  not removed"       00134339
            Call POVITYPE 'HOME', 'CANCEL'                              00134439
            Call POVIKEY 'ENTER'                                        00134539
            Return                                                      00134639
            End                                                         00134739
         Call qBuffer                                                   00134839
         Call qMsg E 'unexpected response received'                     00134939
         Call POVIKEY 'PF3'                                             00135039
         MAXCC = 8                                                      00135139
         End                                                            00135239
      Else Call POVIKEY 'PF3'                                           00135339
      End                                                               00135439
   Else Do                                                              00135539
      Call qBuffer                                                      00135639
      Call qMsg E 'Panel VOVMU210 match failed'                         00135739
      MAXCC = 8                                                         00135839
      End                                                               00135939
   Return                                                               00136039
                                                                        00136139
                                                                        00136239
GetGenJob:                                                              00136339
                                                                        00136439
   If pos('VOVMI200',POVILINE(,1)) > 0 Then Do                          00136539
      Call POVITYPE 'HOME', 'X1'                                        00136639
      Call POVIKEY 'TAB'                                                00136739
      Call POVITYPE 'HERE', GenJob                                      00136839
      Call POVIKEY 'ENTER'                                              00136939
      Return VerMsgRet()                                                00137039
      End                                                               00137139
   Else Do                                                              00137239
      Call qBuffer                                                      00137339
      Call qMsg E 'Panel VOVMI200 match failed'                         00137439
      MAXCC = 8                                                         00137539
      End                                                               00137639
   Return 8                                                             00137739
                                                                        00137839
                                                                        00137939
ScanRet:                                                                00138039
                                                                        00138139
   Call POVITYPE 'ROW' l 'COL' 6, 'X'                                   00138239
   Call POVIKEY 'ENTER'                                                 00138339
   Return VerMsgRet()                                                   00138439
                                                                        00138539
                                                                        00138639
VerMsgRet:                                                              00138739
                                                                        00138839
   If pos('VOVMU210',POVILINE(,1)) > 0 Then Do                          00138939
      Call POVITYPE 'HOME', 'DEL'                                       00139039
      Call POVIKEY 'ENTER'                                              00139139
      Token = 'DC900010 TO CONFIRM DELETE PLEASE PRESS'                 00139239
      If pos(Token,POVILINE(,2)) > 0 Then Do                            00139339
         Parse Value POVILINE(, 7) With 14 tJobName 22 .                00139439
         Parse Value POVILINE(,11) With 30 jRetDays 33 .                00139539
         Parse Value POVILINE(,12) With 30 jRetGens 33 .                00139639
         jRetDays = strip(jRetDays)                                     00139739
         jRetGens = strip(jRetGens)                                     00139839
         Call POVIKEY 'PF3'                                             00139939
         Return 0                                                       00140039
         End                                                            00140139
      Token = 'DC900007 THE RECORD DOES NOT EXIST'                      00140239
      If pos(Token,POVILINE(,2)) > 0 Then Do                            00140339
         Call POVIKEY 'PF3'                                             00140439
         Return 4                                                       00140539
         End                                                            00140639
      Call qBuffer                                                      00140739
      Call qMsg E 'unexpected response received'                        00140839
      Call POVIKEY 'PF3'                                                00140939
      MAXCC = 8                                                         00141039
      End                                                               00141139
   Else Do                                                              00141239
      Call qBuffer                                                      00141339
      Call qMsg E 'Panel VOVMU210 match failed'                         00141439
      MAXCC = 8                                                         00141539
      End                                                               00141639
   Return 8                                                             00141739
                                                                        00141839
                                                                        00141939
                                                                        00142039
/*%INCLUDE AO$BTCH */                                                   00142139
/*%INCLUDE AO$ERROR */                                                  00143039
                                                                        00150038
