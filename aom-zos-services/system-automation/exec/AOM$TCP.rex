/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.04  2004.12.14   18:38:35.135124 */             00003104
/*                                                                      00003200
                                                                        00003300
   Define and activate all required TCP/IP Links                        00003400
                                                                        00003500
   Activities:    START                                                 00003600
                  START COMM                                            00003700
                  START LINK                                            00003800
                  STOP LINK                                             00003900
                  STOP COMM                                             00004000
                                                                        00004100
*/                                                                      00004200
/*%INCLUDE AO$EXC */                                                    00004300
/*%INCLUDE AO$TRACE */                                                  00004400
/*%INCLUDE AO$ARG */                                                    00004500
                                                                        00004600
RC.OK                       = 0                                         00004700
RC.ServerAlreadyActive      = 2302                                      00004800
RC.LinkDuplicateEntry       = 1004                                      00004900
RC.LinkAlreadyActive        = 1102                                      00005000
                                                                        00006000
Parse Upper Var Arg arg1 arg2 arg3 .                                    00007000
                                                                        00008000
If arg2 = '.' Then arg2 = ''                                            00009000
activity = space(arg1 arg2)                                             00010000
                                                                        00011000
Signal off Error                                                        00011400
                                                                        00011500
Select                                                                  00011600
   When activity = 'START' Then Do                                      00011800
      "COMM START TYPE(TCPIP) PORT(2089)"                               00012003
      End                                                               00013001
                                                                        00019400
   When activity = 'STOP' Then Do                                       00024100
      "COMM STOP TYPE(TCPIP)"                                           00024300
      End                                                               00024500
                                                                        00024600
   Otherwise                                                            00025500
      Queue "Exec" Src.Exec "does not support activity" activity        00025600
   End                                                                  00025700
                                                                        00025800
/*%INCLUDE AO$INFO */                                                   00025904
Return                                                                  00026200
                                                                        00026400
                                                                        00026500
                                                                        00027200
/*%INCLUDE AO$ERROR */                                                  00027300
                                                                        00027400
