/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00004100
   EXEC used by AF/Operator's Resource State Monitor (RSM)              00004200
                                                                        00004300
   Resource Type: TRAPGROUP                                             00004400
   Resource Name: AUTOOPER                                              00004500
                                                                        00004600
   Description:                                                         00004700
                                                                        00004800
*/                                                                      00004900
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009002
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009202
activity = space(arg1 arg2)                                             00009302
                                                                        00009400
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'                             00009502
                                                                        00009600
If AOTTYPE = 'WTO' Then Do                                              00009702
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009802
                         Else Parse Var AOTEXT msgid .                  00009902
   Select                                                               00010002
      When msgid = 'EZZ4308I' Then Call VaryESCDxOnline                 00020002
      Otherwise                                                         00020402
      End                                                               00020502
   End                                                                  00020602
                                                                        00020700
If AOTTYPE = 'CMD',                                                     00020802
 ! AOTTYPE = 'TOD' Then Do                                              00020902
   Select                                                               00021002
      When activity = 'START' Then Do                                   00022002
         "TRAP DEL("Src.TrapId"*)"                                      00023001
                                                                        00024000
/*                                                                      00025000
    EZZ4308I Error: CODE=80103332 DURING ACTIVATION OF DEVICE ESCD0.    00026002
*/                                                                      00026100
         "TRAP ADD("Src.TrapId"EZZ4308I)",                              00026201
          "WTO('EZZ4308I *')",                                          00026300
          "ACTION('EX "Src.Exec"')",                                    00026400
          "LOG",                                                        00026500
          "ENABLE"                                                      00026600
                                                                        00031000
         End                                                            00034102
                                                                        00034200
      When activity = 'STOP' Then Do                                    00034302
         "TRAP DEL("Src.TrapId"*)"                                      00034401
         End                                                            00034502
                                                                        00034600
      When activity = '' Then Do                                        00034702
         End                                                            00034902
                                                                        00035000
      Otherwise                                                         00035102
      End                                                               00035202
   End                                                                  00035302
                                                                        00035400
Return                                                                  00035502
                                                                        00035600
                                                                        00035700
                                                                        00035800
VaryESCDxOnline: Procedure                                              00035902
                                                                        00036000
/*                                                                      00036100
   EZZ4308I Error: CODE=80103332 DURING ACTIVATION OF DEVICE ESCD0.     00036202
   DIAGNOSTIC CODE: 02                                                  00036300
*/                                                                      00036400
                                                                        00036500
   Call GLBVGET 'AOJNAME', 'AOTEXT', 'AOREPID'                          00036602
   Parse Var AOTEXT . 'CODE=' code . 'DEVICE ' device '.' .             00036702
   Select                                                               00036802
      When device = 'ESCD0' Then range = '190-191'                      00036902
      When device = 'ESCD1' Then range = '194-195'                      00037002
      Otherwise Return                                                  00038202
      End                                                               00038302
                                                                        00038400
   RC = REDIRECT("line.", "*")                                          00038502
   "OPER 'V "range",online' RESP"                                       00038700
                                                                        00038800
   Do i = 1 to line.0                                                   00038902
      Say "line."i">>"line.i                                            00039002
      End                                                               00039102
                                                                        00039200
   Return                                                               00040002
                                                                        00040100
                                                                        00040200
/*%INCLUDE AO$ERROR */                                                  00051400
                                                                        00051500
