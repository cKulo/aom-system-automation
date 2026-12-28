/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   POVITRAC:                                                            00006000
                                                                        00007000
   Trace POVI line variables                                            00008008
                                                                        00008101
   Input:                                                               00008201
     arg1     Trace pattern (valid pattern: I O)                        00008308
                                                                        00008400
*/                                                                      00009500
                                                                        00009600
/*%INCLUDE AO$EXC */                                                    00009701
/*%INCLUDE AO$TRACE */                                                  00009800
/*%INCLUDE AO$PARSE */                                                  00009900
                                                                        00010000
                                                                        00010101
Parse Upper Arg TracePattern, VarPrefix                                 00010208
                                                                        00010405
If VarPrefix = '' Then VarPrefix = 'LINE'                               00010508
                                                                        00010605
RC = SHARVGET("SYSTEM", "AOM.ENV.AFGATE.Trace")                         00011709
                                                                        00011801
If verify(TracePattern,AOM.ENV.AFGATE.Trace) = 0 Then Do                00012009
   Call 'GLBVGET' VarPrefix'#'                                          00013008
   If RESULT = 0 Then line# = 0                                         00014008
                 Else line# = value(VarPrefix !! '#')                   00015008
   Do i = 1 to line#                                                    00060008
      Call 'GLBVGET' VarPrefix !! i, 'NOTRUNC'                          00061008
      line = left(value(VarPrefix !! i),132)                            00062008
      If line <> '' Then,                                               00090008
         Say 'POVI 'TracePattern'('right(i,2)') >'line'<'               00091008
      End                                                               00100008
   End                                                                  00100108
                                                                        00101000
Return                                                                  00110008
                                                                        00130001
/*%INCLUDE AO$ERROR */                                                  00140001
                                                                        00150001
