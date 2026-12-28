/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00004100
   Trap Operator commands and respecify                                 00004200
                                                                        00004300
*/                                                                      00004900
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009004
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009204
activity = space(arg1 arg2)                                             00009304
                                                                        00009400
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'                             00009504
                                                                        00009600
If AOTTYPE = 'CMD',                                                     00020904
 ! AOTTYPE = 'TOD' Then Do                                              00021004
   Select                                                               00022004
      When activity = 'START' Then Do                                   00023004
         "TRAP DEL("Src.TrapId"*)"                                      00024002
                                                                        00025000
         "TRAP ADD("Src.TrapId"SDFHSM)",                                00027403
          "CMD('S DFHSM*')",                                            00027501
          "SUPPRESS",                                                   00027600
          "ACTION('EX DFHSM ''START''')",                               00027801
          "LOG",                                                        00027900
          "ENABLE"                                                      00028000
                                                                        00029001
         "TRAP ADD("Src.TrapId"STARTDFHSM)",                            00030003
          "CMD('START DFHSM*')",                                        00031001
          "SUPPRESS",                                                   00032001
          "ACTION('EX DFHSM ''START''')",                               00032101
          "LOG",                                                        00034001
          "ENABLE"                                                      00034101
         End                                                            00034304
                                                                        00034400
      When activity = 'STOP' Then Do                                    00034504
         "TRAP DEL("Src.TrapId"*)"                                      00034602
         End                                                            00034704
                                                                        00034800
      When activity = '' Then Do                                        00034904
         End                                                            00035104
                                                                        00035200
      Otherwise                                                         00035304
/*%INCLUDE AO$EVENT */                                                  00035405
      End                                                               00035504
   End                                                                  00035604
                                                                        00035700
Return                                                                  00035804
                                                                        00035900
                                                                        00051800
/*%INCLUDE AO$ERROR */                                                  00051900
                                                                        00052000
