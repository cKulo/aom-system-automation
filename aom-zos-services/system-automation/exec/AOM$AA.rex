/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.2  2006.08.10   11:25:40.652346 */              00003101
/*                                                                      00003200
                                                                        00003300
   This EXEC start the Alert Adapter for OMC Gateway.                   00003400
                                                                        00003600
*/                                                                      00003700
                                                                        00003800
/*%INCLUDE AO$EXC */                                                    00003900
/*%INCLUDE AO$TRACE */                                                  00004000
/*%INCLUDE AO$ARG */                                                    00004100
                                                                        00004200
Parse Upper Var Arg arg1 arg2 .                                         00004300
                                                                        00004400
If arg2 = '.' Then arg2 = ''                                            00004500
activity = space(arg1 arg2)                                             00004600
                                                                        00004700
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00004800
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00004900
                                                                        00005000
If AOTTYPE = 'WTO' Then Do                                              00006000
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00007000
                         Else Parse Var AOTEXT msgid .                  00008000
   Select                                                               00009000
      When msgid = '' Then NOP                                          00009100
      Otherwise                                                         00009300
      End                                                               00009400
   End                                                                  00009500
                                                                        00009600
If AOTTYPE = 'CMD',                                                     00009700
 ! AOTTYPE = 'TOD' Then Do                                              00009800
   Select                                                               00009900
/*%INCLUDE AO$HELP */                                                   00010000
                                                                        00010100
      When activity = 'START' Then Do                                   00010500
         "TRAP DEL("Src.TrapId"*)"                                      00011000
         RC = SHARVGET("SYSTEM","SYS.S")                                00011101
                                                                        00011301
         "EX KOGAMX00 'OAM"SYS.S"AA'"                                   00011401
         End                                                            00018900
                                                                        00019000
      Otherwise                                                         00021700
/*%INCLUDE AO$EVENT */                                                  00021800
      End                                                               00021900
   End                                                                  00022000
                                                                        00022100
/*%INCLUDE AO$INFO */                                                   00022200
Return                                                                  00022300
                                                                        00022400
                                                                        00022500
/*%INCLUDE AO$ERROR */                                                  00029000
                                                                        00030000
