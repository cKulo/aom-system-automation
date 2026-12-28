/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.3  2006.02.14   21:35:29.596197 */              00004000
/*                                                                      00005000
                                                                        00006000
   RXTOD:                                                               00007000
                                                                        00008000
   Input:                                                               00009000
     arg1: time in secs after midnight                                  00009100
                                                                        00009200
   Output:                                                              00009300
           time and date, suitable for TOD(timespec)                    00009400
                                                                        00009500
*/                                                                      00009600
                                                                        00009700
Parse Arg secs                                                          00009800
                                                                        00009901
B = date('B')                                                           00010001
                                                                        00010101
If secs > 86400 Then Do                                                 00011000
   B = B + 1                                                            00020001
   secs = secs - 86400                                                  00030000
   End                                                                  00031001
                                                                        00032001
SS = secs//60                                                           00060201
mins = (secs-SS)/60                                                     00060301
MM = mins//60                                                           00060401
HH = (mins-MM)/60                                                       00060601
                                                                        00061001
timespec = right(HH,2,'0')':'right(MM,2,'0')':'right(SS,2,'0'),         00062001
           date('U', B, 'B')                                            00062101
                                                                        00062201
Return timespec                                                         00063000
