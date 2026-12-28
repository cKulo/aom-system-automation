/* Rexx */                                                              00001002
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002002
/*%Copyright All Rights Reserved.  */                                   00003002
/*%Copyright Version 01.14  2004.07.27   16:06:35.289683 */             00003114
/*                                                                      00004002
                                                                        00005002
   POVIEND:                                                             00006002
                                                                        00006102
   Terminate a POVI Environment                                         00007002
                                                                        00007102
   Input:                                                               00008002
      argstring    contains the env. name (null implies delete last     00009002
                                           created env)                 00009102
                                                                        00009702
*/                                                                      00009802
                                                                        00009902
/*%INCLUDE AO$TRACE */                                                  00010102
                                                                        00010302
                                                                        00080000
Parse Upper Arg Environment                                             00090006
                                                                        00100000
If GLBVGET('POVIENV') = 1 Then Do                                       00110013
   If Environment = '' Then Environment = POVIENV                       00120013
   If Environment = POVIENV Then Call 'GLBVDEL'('POVIENV')              00130013
   End                                                                  00140012
                                                                        00150012
If Environment >< '' Then Do                                            00160012
   "AFADDR"                                                             00170012
   If GLBVGET('POVIRCON') = 0 Then POVIRCON = 'N'                       00171014
   If POVIRCON = 'N' Then "LOGOFF" Environment                          00180014
   End                                                                  00190012
Else RC = 16                                                            00200012
                                                                        00230000
Return RC                                                               00300006
