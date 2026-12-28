/* Rexx */                                                              00010030
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020030
/*%Copyright All Rights Reserved.  */                                   00021030
/*%Copyright Version 01.39  2008.02.27   14:59:40.616940 */             00022038
/*                                                                      00022130
<help>                                                                  00022230
                                                                        00022330
   CA7                                                                  00022430
   designed for AO/Batch from System Automation, by Christian Kulovits  00022530
                                                                        00022630
   CA-7 is a comprehensive Automated Production Control system.         00022730
   It has the capability to address the broad range of activities       00022830
   traditionally considered the responsibility of computer              00022930
   operation's production control. CA-7 is an online, realtime,         00023030
   interactive system which automatically controls, schedules and       00023130
   initiates work according to time-driven and/or event-driven          00023230
   activities.                                                          00023330
                                                                        00023430
                                                                        00023730
   AOM EX CA7 'activity qualifier instance'                             00023831
                                                                        00023931
               activity     requested activity                          00024231
               qualifier    enter a dot(.) if not needed                00024331
               instance     CA7 instance, valid:                        00024431
                              CA71, or PROD                             00024531
                              CA72, or TEST                             00024631
                              CA7 (only for r3.3)                       00024731
                                                                        00024831
   Available Activities                                                 00024931
                                                                        00025031
     START                                                              00025231
     START   SUCCESS        setup automation and monitoring             00025331
     START   VTAM           open VTAM ACB                               00025434
     STOP                                                               00025634
     STOP    CANCEL                                                     00025734
     STOP    VTAM           close VTAM ACB                              00025834
     LOGON                                                              00025934
     MONITOR QUEUES                                                     00026034
                                                                        00026134
     mfg Kulovits/ITSOC                                                 00026234
                                                                        00026334
</help>                                                                 00026434
*/                                                                      00026534
                                                                        00026634
                                                                        00026734
/*%INCLUDE AO$EXC */                                                    00026834
/*%INCLUDE AO$TRACE */                                                  00026934
/*%INCLUDE AO$ARG */                                                    00027034
                                                                        00027134
Parse Upper Var Arg arg1 arg2 arg3 .                                    00027234
                                                                        00027334
If arg2 = '.' Then arg2 = ''                                            00027434
activity = space(arg1 arg2)                                             00027534
                                                                        00027634
globals = 'AOSYSID CA7I Src.Exec'                                       00027734
                                                                        00027834
Call SYSVGET 'AOSYSID'                                                  00027934
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00028034
                                                                        00028134
CA7I = RXCA7I(arg3)                                                     00028234
Src.Resource = CA7I                                                     00028334
                                                                        00028434
MAXCC = 0                                                               00028534
                                                                        00028636
If AOTTYPE = 'WTO' Then Do                                              00028734
   RC = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT')             00028834
                                                                        00028934
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00029034
                         Else Parse Var AOTEXT msgid .                  00029134
   Select                                                               00029234
      When msgid = 'CA-7.INW3' Then Call ZREPLY AOREPID, 'YES', 30      00029338
      Otherwise                                                         00029534
      End                                                               00029634
   End                                                                  00029734
                                                                        00029834
If AOTTYPE = 'CMD',                                                     00029934
 ! AOTTYPE = 'TOD' Then Do                                              00030034
   Select                                                               00030134
   /*%INCLUDE AO$HELP */                                                00030234
      When activity = 'START' Then Do                                   00030334
         "TRAP DEL("Src.TrapId"*)"                                      00030434
/*                                                                      00030536
    *52 CA-7.INW3  DELETE JOBS/NETWORKS?  REPLY YES/NO.                 00030636
*/                                                                      00030736
         "TRAP ADD("Src.TrapId"CA7INW3)",                               00030836
          "WTO('## CA-7.INW3 *')",                                      00030936
          "JOBNAME("CA7I")",                                            00031036
          "ACTION('EX "Src.Exec" ''. . "CA7I"''')",                     00031137
          "LOG",                                                        00031236
          "ENABLE"                                                      00031336
                                                                        00031436
         "OPER 'S "CA7I"'"                                              00031534
         End                                                            00031634
                                                                        00031734
      When activity = 'START SUCCESS' Then Do                           00031834
         "TRAP DEL("Src.TrapId"*)"                                      00031936
                                                                        00032036
         "TRAP ADD("Src.TrapId"MONITORQUEUES)",                         00032134
          "TOD(06:00:00) INTERVAL(06:00:00)",                           00032234
          "ACTION('EX "Src.Exec" ''MONITOR QUEUES "CA7I"''')",          00032334
          "LOG",                                                        00032434
          "ENABLE"                                                      00032534
         End                                                            00032634
                                                                        00032734
      When activity = 'START VTAM' Then Do                              00032834
         Call PerformLogon                                              00033035
         Call PerformCommand '/OPEN,GROUP=VTAM'                         00033135
         End                                                            00033234
                                                                        00033334
      When activity = 'STOP VTAM' Then Do                               00033434
         Call PerformCommand '/CLOSE,GROUP=VTAM'                        00033635
         End                                                            00033734
                                                                        00033834
      When activity = 'STOP' Then Do                                    00033934
         "TRAP DEL("Src.TrapId"*)"                                      00034034
         Call PerformLogon                                              00034134
         Call PerformShutdown                                           00034234
         If result <> 0 Then Call PerformShutdown ',Z3'                 00034334
         End                                                            00034434
                                                                        00034534
      when activity = 'STOP CANCEL' then do                             00034634
         Call ZCANCEL CA7I                                              00034734
         end                                                            00034834
                                                                        00034934
      When activity = 'LOGON' Then Do                                   00035034
         Call PerformLogon                                              00035134
         End                                                            00035234
                                                                        00035334
      When activity = 'LOGOFF' Then Do                                  00035434
         Call PerformLogoff                                             00035534
         End                                                            00035634
                                                                        00035734
      When activity = 'MONITOR QUEUES' Then Do                          00035834
         Call MonitorQueuesPovi                                         00035934
         End                                                            00036034
                                                                        00036134
      Otherwise                                                         00036234
   /*%INCLUDE AO$EVENT */                                               00036334
      End                                                               00036434
   End                                                                  00036534
                                                                        00036634
If Src.Mode = 'COMMAND' Then Do                                         00036734
/*%INCLUDE AO$INFO */                                                   00036834
   End                                                                  00036934
Return MAXCC                                                            00037034
                                                                        00037134
                                                                        00037234
PerformCommand: Procedure Expose (globals)                              00037334
                                                                        00037434
   Parse Arg Command                                                    00037534
                                                                        00037634
/* Call PerformLogon */                                                 00037734
   RC = REDIRECT("line.", "*")                                          00037834
   "OPER 'F "CA7I","Command"' RESP"                                     00037934
   RC = REDIRECT("OFF")                                                 00038034
                                                                        00038134
   Do l = 1 to line.0                                                   00038234
      Call INFO line.l                                                  00038334
      End                                                               00038434
   Return                                                               00038634
                                                                        00038734
                                                                        00038834
PerformLogon: Procedure Expose (globals)                                00038934
   RC = SHARVGET("SYSTEM","AOM.RACF.")                                  00039034
   "WAIT WTO('CA-7.023 * OPERATOR IS LOGGED ON TO TERMINAL CONSOLE*',", 00039134
            "'SCM7-05 INVALID OR OMITTED CMD=/LOGON *')",               00039234
        "AFTER('OPER ''F "CA7I",/LOGON "AOM.RACF.Userid"," !! ,         00039334
                                        AOM.RACF.Password"''')",        00039434
        "SYSID('"AOSYSID"')",                                           00039534
        "SECONDS(20)"                                                   00039634
   RC=GLBVGET('AOCASE')                                                 00039734
   Select                                                               00039834
      When AOCASE=1 Then Do                                             00039934
         Return 0                                                       00040034
         End                                                            00040134
      When AOCASE=2 Then Do                                             00040234
         Call INFO "Exec" Src.Exec ": PerformLogon sequence Error"      00040334
         Return 0                                                       00040434
         End                                                            00040534
      When AOCASE=11 Then Do   /* time out */                           00040634
         Call INFO "Exec" Src.Exec ": PerformLogon has timed out"       00040734
         Exit 12                                                        00040834
         End                                                            00040934
      Otherwise Nop                                                     00041034
      End                                                               00041134
   Return 8                                                             00041234
                                                                        00041334
                                                                        00041434
PerformLogoff: Procedure Expose (globals)                               00041534
   RC = SHARVGET("SYSTEM","AOM.RACF.")                                  00041634
   "WAIT WTO('CA-7.024 * OPERATOR AT TERMINAL (CONSOLE) LOGGED OFF',",  00041734
            "'SCM7-05 INVALID OR OMITTED CMD=/LOGON *')",               00041834
        "AFTER('OPER ''F "CA7I",/LOGOFF "AOM.RACF.Userid"''')",         00041934
        "SYSID("AOSYSID")",                                             00042034
        "JOBNAME("CA7I")",                                              00042134
        "SECONDS(20)"                                                   00042234
   RC=GLBVGET('AOCASE')                                                 00042334
   Select                                                               00042434
      When AOCASE=1 Then Do                                             00042534
         Return 0                                                       00042634
         End                                                            00042734
      When AOCASE=2 Then Do                                             00042834
         Call INFO "Exec" Src.Exec ": PerformLogoff sequence Error"     00042934
         Return 0                                                       00043034
         End                                                            00043134
      When AOCASE=11 Then Do   /* time out */                           00043234
         Call INFO "Exec" Src.Exec ": PerformLogoff has timed out"      00043334
         Exit 12                                                        00043434
         End                                                            00043534
      Otherwise Nop                                                     00043634
      End                                                               00043734
   Return 8                                                             00043834
                                                                        00043934
                                                                        00044034
PerformShutdown: Procedure Expose (globals)                             00044134
                                                                        00044234
   Parse Arg type .                                                     00044334
                                                                        00044434
/*                                                                      00044534
 To shutdown CA7 you must enter the /SHUTDOWN command twice. The        00044634
 first command will receive the following messages:                     00044734
                                                                        00044834
   /SHUTDOWN                                                            00044934
   SCM2-30 SHUTDOWN TO BE DONE With FOLLOWING OPTIONS:                  00045034
             NONE                                                       00045134
           RE-ENTER COMMAND TO VERIFY                                   00045234
                                                                        00045334
 After this you must enter the /SHUTDOWN command the second time        00045434
 and you will receive the following messages:                           00045534
                                                                        00045634
   /SHUTDOWN                                                            00045734
   CA-7.003 PHASE I SHUTDOWN IN PROGRESS AT 19:49:35 ON 99.033          00045834
            ALL SYSTEM FUNCTIONS COMPLETE.                              00045934
            PHASE I SHUTDOWN COMPLETE AT 19:49:35                       00046034
   CA-7.026 - V3L2 (9802) CA-7  SHUTDOWN COMPLETE     AT 19:49:38 ON 99.00046134
   CA-7.V266 I V044 (03AE) DISCONNECTED DSN = CA7.IDS                   00046234
   CA-7.V266 I V044 (03AE) DISCONNECTED DSN = CA7.SASDS                 00046334
   CA-7.V266 I V044 (03AE) DISCONNECTED DSN = CA7.SASJOB                00046434
   CA-7.V267 I V040 (06D8) DISCONNECTION COMPLETED SUCCESSFULLY         00046534
   CA-7.928 - LOG DATASET CLOSED                                        00046634
   CA-7.TARI - ARF DATA BASE IS NOW OFFLINE                             00046734
   CA-7.TARI - ARF DATA BASE SHUTDOWN COMPLETE                          00046834
   CA-7.TVRM-03 RESOURCE FILE SUCESSFULLY CLOSED                        00046934
   CA-7.404 SUBTASK JBSM TERMINATED.  TCBCMP = 00000000                 00047034
   CA-7.404 SUBTASK LIBR TERMINATED.  TCBCMP = 00000000                 00047134
   CA-7.404 SUBTASK MSUB TERMINATED.  TCBCMP = 00000000                 00047234
   CA-7.510 - CA-7 SHUTDOWN COMPLETE                                    00047334
*/                                                                      00047434
                                                                        00047534
   "WAIT WTO('*RE-ENTER COMMAND TO VERIFY*',",                          00047634
            "'CA-7.510 - CA-7 SHUTDOWN COMPLETE*')",                    00047734
        "AFTER('OPER ''F "CA7I",/SHUTDOWN"type"''')",                   00047834
        "SYSID("AOSYSID")",                                             00047934
        "JOBNAME("CA7I")",                                              00048034
        "SECONDS(180)"                                                  00048134
   RC=GLBVGET('AOCASE')                                                 00048234
   Select                                                               00048334
      When AOCASE=1 Then Do                                             00048434
         "WAIT SECONDS(2)"                                              00048534
         Call PerformShutdown                                           00048634
         Return result                                                  00048734
         End                                                            00048834
      When AOCASE=2 Then Do                                             00048934
         Return 0                                                       00049034
         End                                                            00049134
      When AOCASE=11 Then Do   /* time out */                           00049234
         Call INFO "Exec" Src.Exec ": PerformShutdown has timed out"    00049334
         Return 4                                                       00049434
         End                                                            00049534
      Otherwise Nop                                                     00049634
      End                                                               00049734
   Return 8                                                             00049834
                                                                        00049934
                                                                        00050034
MonitorQueuesPovi:                                                      00050134
                                                                        00050234
   MAXCC = 0                                                            00050334
   Msg.0 = 0                                                            00050434
   PoviAppl = CA7I                                                      00050534
   E = '('PoviAppl') '                                                  00050634
                                                                        00050734
   RC = POVISEL(PoviAppl, PoviAppl)                                     00050834
   If RC = 0 Then Do                                                    00050934
      Call POVITYPE 'HOME', '/DISPLAY,Q=ALL'                            00051034
      Call POVIKEY 'ENTER'                                              00051134
      If pos('QUEUE DISPLAY',POVILINE(,3)) > 0 Then Do                  00051234
         Msg = ''                                                       00051334
         Do l = 6 To 14                                                 00051434
            Call GLBVGET 'LINE'l                                        00051534
            LINE = value('LINE'l)                                       00051634
            If LINE >< '' Then Do                                       00051734
               Parse Var LINE QueueId Tracks Avail .                    00051834
               If datatype(Tracks) = 'NUM',                             00051934
                & datatype(Avail) = 'NUM' Then Do                       00052034
                  Usage = 100 - format((Avail*100)/Tracks,,0)           00052134
                  Msg = Msg QueueId Usage'%,'                           00052234
                  If length(Msg) > 36 Then Do                           00052334
                     Msg = strip(Msg,'T',',')                           00052434
                     Call qMsg E 'CA-7 queue usage:' Msg                00052534
                     Msg = ''                                           00052634
                     End                                                00052734
                  End                                                   00052834
               End                                                      00052934
            End                                                         00053034
         If Msg >< '' Then Do                                           00053134
            Msg = strip(Msg,'T',',')                                    00053234
            Call qMsg E 'CA-7 queue usage:' Msg                         00053334
            End                                                         00053434
         End                                                            00053534
      Else Do                                                           00053634
         Call qBuffer                                                   00053734
         Call qMsg E '/DISPLAY,Q=ALL failed'                            00053834
         MAXCC = 8                                                      00053934
         End                                                            00054034
                                                                        00054134
      Call POVIKEY 'CLEAR'                                              00054234
      Call POVITYPE 'HERE', 'LQ'                                        00054334
      Call POVIKEY 'ENTER'                                              00054434
      If pos('JOB  QUEUE',POVILINE(,4)) > 0 Then Do                     00054534
         req = 0                                                        00054634
         rdy = 0                                                        00054734
         act = 0                                                        00054834
         LastScr = 'N'                                                  00054934
         Do While (LastScr = 'N')                                       00055034
            Do l = 7 to 24 While (LastScr = 'N')                        00055134
               Call GLBVGET 'LINE'l                                     00055234
               LINE = value('LINE'l)                                    00055334
               Qty = word(LINE,2)                                       00055434
               Select                                                   00055534
                  When Qty = 'REQ' Then req = req + 1                   00055634
                  When Qty = 'RDY' Then rdy = rdy + 1                   00055734
                  When Qty = 'ACT' Then act = act + 1                   00055834
                  Otherwise                                             00055934
                  If (l = 24 & pos('SLIF-00',LINE) ^= 0),               00056034
                   ! l <= 22 Then LastScr = 'Y'                         00056134
                  End                                                   00056234
               End                                                      00056334
            If LastScr = 'N' Then Do                                    00056434
               Call POVIKEY 'PF8'                                       00056534
               End                                                      00056634
            End                                                         00056734
                                                                        00056834
         Msg = ''                                                       00056934
         If req > 0 Then Msg = Msg 'REQ:' req','                        00057034
         If rdy > 0 Then Msg = Msg 'RDY:' rdy','                        00057134
         If act > 0 Then Msg = Msg 'ACT:' act','                        00057234
         Msg = strip(Msg,'T',',')                                       00057334
         Call qMsg E '  Jobs in queues:' Msg                            00057434
         End                                                            00057534
      Else Do                                                           00057634
         /* SLIF-19 NO QUEUE RECORDS MATCH PARAMETERS ENTERED */        00057734
         If pos('SLIF-19 NO QUEUE',POVILINE(,3)) > 0 Then Do            00057834
            Call qMsg E 'No jobs in queues'                             00057934
            End                                                         00058034
         Else Do                                                        00058134
            Call qBuffer                                                00058234
            Call qMsg E 'LQ command failed'                             00058334
            MAXCC = 8                                                   00058434
            End                                                         00058534
         End                                                            00058634
                                                                        00058734
      Call POVIKEY 'CLEAR'                                              00058834
      Call POVITYPE 'HOME','/LOGOFF'                                    00058934
      Call POVIKEY 'PF3'                                                00059034
      "WAIT SECONDS(2)"                                                 00059134
      Call POVIEND                                                      00059234
      End                                                               00059334
                                                                        00059434
   Else Do                                                              00059534
      Call qBuffer                                                      00059634
      Call qMsg E 'POVI logon failed for applid' PoviAppl', RC='RC      00059734
      MAXCC = 8                                                         00059834
      End                                                               00059934
                                                                        00060034
   Call WriteMsg                                                        00060134
   If MAXCC > 4 Then Call WriteErrorMsg                                 00060234
   Return MAXCC                                                         00060334
                                                                        00060434
/*%INCLUDE AO$BTCH */                                                   00060534
/*%INCLUDE AO$ERROR */                                                  00061034
                                                                        00070034
