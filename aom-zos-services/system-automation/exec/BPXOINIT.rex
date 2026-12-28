/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits.  */               00011000
/*%Copyright All Rights Reserved.  */                                   00012000
/*%Copyright Version 01.06  2005.02.02   11:23:58.381771 */             00013006
/*                                                                      00019602
<help>                                                                  00019702
                                                                        00019802
 + Displaying z/OS UNIX System Services Status                          00019906
                                                                        00020006
   D OMVS[{,SUMMARY|S}            ]                                     00020106
          {,{ASID|A}=ALL}                                               00020206
          {,{ASID|A}=asid}                                              00020306
          {,U=userid}                                                   00020406
          {,{PID}=processid[,BRL]}                                      00020506
          {,{FILE|F[,CAPS|C]}}                                          00020606
          {,{VSERVER|V}}                                                00020706
          {,{PFS|P}}                                                    00020806
          {,{CINET|CI}=All|TPname}                                      00020906
          {,{OPTIONS|O}}                                                00021006
          {,{LIMITS|L[,PID=ProcessId][,RESET]}}                         00021106
                                                                        00021206
                                                                        00021306
 + Controlling z/OS UNIX System Services (z/OS UNIX)                    00021406
                                                                        00021506
   F BPXOINIT,{APPL=appl_data}                                          00021606
              {DUMP=pid}                                                00021706
                                                                        00021806
              {FILESYS={DISPLAY[,FILESYSTEM=fs-name]}[,OVERRIDE]}       00021906
                                 |,ALL                                  00022006
                                 |,EXCEPTION                            00022106
                                 |,GLOBAL                               00022206
                       {DUMP                        }                   00022306
                       {FIX                         }                   00022406
                       {REINIT                      }                   00022506
                       {RESYNC                      }                   00022606
                       {UNMOUNT,FILESYSTEM=fs-name  }                   00022706
                       {UNMOUNTALL                  }                   00022806
              {FORCE=pid[.tid]}                                         00022906
              {RESTART=FORKS}                                           00023006
              {SHUTDOWN={FILESYS | FILEOWNER | FORKINIT | FORKS}}       00023106
              {TERM=pid[.tid]}                                          00023206
                                                                        00023306
                                                                        00023402
   Available activities:                                                00023506
                                                                        00023602
      START                                                             00023702
      LIST DAEMONS                                                      00023804
      ENABLE                                                            00023904
      SHUTDOWN USS                                                      00024004
      SHUTDOWN DAEMONS                                                  00024104
      STOP                                                              00024202
                                                                        00024302
</help>                                                                 00024402
*/                                                                      00024502
                                                                        00024602
/*%INCLUDE AO$EXC */                                                    00024702
/*%INCLUDE AO$TRACE */                                                  00024802
/*%INCLUDE AO$ARG */                                                    00024902
                                                                        00025002
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00025102
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00025202
                                                                        00025302
If AOTTYPE = 'WTO' Then Do                                              00025402
   Return                                                               00025502
   End                                                                  00025602
                                                                        00025702
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00025802
   Parse Upper Var Arg arg1 arg2 .                                      00025902
   Parse Var Arg . . arg3                                               00026002
   If arg2 = '.' Then arg2 = ''                                         00026102
   activity = space(arg1 arg2)                                          00026202
                                                                        00026302
   Select                                                               00026402
/*%INCLUDE AO$HELP */                                                   00026502
                                                                        00026602
      When activity = 'START' Then Do                                   00026702
         "TRAP DEL("Src.Trapid"*)"                                      00027002
         End                                                            00027402
                                                                        00027502
      When activity = 'LIST DAEMONS' Then Do                            00027602
         "OPER 'D OMVS,U=OMVSKERN'"                                     00027702
         End                                                            00027802
                                                                        00027902
      When activity = 'ENABLE' Then Do                                  00028002
         "TRAP ENABLE("Src.Trapid"0*)"                                  00028102
         End                                                            00028202
                                                                        00028302
      When activity = 'DISABLE' Then Do                                 00028402
         "TRAP DISABLE("Src.Trapid"0*)"                                 00028502
         End                                                            00028602
                                                                        00028702
      When activity = 'SHUTDOWN USS' Then Do                            00031104
         /*                                                             00031202
            F bpxoinit,shutdown=forkinit                                00031302
            shutdown daemons                                            00031402
            shutdown remaining processes                                00031502
            mode or unmount all file systems:                           00031602
               f bpxoinit,shutdown=fileowner                            00031702
            F bpxoinit,shutdown=forkinit                                00031802
         */                                                             00031902
         Call StopWork 'U=OMVSKERN'                                     00032103
         Call StopWork 'A=ALL'                                          00033003
         Call ModifyBPXOINIT 'SHUTDOWN=FILEOWNER'                       00033103
         Call ModifyBPXOINIT 'SHUTDOWN=FORKINIT'                        00033203
         Call ModifyBPXOINIT 'SHUTDOWN=FILESYS'                         00033306
         Queue 'Processing completed'                                   00033403
         End                                                            00033503
                                                                        00033603
      When activity = 'SHUTDOWN DAEMONS' Then Do                        00035104
         Call StopWork 'U=OMVSKERN'                                     00035203
         Queue 'Processing completed'                                   00035303
         End                                                            00035903
                                                                        00036003
      When activity = 'STOP' Then Do                                    00036103
         "TRAP DEL("Src.Trapid"*)"                                      00036203
         End                                                            00036303
                                                                        00036403
      Otherwise                                                         00036503
      Queue "Exec" Src.Exec "does not support activity" activity        00036603
      End                                                               00036703
   End                                                                  00036803
                                                                        00036903
/*%INCLUDE AO$INFO */                                                   00037003
Return                                                                  00037103
                                                                        00037203
                                                                        00037303
StopWork:                                                               00037403
                                                                        00037503
   Parse Arg parm                                                       00037603
                                                                        00037703
   Call GetProcessInfo parm                                             00037803
   Call TerminateProcess 'Term'                                         00037903
   "WAIT SECONDS(5)"                                                    00038003
                                                                        00038103
   Call GetProcessInfo parm                                             00038203
   If p.0 > 0 Then Do                                                   00038303
      If (p.0=1 & p.1._pid<>1) ! p.0 > 1 Then Do                        00038403
         Call TerminateProcess 'Force'                                  00038503
                                                                        00038603
         "WAIT SECONDS(10)"                                             00038703
         Call GetProcessInfo parm                                       00038803
         If p.0 > 0 Then Do                                             00038903
            If (p.0=1 & p.1._pid<>1) ! p.0 > 1 Then Do                  00039003
               Queue 'The following processes did not terminate:'       00039103
               Queue ' JobName  UserId   Asid  ProcessId Status Command'00039203
               Do p = 1 to p.0                                          00039303
                  If p.p._pid = 1 Then Iterate                          00039403
                  Queue ' 'p.p._job  ,                                  00039503
                           p.p._uid,                                    00039603
                           p.p._asid,                                   00039703
                           right(p.p._pid,10),                          00039803
                           p.p._state,                                  00039903
                           p.p._cmd                                     00040003
                  End                                                   00040103
               End                                                      00040203
            End                                                         00040303
         End                                                            00040403
      End                                                               00040503
                                                                        00040603
   Return                                                               00040803
                                                                        00041003
                                                                        00050003
TerminateProcess:                                                       00484103
                                                                        00484203
   Parse Upper Arg cmd                                                  00484303
                                                                        00484403
   Select                                                               00484503
      When cmd = 'TERM' Then NOP                                        00484603
      When cmd = 'FORCE' Then NOP                                       00484703
      Otherwise                                                         00484803
      cmd = 'TERM'                                                      00484903
      End                                                               00485003
                                                                        00485103
   Do p = 1 To p.0                                                      00485203
      pid = p.p._pid                                                    00486003
      If pid = 1 Then Iterate                                           00487003
      secs = 1                                                          00487103
      Call ModifyBPXOINIT cmd"="pid, 'BPXM026I *'                       00487203
      End                                                               00489703
                                                                        00489803
   Return                                                               00489903
                                                                        00490003
                                                                        00490103
ModifyBPXOINIT: Procedure Expose AOSYSID                                00490203
                                                                        00490303
   Parse Upper Arg cmd,                                                 00490503
                                                                        00490603
   msgs = ''                                                            00490703
   Do i = 2 To arg()                                                    00490803
      msgs = msgs !! ", '"arg(i)"'"                                     00490903
      End                                                               00491003
                                                                        00491103
/* IEE342I MODIFY REJECTED-TASK BUSY                                    00491503
   BPXM027I COMMAND ACCEPTED                                            00491606
   *02 BPXM055D THIS SYSTEM WILL BE DISABLED AS A FILESYSTEM OWNER.     00491706
   REPLY 'Y' TO CONTINUE OR ANY OTHER KEY TO EXIT. */                   00491806
   msgs = "'IEE342I *', 'BPXM027I *', '##REPID BPXM055D *'" !! msgs     00492006
                                                                        00493003
   secs = 1                                                             00497003
   Do 5                                                                 00498003
      "WAIT WTO(" msgs ")",                                             00500003
           "AFTER('OPER ''F BPXOINIT,"cmd"''')",                        00520003
           "SYSID("AOSYSID")",                                          00530003
           "SECONDS(10)"                                                00540003
      RC = GLBVGET('AOCASE')                                            00550003
      Select                                                            00550106
         When AOCASE = 1 Then Do                                        00552006
            "WAIT SECONDS("secs")"                                      00552106
            secs = secs * 2                                             00552206
            End                                                         00552306
         When AOCASE = 2 Then Do                                        00552406
            RC = GLBVGET('REPID')                                       00553006
            Call ZREPLY REPID, 'Y', 30                                  00554006
            End                                                         00555006
         Otherwise                                                      00556006
         End                                                            00556206
                                                                        00556306
      If AOCASE > 1 Then Leave                                          00560003
      End                                                               00590003
                                                                        00610003
   Return                                                               00620003
                                                                        00630003
                                                                        00640003
GetProcessInfo: Procedure expose p.                                     00830003
                                                                        00831003
   Parse Arg operand                                                    00832003
   If arg(1,'Omitted') Then operand = 'A=ALL'                           00833003
                                                                        00834003
   RC = REDIRECT("Line.", "*")                                          00835003
   "OPER 'D OMVS,"operand"' RESP"                                       00836003
   RC = GLBVGET('AOCASE')                                               00837003
                                                                        00838003
   Select                                                               00838103
      When AOCASE = 0 Then Do                                           00838203
         p = ''                                                         00838303
         p = 0                                                          00838403
         Do l = 5 To Line.0                                             00838503
            Select                                                      00838603
               When left(Line.l,2) <> '' Then Do                        00838703
                  p = p + 1                                             00838803
                  Parse var Line.l  1 p.p._uid,                         00839603
                                   10 p.p._job,                         00839703
                                   19 p.p._asid,                        00839803
                                      p.p._pid,                         00839903
                                      p.p._ppid,                        00840003
                                      p.p._state,                       00840103
                                      p.p._start,                       00840203
                                      p.p._secs .                       00840303
                  p.p._uid = strip(p.p._uid)                            00840403
                  p.p._job = strip(p.p._job)                            00840503
                  p.p._lwpid = ''                                       00840603
                  p.p._cmd = ''                                         00840703
                  p.p._srv = ''                                         00840803
                  p.p._srvaf = ''                                       00840903
                  p.p._srvmf = ''                                       00841003
                  p.p._srvtype = ''                                     00841103
                  End                                                   00841203
               When pos('LATCHWAITPID=',Line.l) > 0 Then Do             00841303
                  Parse var Line.l . 'LATCHWAITPID=',                   00841403
                                   p.p._lwpid,                          00841503
                                   'CMD=',                              00841603
                                   p.p._cmd                             00841703
                  p.p.lwpid = strip(p.p._lwpid)                         00841803
                  End                                                   00841903
               When pos('SERVER=',Line.l) > 0 Then Do                   00842003
                  Parse var Line.l . 'SERVER=',                         00842103
                                   p.p._srv,                            00842203
                                   ' AF=',                              00842303
                                   p.p._srvaf,                          00842403
                                   ' MF=',                              00842503
                                   p.p._srvmf,                          00842603
                                   ' TYPE=',                            00842703
                                   p.p._srvtype                         00842803
                  p.p._srv = strip(p.p._srv)                            00842903
                  p.p._srvaf = strip(p.p._srvaf)                        00843003
                  p.p._srvmf = strip(p.p._srvmf)                        00843103
                  p.p._srvtype = strip(p.p._srvtype)                    00843203
                  End                                                   00843303
               Otherwise                                                00843403
               End                                                      00843503
            End                                                         00843603
         p.0 = p                                                        00843703
         End                                                            00843803
                                                                        00843903
      Otherwise /* any kind of timeout has occured */                   00844003
      End                                                               00844103
   Return                                                               00844203
                                                                        00844303
/*%INCLUDE AO$ERROR */                                                  00845000
                                                                        00850000
