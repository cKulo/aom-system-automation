/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*                                                                      00021100
<help>                                                                  00021200
                                                                        00021300
   HCMDISP    HCM Dispatcher, enables communication from HCM client     00021400
              to HCD Server via TCP/IP protocol.                        00021500
                                                                        00021600
   Available activities                                                 00021702
                                                                        00021800
      START                                                             00021900
      STOP                                                              00022500
                                                                        00022600
</help>                                                                 00022900
*/                                                                      00023000
                                                                        00023100
/*%INCLUDE AO$EXC */                                                    00023200
/*%INCLUDE AO$TRACE */                                                  00023300
/*%INCLUDE AO$ARG */                                                    00023400
                                                                        00023500
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00023600
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00023700
                                                                        00023800
Parse Upper Var Arg arg1 arg2 .                                         00024400
Parse Var Arg . . arg3                                                  00024500
If arg2 = '.' Then arg2 = ''                                            00024600
activity = space(arg1 arg2)                                             00024700
                                                                        00024800
jobname = "HCMDISP"                                                     00024900
                                                                        00025000
Select                                                                  00025100
/*%INCLUDE AO$HELP */                                                   00025200
                                                                        00026300
   When activity = 'START' Then Do                                      00026500
      "OPER 'S "jobname"'"                                              00026600
      End                                                               00026700
                                                                        00026800
   When activity = 'STOP' Then Do                                       00026900
      "OPER 'C "jobstep(jobname)"'"                                     00027000
      End                                                               00027100
                                                                        00027200
   Otherwise                                                            00027300
/*%INCLUDE AO$EVENT */                                                  00027400
   End                                                                  00027500
/*%INCLUDE AO$INFO */                                                   00027601
Return                                                                  00028000
                                                                        00028100
/*%INCLUDE AO$ERROR */                                                  00028200
                                                                        00028300
