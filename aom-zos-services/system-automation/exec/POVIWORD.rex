/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   POVIWORD:                                                            00006000
                                                                        00006100
   Returns a word from a line in a Buffer                               00006200
                                                                        00007100
   Input:                                                               00008000
      arg1: Buffer                                                      00009000
      arg2: Line#                                                       00009100
      arg3: Word#                                                       00009200
                                                                        00009300
*/                                                                      00009400
                                                                        00009500
/*%INCLUDE AO$TRACE */                                                  00009600
                                                                        00009700
                                                                        00060000
Parse Arg Buffer, Line#, Word#                                          00070002
                                                                        00071000
If datatype(Line#,'Num')=0 Then Do                                      00080002
    Say 'Incorrect Call to POVIWORD, line number must be Numeric'       00090002
    Return 0                                                            00100002
    End                                                                 00110002
                                                                        00111000
If datatype(Word#,'Num')=0 Then Do                                      00120002
    Say 'Incorrect Call to POVIWORD, word number must be Numeric'       00130002
    Return 0                                                            00140002
    End                                                                 00150002
                                                                        00160000
Return word(POVILINE(Buffer,Line#),Word#)                               00170002
