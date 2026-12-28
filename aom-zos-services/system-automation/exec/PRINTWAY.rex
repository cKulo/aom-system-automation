/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.9  2008.04.22   10:29:25.794541 */              00031008
/*                                                                      00032000
<help>                                                                  00033000
                                                                        00034000
   PRINTWAY                                                             00035000
                                                                        00036000
   designed for AO/Batch from System Automation, by Christian Kulovits  00037000
                                                                        00038000
                                                                        00039000
   Use PRINTWAY to monitor IP Printway operations.                      00040001
                                                                        00041000
   Available Activities                                                 00041101
                                                                        00045001
      START .                                                           00046001
      STOP  .                                                           00047001
      MONITOR QUEUE                                                     00048001
                                                                        00049000
     mfg Kulovits/ITSOC                                                 00052000
                                                                        00052100
</help>                                                                 00052200
*/                                                                      00052300
/*%INCLUDE AO$EXC */                                                    00052400
/*%INCLUDE AO$TRACE */                                                  00052500
/*%INCLUDE AO$ARG */                                                    00052600
                                                                        00052700
If Src.Hostcmd = "TSO" Then Do                                          00052801
   CLIST   = "'ISP.SISPCLIB'"                                           00052901
   SYSEXEC = "'ISP.SISPEXEC' 'AOP.SAOPEXEC'"                            00053001
   ISPPLIB = "'ISP.SISPPENU' 'AOP.SAOPPENU'"                            00053101
   ISPMLIB = "'ISP.SISPMENU' 'AOP.SAOPMENU'"                            00053201
   ISPSLIB = "'ISP.SISPSENU'"                                           00053301
   ISPTLIB = "'ISP.SISPTENU'"                                           00053401
   "ALLOC F(SYSPROC) DA("CLIST") SHR REUS"                              00053501
   "ALLOC F(SYSEXEC) DA("SYSEXEC") SHR REUS"                            00053601
   "ALLOC F(ISPPLIB) DA("ISPPLIB") SHR REUS"                            00053701
   "ALLOC F(ISPMLIB) DA("ISPMLIB") SHR REUS"                            00053801
   "ALLOC F(ISPSLIB) DA("ISPSLIB") SHR REUS"                            00053901
   "ALLOC F(ISPTLIB) DA("ISPTLIB") SHR REUS"                            00054001
   "ALLOC F(ISPPROF) DA( ISPPROF   ) OLD REUS"                          00054101
   "ALLOC F(ISPCTL0) UNIT(VIO) SP(1 10) TRA REL NEW DEL REUS",          00054201
         "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(4080) DATACL(VIO)"     00054301
   "ALLOC F(ISPCTL1) UNIT(VIO) SP(1 200) TRA REL NEW DEL REUS",         00054401
         "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(4080) DATACL(VIO)"     00054501
   "ALLOC F(ISPCTL2) UNIT(VIO) SP(1 200) TRA REL NEW DEL REUS",         00054601
         "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(4080) DATACL(VIO)"     00054701
   "ALLOC F(ISPCTL3) UNIT(VIO) SP(1 200) TRA REL NEW DEL REUS",         00054901
         "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(4080) DATACL(VIO)"     00055001
   "ALLOC F(ISPCTL4) UNIT(VIO) SP(1 200) TRA REL NEW DEL REUS",         00055301
         "DSORG(PS) RECFM(F B) LRECL(80) BLKSIZE(4080) DATACL(VIO)"     00055401
   "ISPSTART CMD(AOPINIT) NEWAPPL(AOP)"                                 00055501
   "FREE ALL"                                                           00055601
   Return                                                               00055701
   End                                                                  00055801
                                                                        00055901
Parse Upper Var Arg arg1 arg2 arg3 arg4                                 00056001
                                                                        00056101
If arg2 = '.' Then arg2 = ''                                            00056201
activity = space(arg1 arg2)                                             00056300
                                                                        00056400
Call SYSVGET 'AOSYSID'                                                  00056500
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00057000
                                                                        00058000
If aottype = 'WTO' Then Do                                              00059000
   End                                                                  00184000
                                                                        00185000
If aottype = 'CMD',                                                     00186000
 ! aottype = 'TOD' Then Do                                              00187000
                                                                        00188000
   MAXCC = 0                                                            00189001
   Msg.0 = 0                                                            00284001
   Select                                                               00285001
/*%INCLUDE AO$HELP */                                                   00286000
      When activity = 'START' Then Do                                   00287001
         "TRAP DEL("Src.TrapId"*)"                                      00288001
                                                                        00289001
         "TRAP ADD("Src.TrapId"MONITORQUEUE)",                          00290001
          "TOD(*) INTERVAL(00:30:00)",                                  00300006
          "ACTION('EXEC "Src.Exec" ''MONITOR QUEUE''')",                00301001
          "LOG",                                                        00302001
          "ENABLE"                                                      00303001
         End                                                            00306901
                                                                        00307001
      When activity = 'MONITOR QUEUE' Then Do                           00308001
         Call MonitorQueue                                              00339001
         Call WriteMsg                                                  00340005
         If MAXCC >= 4 Then Call WriteErrorMsg                          00341007
         End                                                            00346201
                                                                        00346301
      When activity = 'STOP' Then Do                                    00347001
         "TRAP DEL("Src.TrapId"*)"                                      00348001
         End                                                            00349001
                                                                        00350001
      Otherwise                                                         00360001
/*%INCLUDE AO$EVENT */                                                  00370001
      End                                                               00380001
   End                                                                  00390001
                                                                        00410000
If Src.Mode = 'COMMAND' Then Do                                         00420000
/*%INCLUDE AO$INFO */                                                   00430000
   End                                                                  00440000
Return MAXCC                                                            00450000
                                                                        00460000
                                                                        00470000
MonitorQueue:                                                           00471001
                                                                        00472001
   MAXCC = 0                                                            00473001
   TsoAppl = "TSO"                                                      00474001
   E = Src.Exec':  ('TsoAppl') '                                        00475001
   RC = POVISEL(TsoAppl, TsoAppl, 'RECONNECT(Y)')                       00476108
   If RC <= 4 Then Do /* native TSO  or ISPF */                         00477008
      If RC = 4 Then Call GetReadyMode                                  00478008
      Call POVIKEY 'CLEAR'                                              00479301
      Call POVITYPE 'HERE', 'EX ''''AOM.LIB.CEXEC(PRINTWAY)'''''        00479602
      Call POVIKEY 'ENTER'                                              00479702
                                                                        00479802
      Call POVITYPE 'HERE', 'PANELID ON'                                00479902
      Call POVIKEY 'ENTER'                                              00480001
                                                                        00480102
      Call POVITYPE 'HERE', '5'   /* Display Panel ANFIPQS */           00480202
      Call POVIKEY 'ENTER'                                              00480302
                                                                        00480402
      If pos('ANFIPQS',translate(POVILINE(,1))) > 0 Then Do             00480502
/*       Call POVIKEY 'ERASEINP'*/                                      00480602
         Call POVIKEY 'ENTER'                                           00480702
                                                                        00480802
         If pos('ANFIPQL',translate(POVILINE(,1))) > 0 Then Do          00480902
            Do l = 8 to 22                                              00483201
               Call GLBVGET value('LINE'l), 'NOTRUNC'                   00483403
               Parse Value value('LINE'l),                              00483501
                     With 5 RouteName,                                  00483601
                         24 RouteType 25 .,                             00483701
                         26 Status 27 .,                                00483801
                         28 JobName 36 .,                               00483901
                         37 Arrival 56 .,                               00484001
                         57 Target                                      00484101
               Select                                                   00484301
                  When Status = 'A' Then NOP  /* Active */              00485801
                  When Status = 'F' Then Do   /* Failed */              00485901
                     Call POVITYPE 'ROW' l 'COL' 2, 'R'  /*Reset*/      00486401
                     End                                                00486501
                  When Status = 'H' Then NOP  /* Held */                00486601
                  When Status = 'R' Then NOP  /* Retry */               00486701
                  When Status = 'S' Then NOP  /* Kept on Spool */       00486801
                  When Status = 'Z' Then NOP  /* Reset, not retried */  00486901
                  When Status = '*' Then Do   /* Bottom of Data */      00487001
                     Leave                                              00487101
                     End                                                00487201
                  Otherwise                                             00487301
                  End                                                   00487401
               Call qMsg RouteName Status Jobname Arrival Target        00487506
               MAXCC = 4                                                00487607
               End                                                      00487701
            Call POVIKEY 'ENTER'                                        00487801
            Call qMsg 'Printway monitor queues'                         00487906
            End                                                         00488001
         Else Do                                                        00488101
            If pos('ANFIPQS',translate(POVILINE(,1))) > 0 Then Do       00488201
               Call qMsg E 'No matching entries found on queue'         00488301
               MAXCC = 0                                                00488407
               End                                                      00488501
            Else Do                                                     00488601
               Call qBuffer                                             00488704
               Call qMsg E 'ANFIPQL panel match failed' TsoAppl 'RC='R  00488801
               MAXCC = 8                                                00488904
               End                                                      00489001
            End                                                         00489101
         End                                                            00489201
                                                                        00489301
      Call POVITYPE 'HERE','RETURN'                                     00489401
      Call POVIKEY 'ENTER'                                              00489502
      Call GLBVGET 'POVIRCON'                                           00489608
      If POVIRCON = 'N' Then Do                                         00489708
         Call POVITYPE 'HERE','LOGOFF'                                  00489808
         Call POVIKEY 'ENTER'                                           00489908
         "WAIT SECONDS(2)"                                              00490008
         End                                                            00490108
      Call POVIEND                                                      00490201
      End                                                               00490301
   Else Do                                                              00490401
      MAXCC = RC                                                        00490501
      Call qMsg E 'POVI logon failed for applid' TsoAppl 'RC='RC        00490601
      End                                                               00490701
                                                                        00490801
   Return                                                               00490901
                                                                        00491001
                                                                        00491101
GetReadyMode:                                                           00491208
                                                                        00491308
   Call POVIKEY 'CLEAR'                                                 00491408
   Call POVITYPE 'HERE', ' '                                            00491508
   Call POVIKEY 'ENTER'                                                 00492008
   If pos('READY',translate(POVILINE(,2))) > 0 Then Return 0            00493008
   Token = '** ISPF screen input error - code = 32 **'                  00494008
   If pos(Token,translate(POVILINE(,1))) > 0 Then Do 8                  00495008
      Call POVIKEY 'ENTER'                                              00495308
      Call POVITYPE 'HERE', 'PANELID'                                   00495508
      Call POVIKEY 'ENTER'                                              00495608
                                                                        00495708
      Call POVITYPE 'HERE', 'RETURN'                                    00495808
      Call POVIKEY 'ENTER'                                              00495908
                                                                        00496008
      Call POVIKEY 'CLEAR'                                              00496108
      Call POVITYPE 'HERE', ' '                                         00496208
      Call POVIKEY 'ENTER'                                              00496308
                                                                        00496408
      If pos('ISPPFT01',translate(POVILINE(,1))) > 0 Then Do            00496608
         Token = 'Process Option . . . .'                               00496908
         If pos(Token,translate(POVILINE(,5))) > 0 Then Do              00497008
            Call POVITYPE 'ROW 5 COL 25', '2'                           00497108
            End                                                         00497208
         If pos(Token,translate(POVILINE(,17))) > 0 Then Do             00497308
            Call POVITYPE 'ROW 17 COL 25', '2'                          00497408
            End                                                         00497508
         Call POVIKEY 'ENTER'                                           00497608
         Call POVIKEY 'CLEAR'                                           00497708
         Call POVITYPE 'HERE', ' '                                      00497808
         End                                                            00497908
                                                                        00498008
      If pos('READY',translate(POVILINE(,2))) > 0 Then Return 0         00498108
      End                                                               00498208
   Return                                                               00498308
                                                                        00499008
/*%INCLUDE AO$BTCH */                                                   01571001
/*%INCLUDE AO$ERROR */                                                  01572001
                                                                        01573001
