/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*                                                                      00004001
                                                                        00005001
   POVIPLAY:                                                            00006001
                                                                        00006101
   Play POVI scripts                                                    00007001
                                                                        00007101
   Input:                                                               00008001
      arg1: script name (optional)                                      00009001
      arg2: any stack options                                           00009101
                                                                        00009201
   Output:                                                              00009301
      Returns a response buffer                                         00009401
                                                                        00009501
   Note: When arg1 is null, POVIPLAY just returns the                   00009609
         current screen image. Used for asynch. updates                 00009701
                                                                        00009801
*/                                                                      00009901
                                                                        00010001
/*%INCLUDE AO$TRACE */                                                  00020001
/*%INCLUDE AO$PARSE */                                                  00021006
                                                                        00030006
                                                                        00040006
Parse Arg ScriptName, option                                            00110009
                                                                        00130000
StackOption = word(zstack(Src.Mode,option),1)                           00140009
                                                                        00150000
If ScriptName <> '' Then Do                                             00310009
   Call 'SYSVGET'('AOPOVITG')                                           00311009
   "'"AOPOVITG"RC"  ScriptName "'"                                      00330009
   End                                                                  00331009
                                                                        00340000
Call "ZRESPBUF" RESULT, StackOption, 'LINE'                             00360009
Return RESULT                                                           00370009
