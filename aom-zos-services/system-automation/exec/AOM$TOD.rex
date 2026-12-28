/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   This exec is not active                                              00033000
                                                                        00033100
*/                                                                      00033200
Return                                                                  00033302
                                                                        00033400
/*%INCLUDE AO$EXC */                                                    00033500
/*%INCLUDE AO$TRACE */                                                  00033600
/*%INCLUDE AO$ARG */                                                    00033700
                                                                        00033800
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00033902
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00034002
                                                                        00034100
If AOTTYPE = 'WTO' Then Do                                              00035002
   Return                                                               00150002
   End                                                                  00160002
                                                                        00170000
If AOTTYPE = 'CMD',                                                     00171002
 ! AOTTYPE = 'TOD' Then Do                                              00172002
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00190002
   If arg2 = '.' Then arg2 = ''                                         00200002
   activity = space(arg1 arg2)                                          00210002
                                                                        00220000
   Select                                                               00230002
      When activity = 'START' Then Do                                   00240002
         "TRAP DEL("Src.TrapId"*)"                                      00250001
         id = 0                                                         00260000
                                                                        00261000
         "TRAP ADD("TrapId()")",                                        00270000
                   "TOD(24:00:00)",                                     00280000
                   "interval(24:00:00)",                                00290000
                   "ENABLE LOG",                                        00300000
                   "ACTION('OPER ''W L''')"                             00310000
                                                                        00650000
         End                                                            00660002
                                                                        00670000
      When activity = 'ENABLE' Then Do                                  00680002
         "TRAP CHANGE("Src.TrapId"*) ENABLE"                            00690001
         End                                                            00700002
                                                                        00710000
      When activity = 'DISABLE' Then Do                                 00720002
         "TRAP CHANGE("Src.TrapId"*) DISABLE"                           00730001
         End                                                            00740002
                                                                        00750000
      When activity = 'STOP' Then Do                                    00760002
         "TRAP DEL("Src.TrapId"*)"                                      00770001
         End                                                            00771002
                                                                        00772000
      Otherwise                                                         00773002
         Call INFO "Exec" Src.Exec "does not support activity" activity 00774002
      End                                                               00775002
   End                                                                  00776002
                                                                        00777000
Return                                                                  00778002
                                                                        00779000
/* Returns an unique TRAP Identifier */                                 00780000
                                                                        00790000
TrapId:                                                                 00847000
   Return Src.TrapId''right(value('id',id+1),8,'0')                     00848002
                                                                        00849000
                                                                        00850000
/*%INCLUDE AO$ERROR */                                                  00860000
                                                                        00870000
