/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   POVIROW:                                                             00006000
                                                                        00006100
   Return the row number for a given a resp buffer and position.        00007104
                                                                        00007300
   Input:                                                               00008000
     arg1: response buffer                                              00009000
     arg2: position                                                     00009100
                                                                        00009200
   Output:                                                              00009300
     Returns row number (row 1 is top row)                              00009400
                                                                        00009700
   Note: If arg2 is omitted, returns total number of rows               00009904
                                                                        00010000
*/                                                                      00010100
                                                                        00010200
/*%INCLUDE AO$TRACE */                                                  00010300
                                                                        00010400
                                                                        00210000
Parse Arg Buffer, Position                                              00220004
                                                                        00221000
If Position = '' Then Position = length(Buffer)                         00230004
Buffer = left(Buffer,Position)                                          00240004
                                                                        00241000
RC = SHARVGET("SYSTEM","AOM.ENV.AFGATE.DLM")                            00242005
                                                                        00270000
/* create translate table */                                            00271001
Any2Blank = copies(' ',256)                                             00280004
Any2Blank = overlay(AOM.ENV.AFGATE.DLM,,                                00300005
                    Any2Blank, c2d(AOM.ENV.AFGATE.DLM)+1)               00301005
                                                                        00310000
Return 2 + (length(space(translate(Buffer,Any2Blank))) % 2)             00380004
