/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.1  2006.08.24   15:47:09.852556 */              00021100
/*                                                                      00021200
<help>                                                                  00021300
                                                                        00021400
   AOMAA      Alert Adapter for Omegacenter Gateway for MVS             00021500
                                                                        00021600
   Available activities                                                 00021700
                                                                        00021800
      START                                                             00021900
      STOP                                                              00022000
      STOP CANCEL                                                       00022100
                                                                        00022200
</help>                                                                 00022300
*/                                                                      00022400
                                                                        00022500
/*%INCLUDE AO$EXC */                                                    00022600
/*%INCLUDE AO$TRACE */                                                  00022700
/*%INCLUDE AO$ARG */                                                    00022800
                                                                        00022900
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00023000
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00023100
                                                                        00024000
Parse Upper Var Arg arg1 arg2 .                                         00024100
Parse Var Arg . . arg3                                                  00024200
If arg2 = '.' Then arg2 = ''                                            00024300
activity = space(arg1 arg2)                                             00024400
                                                                        00024500
jobname = "AOMAA"                                                       00024600
                                                                        00024700
Select                                                                  00024800
/*%INCLUDE AO$HELP */                                                   00024900
                                                                        00025000
   When activity = 'START' Then Do                                      00026000
      "OPER 'S "jobname"'"                                              00026100
      End                                                               00026200
                                                                        00026300
   When activity = 'STOP' Then Do                                       00026400
      "OPER 'P "jobstep(jobname)"'"                                     00026500
      End                                                               00026600
                                                                        00026700
   When activity = 'STOP CANCEL' Then Do                                00026800
      "OPER 'C "jobstep(jobname)"'"                                     00026900
      End                                                               00027000
                                                                        00027100
   Otherwise                                                            00027200
/*%INCLUDE AO$EVENT */                                                  00027300
   End                                                                  00027400
/*%INCLUDE AO$INFO */                                                   00027500
Return                                                                  00027600
                                                                        00027700
/*%INCLUDE AO$ERROR */                                                  00027800
                                                                        00027900
