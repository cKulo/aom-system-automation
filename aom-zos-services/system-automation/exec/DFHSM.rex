/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.13  2007.11.20   17:33:59.295510 */             00010312
/*                                                                      00010411
<help>                                                                  00010510
                                                                        00010610
   DFHSM - Hierarchical Storage Manager                                 00010710
                                                                        00010810
   Available Activities                                                 00010910
                                                                        00011010
     START                                                              00011110
     STATUS                                                             00011410
     STOP                                                               00011610
     STOP    CANCEL                                                     00011710
                                                                        00011910
     mfg Kulovits/ITSOC                                                 00012010
                                                                        00012110
</help>                                                                 00012210
*/                                                                      00012611
/*%INCLUDE AO$EXC */                                                    00012700
/*%INCLUDE AO$TRACE */                                                  00012800
/*%INCLUDE AO$ARG */                                                    00012900
                                                                        00013000
Parse Upper Var Arg arg1 arg2 .                                         00013112
                                                                        00013200
If arg2 = '.' Then arg2 = ''                                            00013312
activity = space(arg1 arg2)                                             00013412
                                                                        00013500
jobname = "DFHSM"                                                       00013600
stepname = "DFHSM" /*mvsvar('SYMDEF','S')*/                             00013712
                                                                        00013803
Select                                                                  00013912
   /*%INCLUDE AO$HELP */                                                00014010
   When activity = 'START' Then Do                                      00014112
      "OPER 'S "jobname"."stepname"'"                                   00014208
      End                                                               00014312
                                                                        00014410
   When activity = 'START SUCCESS' Then Do                              00014512
      Call ReplyARC0055A                                                00014612
      End                                                               00014712
                                                                        00014812
   When activity = 'STATUS' Then Do                                     00014912
      Call ZMODIFY 'DFHSM', 'QUERY ACTIVE'                              00015012
      Call ZMODIFY 'DFHSM', 'QUERY WAITING'                             00015112
      Call ZMODIFY 'DFHSM', 'QUERY COMMONQUEUE'                         00015212
      End                                                               00015312
                                                                        00015412
   When activity = 'STOP' Then Do                                       00015512
      "OPER 'F "jobstep(jobname)",STOP PROMOTE'"                        00015612
      End                                                               00015712
                                                                        00015812
   When activity = 'STOP QUICK' Then Do                                 00015912
      "OPER 'F "jobstep(jobname)",STOP'"                                00016012
      End                                                               00016112
                                                                        00016212
   When activity = 'STOP CANCEL' Then Do                                00016312
      Call ZCANCEL 'DFHSM'                                              00016412
      End                                                               00016512
                                                                        00016612
   Otherwise                                                            00016712
/*%INCLUDE AO$EVENT */                                                  00017006
   End                                                                  00018012
/*%INCLUDE AO$INFO */                                                   00018110
Return                                                                  00019012
                                                                        00020000
ReplyARC0055A:                                                          00021012
                                                                        00021112
   RC = REPINFO('*', 'WTOR.')                                           00022012
   If RC = 0 Then Do i = 1 to WTOR.0                                    00023012
/*    Say '---------'                                                   00023112
      Say 'ReplyId' WTOR.õREPLYID.i                                     00023212
      Say 'JobName' WTOR.õJOBNAME.i                                     00023312
      Say 'JobId  ' WTOR.õJOBID.i                                       00023412
      Say 'SysId  ' WTOR.õSYSID.i                                       00023512
      Say 'MsgText' WTOR.õMSGTEXT.i                                     00023612
      Say 'Time   ' WTOR.õTIME.i                                        00023712
      Say 'Date   ' WTOR.õDATE.i */                                     00023812
      If match(WTOR.õMSGTEXT.i, '?## ARC0055A *') Then Do               00024012
         "OPER 'R "WTOR.õREPLYID.i",GO'"                                00024112
         End                                                            00025012
      End                                                               00026012
   Return                                                               00029412
                                                                        00029512
/*%INCLUDE AO$ERROR */                                                  00030000
