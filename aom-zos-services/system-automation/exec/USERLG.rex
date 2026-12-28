/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.01  2005.02.01   10:49:21.537563 */             00031001
                                                                        00032000
/*%INCLUDE AO$EXC */                                                    00052700
/*%INCLUDE AO$ARG */                                                    00052900
                                                                        00053000
Parse Upper Var Arg arg1 arg2 .                                         00054000
                                                                        00055000
If arg2 = '.' Then arg2 = ''                                            00056000
activity = space(arg1 arg2)                                             00057000
                                                                        00058000
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00060000
                                                                        00070000
If AOTTYPE = 'WTO' Then Call LogMessage                                 00080000
                                                                        00188000
If AOTTYPE = 'CMD',                                                     00189000
 ! AOTTYPE = 'TOD' Then Do                                              00190000
                                                                        00200000
   Select                                                               00289800
      When activity = 'START' Then Do                                   00290000
         "TRAP DEL("Src.TrapId"*)"                                      00300000
         "TRAP ADD("Src.TrapId"$$MSGS)",                                00301000
            "WTO('*') ENA AOTRAP NOLOG ACT('EX USERLG')"                00302000
         "TRAP ADD("Src.TrapId"$$CMDS)",                                00303000
            "CMD('*') ENA AOTRAP NOLOG ACT('EX USERLG ''LOG''')"        00304000
         "TRAP ADD("Src.TrapId"IEA630I)",                               00305000
            "CMD('IEA630I *') ENA LOG ACT('EX USERLG ''STOP''')"        00306000
/* IEE042I SYSTEM LOG DATA SET INITIALIZED */                           00306100
         "TRAP ADD("Src.TrapId"IEE042I)",                               00307000
            "CMD('IEE042I *') ENA LOG ACT('EX USERLG ''STOP''')"        00308000
         End                                                            00310000
                                                                        00320000
      When activity = 'LOG ' Then Call LogMessage                       00390000
                                                                        00392000
      When activity = 'STOP' Then Do                                    00393000
         "TRAP DEL("Src.TrapId"*)"                                      00400000
         "AF FREE(USERLG)"                                              00401000
         End                                                            00410000
                                                                        00420000
      Otherwise                                                         00790000
      End                                                               00810000
   End                                                                  00820000
                                                                        00840000
Return                                                                  00880000
                                                                        00890000
LogMessage:                                                             00890100
   RC = logmsg(AOTEXT, 'USER')                                          00891000
   Return                                                               00892000
                                                                        00900000
/*%INCLUDE AO$ERROR */                                                  01629000
