/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.12  2008.05.29   08:26:14.364184 */             00003111
                                                                        00004000
/*%INCLUDE AO$EXC */                                                    00005100
/*%INCLUDE AO$TRACE */                                                  00005200
/*%INCLUDE AO$ARG */                                                    00006000
                                                                        00007000
Parse Upper Var Arg arg1 arg2 arg3                                      00008005
                                                                        00008100
If arg2 = '.' Then arg2 = ''                                            00008205
activity = space(arg1 arg2)                                             00008305
                                                                        00008400
Call SYSVGET 'AOSYSID'                                                  00009705
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00009808
                                                                        00010700
If AOTTYPE = 'WTO' Then Do                                              00011008
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00011105
                         Else Parse Var AOTEXT msgid .                  00011205
   Select                                                               00012005
                                                                        00013000
/* IEE043I A SYSTEM LOG DATA SET HAS BEEN QUEUED TO SYSOUT CLASS L */   00014000
      When msgid = 'IEE043I' Then Do                                    00020005
         age = "7D"                                                     00020100
         Call ArchiveSystemLog(age)                                     00020305
         End                                                            00020405
                                                                        00020500
/* IEF176I WTR 04A4 WAITING FOR WORK, CLASS=L, DEST=LOCAL */            00020600
      When msgid = 'IEF176I' Then Do                                    00020705
         Call LWTR ('STOP')                                             00020805
         "TRAP DEL("Src.TrapId"IEF176I)"                                00020907
         End                                                            00021005
      Otherwise                                                         00021105
      End                                                               00021205
   End                                                                  00021305
                                                                        00021400
If AOTTYPE = 'CMD',                                                     00021508
 ! AOTTYPE = 'TOD' Then Do                                              00021608
   Select                                                               00021705
      When activity = 'INIT' Then Do                                    00021805
         "TRAP DEL("Src.TrapId"*)"                                      00021907
         "TRAP ADD("Src.TrapId"WRITELOG)",                              00022007
          "TOD(24:00:00)",                                              00022100
          "INTERVAL(24:00:00)",                                         00022200
          "NOLOG",                                                      00022300
          "ACTION('OPER ''W L''')",                                     00022400
          "ENABLE"                                                      00022500
                                                                        00022600
         "TRAP ADD("Src.TrapId"IEE043I)",                               00022807
          "WTO('IEE043I *')",                                           00022900
          "NOLOG",                                                      00023200
          "ACTION('EX "Src.Exec"')",                                    00023301
          "ENABLE"                                                      00023400
                                                                        00023500
         End                                                            00023605
      When activity = 'START' Then Do                                   00023705
         Parse Upper Var arg3 days .                                    00023805
         Select                                                         00023905
            When days = "" Then age = "7D"                              00024005
            When verify(days,'1234567890') = 0 Then age = days"D"       00024105
            When verify(days,'1234567890D') = 0 Then age = days         00024205
            Otherwise                                                   00024305
               age = "7D"                                               00024400
            End                                                         00024505
         Call ArchiveSystemLog(age)                                     00024605
         End                                                            00024705
      When activity = 'START LWTR' Then Do                              00024805
         Call StartLWTR                                                 00024905
         End                                                            00025005
      When activity = 'STOP' Then Do                                    00025105
         "TRAP DEL("Src.TrapId"WRITELOG)"                               00025207
         End                                                            00025305
      Otherwise                                                         00025405
/*%INCLUDE AO$EVENT */                                                  00025506
      End                                                               00025605
   End                                                                  00025705
Exit                                                                    00025805
                                                                        00025903
                                                                        00026003
ArchiveSystemLog:                                                       00026103
                                                                        00026203
   /*                                                                   00026303
   */                                                                   00026403
   Parse Arg age                                                        00026505
                                                                        00026603
   jnr = 0                                                              00026703
/* global = GetJES3Global()*/                                           00026811
   global = RXJES3GM()                                                  00026911
   If global >< "" Then Do                                              00027011
      jobno = GetSyslogOnGlobal(global)                                 00027111
      If jobno = 0 Then Do                                              00027211
         Call INFO "Exec" Src.Exec "Job SYSLOG not found on JES3 global"00027311
         Exit 4                                                         00027411
         End                                                            00027511
      Else Do                                                           00027611
         jnr = max(jnr, RequeueSyslogDataSet(jobno age))                00027711
         End                                                            00027811
      jnr = max(jnr, RequeueSyslogOnOutserv(age))                       00027911
                                                                        00028011
      If jnr > 0 Then Call StartLWTR                                    00028111
      End                                                               00028211
   Else Do                                                              00028311
      /* Jes3 was not init */                                           00028411
      End                                                               00028511
   Return                                                               00028805
                                                                        00028903
                                                                        00029000
StartLWTR:                                                              00032903
                                                                        00033000
   Call LWTR('START')                                                   00033105
   "TRAP DEL("Src.TrapId"IEF176I)"                                      00033207
   "TRAP ADD("Src.TrapId"IEF176I)",                                     00033307
    "WTO('IEF176I WTR * WAITING FOR WORK, CLASS=L, DEST=LOCAL')",       00033403
    "JOBNAME(LWTR)",                                                    00033503
    "ACTION('EX "Src.Exec"')",                                          00033603
    "ENABLE"                                                            00033703
   Return                                                               00033905
                                                                        00034003
                                                                        00034103
GetJES3Global: Procedure expose Src.                                    00034209
                                                                        00034303
   /*                                                                   00034403
      *I,D,D=(SY1,SY2,SY3,SY4)                                          00034503
       IAT8562 SY1                          IS A LOCAL                  00034603
       IAT8562 SY2                          IS THE GLOBAL               00034703
       IAT8562 SY3                          IS A LOCAL                  00034803
       IAT8562 SY4                          IS A LOCAL                  00034903
   */                                                                   00035003
                                                                        00035103
   RC = REDIRECT("line.", "*")                                          00035205
   "OPER '*I,D,D=(SY1,SY2,SY3,SY4)' RESP timeout(3)"                    00035310
   Do l = 1 to line.0 by 1                                              00035405
      Parse Var line.l "IAT8562" main "IS" . type .                     00035505
      If type = "GLOBAL" Then Return strip(main)                        00035605
      End                                                               00035705
                                                                        00035800
   Call INFO "Exec" Src.Exec "cannot find JES3 global"                  00035905
   Do l = 1 to line.0                                                   00036009
      Say line.l                                                        00036109
      End                                                               00036309
                                                                        00036409
   Exit                                                                 00036505
                                                                        00036600
                                                                        00036700
GetSyslogOnGlobal: Procedure                                            00036805
                                                                        00036900
   /*                                                                   00037000
      *I,J=SYSLOG                                                       00037100
       IAT8674 JOB SYSLOG   (JOB08466) P=15 CL=A   MAIN(EXECUTING-SY2)  00037200
       IAT8674 JOB SYSLOG   (JOB00592) P=15 CL=A   MAIN(EXECUTING-SY4)  00037300
       IAT8674 JOB SYSLOG   (JOB07165) P=15 CL=A   OUTSERV(PENDING WTR) 00037400
       IAT8674 JOB SYSLOG   (JOB08525) P=15 CL=A   MAIN(EXECUTING-SY1)  00037500
       IAT8674 JOB SYSLOG   (JOB08983) P=15 CL=A   MAIN(EXECUTING-SY3)  00037600
   */                                                                   00037700
                                                                        00037800
   Parse Arg global                                                     00037905
                                                                        00038000
   RC = REDIRECT("line.", "*")                                          00038105
   "OPER '*I,J=SYSLOG' RESP TIMEOUT(5)"                                 00038200
   Do l = 1 to line.0 by 1                                              00038305
      Parse Var line.l "IAT8674 JOB SYSLOG" "(JOB" jobno ")" . "MAIN(", 00038405
                       status "-" main ")"                              00038500
      If main = global Then Return jobno                                00038605
      End                                                               00038705
                                                                        00038800
   Return 0                                                             00038905
                                                                        00039000
                                                                        00039100
RequeueSyslogOnOutserv: Procedure                                       00039205
                                                                        00039300
   /*                                                                   00039400
      *I,J=SYSLOG                                                       00039500
       IAT8674 JOB SYSLOG   (JOB08466) P=15 CL=A   MAIN(EXECUTING-SY2)  00039600
       IAT8674 JOB SYSLOG   (JOB00592) P=15 CL=A   MAIN(EXECUTING-SY4)  00039700
       IAT8674 JOB SYSLOG   (JOB07165) P=15 CL=A   OUTSERV(PENDING WTR) 00039800
       IAT8674 JOB SYSLOG   (JOB08525) P=15 CL=A   MAIN(EXECUTING-SY1)  00039900
       IAT8674 JOB SYSLOG   (JOB08983) P=15 CL=A   MAIN(EXECUTING-SY3)  00040000
   */                                                                   00040100
                                                                        00040200
   Parse Arg age                                                        00040305
                                                                        00040400
   req = 0                                                              00040500
   RC = REDIRECT("line.", "*")                                          00040605
   "OPER '*I,J=SYSLOG' RESP TIMEOUT(5)"                                 00040700
   Do l = 1 to line.0 by 1                                              00040805
      Parse Var line.l "IAT8674 JOB SYSLOG" "(JOB" jobno ")" . ,        00040905
                       "OUTSERV(" status ")" .                          00041000
      If status = "PENDING WTR" Then Do                                 00041105
         req = max(req, RequeueSyslogDataSet(jobno age))                00041205
         End                                                            00041305
      End                                                               00041405
                                                                        00041500
   Return req                                                           00041605
                                                                        00041700
                                                                        00041800
RequeueSyslogDataSet: Procedure                                         00041905
                                                                        00042000
   /*                                                                   00042100
      *F,U,J=7165,AGE=13D,ND=LOCAL                                      00042200
       IAT8122 CHANGED JOB SYSLOG   (JOB07165)                          00042300
       IAT8119 NUMBER OF JOBS MODIFIED : 1                              00042400
                                                                        00042500
      *F,U,J=7165,AGE=15D,ND=LOCAL                                      00042600
       IAT8121 NO OUTPUT FOR SELECTED OPTIONS, OSE NOT FOUND            00042700
   */                                                                   00042800
                                                                        00042900
   Parse Arg jobno age                                                  00043005
                                                                        00043100
   RC = REDIRECT("line.", "*")                                          00043205
   "OPER '*F,U,J="jobno",AGE="age",ND=LOCAL' RESP TIMEOUT(5)"           00043300
   Do l = 1 to line.0 by 1                                              00043405
      Parse Var line.l msgid text                                       00043505
      Select                                                            00043605
         When msgid = "IAT8119" Then Do                                 00043705
            Parse Var line.l "IAT8119 NUMBER OF JOBS MODIFIED :" jnr    00043805
            Return jnr                                                  00043905
            End                                                         00044005
         When msgid = "IAT8121" Then Return 0                           00044105
         Otherwise                                                      00044205
         End                                                            00044305
      End                                                               00044405
                                                                        00044500
   Return 0                                                             00044605
                                                                        00048000
/*%INCLUDE AO$ERROR */                                                  00049000
                                                                        00050000
