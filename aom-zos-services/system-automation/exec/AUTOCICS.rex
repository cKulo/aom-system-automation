/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.6  2008.09.22   08:51:48.132392 */              00003105
/*                                                                      00004000
<help>                                                                  00004100
   This EXEC runs various automation methods for CICS systems.          00004200
                                                                        00004300
   Available activities                                                 00004402
                                                                        00004500
      START                                                             00004600
      STOP                                                              00004700
                                                                        00004800
</help>                                                                 00004900
*/                                                                      00005000
/*%INCLUDE AO$EXC */                                                    00005100
/*%INCLUDE AO$TRACE */                                                  00005200
/*%INCLUDE AO$ARG */                                                    00005300
                                                                        00005400
Parse Upper Var Arg arg1 arg2 .                                         00005500
                                                                        00005600
If arg2 = '.' Then arg2 = ''                                            00005700
activity = space(arg1 arg2)                                             00005800
                                                                        00005900
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID', 'AOJNAME'                  00006000
                                                                        00007000
If AOTTYPE = 'WTO' Then Do                                              00008000
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009000
                         Else Parse Var AOTEXT msgid .                  00010000
   Select                                                               00010100
      When msgid = 'DFHAC2236' Then Call SendMail                       00010201
      Otherwise                                                         00012000
      End                                                               00013000
   End                                                                  00014000
                                                                        00015000
If AOTTYPE = 'CMD',                                                     00016000
 ! AOTTYPE = 'TOD' Then Do                                              00017000
   Select                                                               00018000
/*%INCLUDE AO$HELP */                                                   00019000
      When activity = 'START' Then Do                                   00020000
         "TRAP DEL("Src.TrapId"*)"                                      00021000
                                                                        00022000
/*                                                                      00023000
DFHAC2236 04/06/22 14:04:31 CICSP5 Transaction DD50 abend ASRA in       00023100
program D2U204 term Z7D2. Updates to local recoverable                  00023200
           resources will be backed out.                                00023300
*/                                                                      00026000
         "TRAP ADD("Src.TrapId"DFHAC2236)",                             00027000
          "WTO('DFHAC2236 *')",                                         00027100
          "ACTION('EX "Src.Exec"')",                                    00027200
          "LOG",                                                        00027300
          "ENABLE"                                                      00027400
         End                                                            00035500
                                                                        00035600
      When activity = 'STOP' Then Do                                    00035700
         "TRAP DEL("Src.TrapId"*)"                                      00035800
         End                                                            00035900
                                                                        00036000
      Otherwise                                                         00036100
      End                                                               00036200
   End                                                                  00036300
                                                                        00036400
/*%INCLUDE AO$INFO */                                                   00036500
Return                                                                  00036600
                                                                        00036700
                                                                        00036800
SendMail:                                                               00036901
                                                                        00037001
   Call GLBVGET 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID'              00037101
                                                                        00037201
   Tt = "eMail(KUL,ONCALL-MVS)"                                         00037305
   Cc = ""                                                              00037401
                                                                        00037601
   Queue 'Trapped by 'AOTRAP                                            00037701
   Queue 'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             00037801
   Queue ' '                                                            00037901
   Queue AOTEXT                                                         00038001
                                                                        00038101
   mlwto = GLBVGET('AOTXT#')                                            00038201
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 00038301
      ret = GLBVGET('AOTXT'i)                                           00038401
      Queue value('AOTXT'i)                                             00038501
      End                                                               00038601
                                                                        00038701
   Call aom$smtp '',,                                                   00039901
                 Tt,,                                                   00040001
                 Cc,,                                                   00040101
                 '',,                                                   00040204
                 AOTEXT,,                                               00040303
                 'QUEUE'                                                00040403
   Return                                                               00041001
                                                                        00050000
/*%INCLUDE AO$ERROR */                                                  00061600
                                                                        00061700
