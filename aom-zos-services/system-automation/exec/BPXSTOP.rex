/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits.  */               00011000
/*%Copyright All Rights Reserved.  */                                   00012000
                                                                        00013000
/*                                                                      00014000
    Terminate any running process (and unmount all file systems.)       00015002
                                                                        00015102
    With sysplex shared HFS unmount of file systems no longer done!!    00015202
    KCH 2000.11.13                                                      00015302
                                                                        00016000
*/                                                                      00017000
                                                                        00018000
/*%INCLUDE AO$EXC */                                                    00019000
/*%INCLUDE AO$TRACE */                                                  00019100
/*%INCLUDE AO$ARG */                                                    00019200
                                                                        00019300
parse upper var arg LoopCtrl SleepSeconds .                             00019400
                                                                        00019500
if datatype(LoopCtrl,'W') = 0 then LoopCtrl = 3                         00019601
if datatype(SleepSeconds,'W') = 0 then SleepSeconds = 10                00019701
                                                                        00019800
if syscalls('ON') > 3 then                                              00019900
   do                                                                   00020000
   say 'Unable to establish the SYSCALL environment'                    00030000
   return                                                               00040000
   end                                                                  00050000
address syscall                                                         00060000
                                                                        00070000
"getpid"                                                                00080000
mypid = retval                                                          00090000
"open /dev/console" O_WRONLY                                            00100000
fdConsole = retval                                                      00110000
                                                                        00120000
call TerminateProcesses                                                 00130000
/*call UnmountAllFS MTM_IMMED*/                                         00140002
                                                                        00140101
"close" fdConsole                                                       00141001
return 0                                                                00150000
                                                                        00160000
TerminateProcesses:                                                     00170000
   call SendSignal sigterm 'SIGTERM'                                    00180000
   call WaitKill                                                        00190000
   if p.0 < 3 then return                                               00200000
                                                                        00210000
   call SendSignal sigkill 'SIGKILL'                                    00220000
   call WaitKill                                                        00230000
   if p.0 < 3 then return                                               00240000
                                                                        00250000
   call WTO 'The following processes did not terminate:'                00260000
   do i = 1 to p.0                                                      00270000
      pid = p.i.ps_pid                                                  00280000
      if pid = mypid ! pid = 1 then iterate                             00290000
      state = p.i.ps_state                                              00300000
      select                                                            00310000
         when state=PS_RUN     then state='RUN'                         00320000
         when state=PS_WAITO   then state='K-WAIT'                      00330000
         when state=PS_CHILD   then state='CHILD'                       00340000
         when state=PS_ZOMBIE  then state='ZOMBIE'                      00350000
         when state=PS_FORK    then state='FORK'                        00360000
         when state=PS_SLEEP   then state='SLEEP'                       00370000
         when state=PS_WAITC   then state='C-WAIT'                      00380000
         when state=PS_WAITF   then state='F-WAIT'                      00390000
         when state=PS_MSGRCV  then state='MSGRCV'                      00400000
         when state=PS_MSGSND  then state='MSGSND'                      00410000
         when state=PS_SEMWT   then state='SEM-WT'                      00420000
         when state=PS_FREEZE  then state='FREEZE'                      00430000
         when state=PS_QUIESCE then state='QUIESCE'                     00440000
         when state=PS_ZOMBIE2 then state='ZOMBIE2'                     00450000
         when state=PS_PAUSE   then state='PAUSE'                       00460000
         otherwise                                                      00470000
         end                                                            00480000
      call WTO right(pid,10) left(state,8) p.i.ps_cmd p.i.ps_path       00490000
      end                                                               00500000
   return                                                               00510000
                                                                        00520000
SendSignal:                                                             00530000
   parse arg sig signm                                                  00540000
   call WTO 'Attempting to terminate active processes with' signm       00550000
   p. = ''                                                              00560000
   "getpsent p."                                                        00570000
   do i = 1 to p.0                                                      00580000
      pid = p.i.ps_pid                                                  00590000
      if pid = mypid ! pid = 1 then iterate                             00600001
      "kill" pid sig                                                    00610000
      end                                                               00620000
   return                                                               00630000
                                                                        00640000
WaitKill:                                                               00650000
   do j = 1 to LoopCtrl                                                 00660000
      "sleep" SleepSeconds                                              00670000
      "getpsent p."                                                     00680000
      if p.0 < 3 then leave                                             00690000
      end                                                               00700000
   return                                                               00710000
                                                                        00720000
/*                                                                      00721002
UnmountAllFS:                                                           00730000
   parse arg flags                                                      00740000
                                                                        00750000
   call WTO 'Unmounting all file systems'                               00760000
   do until didone = 0                                                  00770000
      didone = 0                                                        00780000
      "getmntent m."                                                    00790000
      do i = 1 to m.0                                                   00800000
         "unmount (m.mnte_fsname.i)" flags                              00810000
         if retval <> -1 then didone=1                                  00820000
         end                                                            00830000
      end                                                               00840000
   m. = ''                                                              00850000
   "getmntent m."                                                       00860000
   if m.mnte_fsname.1 <> 'SYSROOT' then do i = 1 to m.0                 00870000
      call WTO 'Unmount failed for' strip(m.mnte_fsname.i)              00880000
      end                                                               00890000
   return                                                               00900000
*/                                                                      00901002
                                                                        00910000
WTO:                                                                    00920000
   parse arg msg                                                        00930000
   say msg                                                              00940000
   msg = msg !! ESC_N                                                   00950000
   "write (fdConsole) msg"                                              00960000
   return                                                               00970000
                                                                        00980000
                                                                        00990001
/*%INCLUDE AO$ERROR */                                                  01000001
                                                                        01010001
