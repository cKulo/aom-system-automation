/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
                                                                        00004001
/*%INCLUDE AO$EXC */                                                    00006001
/*%INCLUDE AO$TRACE */                                                  00006104
/*%INCLUDE AO$ARG */                                                    00007001
                                                                        00008001
Call GLBVGET 'AOTTYPE','AOTEXT','AOJNAME','AOJTYPE','AOTRAP'            00008109
Call SYSVGET 'AOSYSID'                                                  00008209
                                                                        00008302
If aottype = 'WTO' Then Do                                              00008409
   msg = aojname aotrap": "aotext                                       00008505
/* Call aom$afr 'SEND' 'AFR1' msg */                                    00008609
   Say aojname aotrap": "aotext                                         00008709
   Exit                                                                 00008809
   End                                                                  00008909
                                                                        00009002
If aottype = 'CMD' Then Do                                              00009109
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00009209
                                                                        00009301
   If arg2 = '.' Then arg2 = ''                                         00009409
   activity = space(arg1 arg2)                                          00009509
                                                                        00009601
   Select                                                               00009709
      When activity = 'START' Then Do                                   00009809
         "TRAP DEL(DFHõõõõ"arg3")"                                      00009910
         "TRAP ADD(DFHõõõõ"arg3")",                                     00010010
          "WTO('*')",                                                   00010101
          "DAYS(MON TUE WED THU FRI SAT SUN)",                          00010201
          "SYSID("aosysid")",                                           00010301
          "ACTION('EX DFH####')",                                       00010410
          "ENABLE LOG JOBNAME("arg3")"                                  00010501
         End                                                            00010709
      When activity = 'STOP' Then Do                                    00010809
         "TRAP DEL(DFHõõõõ"arg3")"                                      00010910
         End                                                            00011009
      Otherwise                                                         00011409
/*%INCLUDE AO$EVENT */                                                  00011508
      End                                                               00011609
   End                                                                  00011709
Return                                                                  00011809
                                                                        00011901
/*%INCLUDE AO$ERROR */                                                  00012001
                                                                        00012101
