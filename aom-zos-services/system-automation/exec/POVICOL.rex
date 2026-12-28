/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*                                                                      00004001
                                                                        00005001
   POVICOL:                                                             00006002
                                                                        00006102
   Returns the column number of a given position in a response block.   00008007
                                                                        00008202
   Input:                                                               00009002
     arg1: response block                                               00009101
     arg2: position (1-length(arg1))                                    00009206
                                                                        00009302
   Output:                                                              00009402
     a column number (column one is the leftmost column)                00009502
                                                                        00009701
*/                                                                      00009801
                                                                        00009901
/*%INCLUDE AO$TRACE */                                                  00010101
                                                                        00010301
                                                                        00121000
Parse Arg Buffer, Position                                              00130006
                                                                        00131000
If Position = '' Then Position = length(Buffer)                         00132006
Buffer = left(Buffer,Position)                                          00133006
                                                                        00141000
RC = SHARVGET("SYSTEM","AOM.ENV.AFGATE.DLM")                            00142008
                                                                        00171000
Return pos(AOM.ENV.AFGATE.DLM,reverse(Buffer)) - 1                      00190008
