/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits.  */               00011000
/*%Copyright All Rights Reserved.  */                                   00012000
/*                                                                      00019600
<help>                                                                  00019700
                                                                        00019800
   Terminate any running process                                        00019900
                                                                        00020100
   Available activities                                                 00020201
                                                                        00020300
      START                                                             00020400
      STOP                                                              00021000
                                                                        00021100
</help>                                                                 00021400
*/                                                                      00021500
                                                                        00021600
/*%INCLUDE AO$EXC */                                                    00021700
/*%INCLUDE AO$TRACE */                                                  00021800
/*%INCLUDE AO$ARG */                                                    00021900
                                                                        00022000
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00022100
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00022200
                                                                        00022300
If AOTTYPE = 'WTO' Then Do                                              00022400
   Return                                                               00022500
   End                                                                  00022600
                                                                        00022700
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00022800
   Parse Upper Var Arg arg1 arg2 .                                      00022900
   Parse Var Arg . . arg3                                               00023000
   If arg2 = '.' Then arg2 = ''                                         00023100
   activity = space(arg1 arg2)                                          00023200
                                                                        00023300
   Select                                                               00023400
/*%INCLUDE AO$HELP */                                                   00023500
                                                                        00023600
      When activity = 'START' Then Do                                   00023700
         "TRAP DEL("Src.Trapid"*)"                                      00023800
         End                                                            00027400
                                                                        00027500
      When activity = 'LIST DAEMONS' Then Do                            00027600
         "OPER 'D OMVS,U=OMVSKERN'"                                     00027700
         End                                                            00027800
                                                                        00027900
      When activity = 'ENABLE' Then Do                                  00028000
         "TRAP ENABLE("Src.Trapid"0*)"                                  00028100
         End                                                            00028200
                                                                        00028300
      When activity = 'DISABLE' Then Do                                 00028400
         "TRAP DISABLE("Src.Trapid"0*)"                                 00028500
         End                                                            00028600
                                                                        00028700
      When activity = 'STOP' Then Do                                    00031100
         /*                                                             00031200
            F bpxoinit,shutdown=forkinit                                00031300
            shutdown daemons                                            00031400
            shutdown remaining processes                                00031500
            mode or unmount all file systems:                           00031600
               f bpxoinit,shutdown=fileowner                            00031700
            F bpxoinit,shutdown=forkinit                                00031800
         */                                                             00031900
         Call TerminateProcesses arg3                                   00032000
         "TRAP DEL("Src.Trapid"*)"                                      00034000
         End                                                            00034100
                                                                        00034200
      Otherwise                                                         00034300
      Queue "Exec" Src.Exec "does not support activity" activity        00034400
      End                                                               00034500
   End                                                                  00034600
                                                                        00034700
/*%INCLUDE AO$INFO */                                                   00034800
Return                                                                  00034900
                                                                        00035000
                                                                        00036000
TerminateProcesses:                                                     00036100
                                                                        00036200
   Parse Arg LoopCtrl SleepSeconds .                                    00037000
                                                                        00038000
   If datatype(LoopCtrl,'W') = 0 Then LoopCtrl = 3                      00039000
   If datatype(SleepSeconds,'W') = 0 Then SleepSeconds = 10             00040000
                                                                        00050000
   If syscalls('ON') > 3 Then Do                                        00060000
      Say 'Unable to establish the SYSCALL environment'                 00070000
      Return                                                            00080000
      End                                                               00090000
                                                                        00091000
   Address syscall                                                      00100000
                                                                        00110000
   "getpid"                                                             00120000
   mypid = retval                                                       00130000
   "open /dev/console" O_WRONLY                                         00140000
   fdConsole = retval                                                   00140100
                                                                        00140200
   p. = ''                                                              00140300
   "getpsent p."                                                        00140400
   Queue 'The following processes are running:'                         00140500
   Call DisplayProcesses                                                00140600
                                                                        00140700
/*                                                                      00140800
   Call SendSignal sigterm 'SIGTERM'                                    00140900
   Call WaitKill                                                        00141000
   If p.0 < 3 Then Return                                               00141100
                                                                        00141200
   Call SendSignal sigkill 'SIGKILL'                                    00141300
   Call WaitKill                                                        00142000
   If p.0 < 3 Then Return                                               00143000
*/                                                                      00144000
   Queue 'The following processes did not terminate:'                   00145000
   Call DisplayProcesses mypid 1                                        00145100
   "close" fdConsole                                                    00341000
   Return                                                               00350000
                                                                        00360000
                                                                        00361000
DisplayProcesses:                                                       00361100
                                                                        00361200
   Parse arg ignore                                                     00361300
                                                                        00361400
   Do i = 1 to p.0                                                      00362000
      pid = p.i.ps_pid                                                  00363000
      If wordpos(pid, ignore) > 0 Then Iterate                          00364000
      state = p.i.ps_state                                              00365000
      Select                                                            00366000
         When state=PS_RUN     Then state='RUN'                         00367000
         When state=PS_WAITO   Then state='K-WAIT'                      00368000
         When state=PS_CHILD   Then state='CHILD'                       00369000
         When state=PS_ZOMBIE  Then state='ZOMBIE'                      00369100
         When state=PS_FORK    Then state='FORK'                        00369200
         When state=PS_SLEEP   Then state='SLEEP'                       00369300
         When state=PS_WAITC   Then state='C-WAIT'                      00369400
         When state=PS_WAITF   Then state='F-WAIT'                      00369500
         When state=PS_MSGRCV  Then state='MSGRCV'                      00369600
         When state=PS_MSGSND  Then state='MSGSND'                      00369700
         When state=PS_SEMWT   Then state='SEM-WT'                      00369800
         When state=PS_FREEZE  Then state='FREEZE'                      00369900
         When state=PS_QUIESCE Then state='QUIESCE'                     00370000
         When state=PS_ZOMBIE2 Then state='ZOMBIE2'                     00370100
         When state=PS_PAUSE   Then state='PAUSE'                       00370200
         Otherwise                                                      00370300
         End                                                            00370400
      Queue   right(pid,10) left(state,8) p.i.ps_cmd p.i.ps_path        00370500
      End                                                               00370600
   Return                                                               00370700
                                                                        00370800
                                                                        00370900
SendSignal:                                                             00371000
   Parse Arg sig signm                                                  00380000
   Call WTO 'Attempting to terminate active processes With' signm       00390000
   p. = ''                                                              00400000
   "getpsent p."                                                        00410000
   Do i = 1 to p.0                                                      00420000
      pid = p.i.ps_pid                                                  00430000
      If pid = mypid ! pid = 1 Then Iterate                             00440000
say   "kill" pid sig                                                    00450000
      End                                                               00460000
   Return                                                               00470000
                                                                        00480000
                                                                        00481000
WaitKill:                                                               00490000
   Do j = 1 to LoopCtrl                                                 00500000
      "sleep" SleepSeconds                                              00510000
      "getpsent p."                                                     00520000
      If p.0 < 3 Then Leave                                             00530000
      End                                                               00540000
   Return                                                               00550000
                                                                        00560000
                                                                        00750000
WTO:                                                                    00760000
   Parse Arg msg                                                        00770000
   Say msg                                                              00780000
   msg = msg !! ESC_N                                                   00790000
   "write (fdConsole) msg"                                              00800000
   Return                                                               00810000
                                                                        00820000
                                                                        00830000
/*%INCLUDE AO$ERROR */                                                  00840000
                                                                        00850000
