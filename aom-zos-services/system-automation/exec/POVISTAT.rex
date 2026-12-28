/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   POVISTAT:                                                            00006000
                                                                        00006100
   Query status of VTAM application                                     00006200
                                                                        00006300
   Input:                                                               00006400
     arg1      Session Identifier                                       00006500
                                                                        00006900
   Output:                                                              00007000
     Status of application                                              00008000
               ACTIVE                                                   00008100
               INACTIVE                                                 00008200
               UNKNOWN SESSION                                          00008300
               UNDEFINED                                                00008400
               STOPPED                                                  00008500
               QUIESCED                                                 00008600
               STATUS UNKNOWN                                           00008700
                                                                        00009000
*/                                                                      00010000
                                                                        00010100
/*%INCLUDE AO$TRACE */                                                  00010200
                                                                        00010300
                                                                        00010400
Parse Arg SessionId                                                     00010500
                                                                        00010600
Call 'SYSVGET'('AOPOVITG')                                              00019000
AOPOVITG"STATUS" SessionId                                              00020000
Call 'GLBVGET'('LINE1')                                                 00030000
'... 'AOPOVITG'STATUS end ...'                                          00040001
                                                                        00050000
Return LINE1                                                            00060000
