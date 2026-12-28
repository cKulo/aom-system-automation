/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021009
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021409
/*%INCLUDE AO$TRACE */                                                  00021511
/*%INCLUDE AO$ARG */                                                    00021609
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021814
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022014
activity = space(arg1 arg2)                                             00022114
                                                                        00022200
Call SYSVGET 'AOSYSID'                                                  00022314
                                                                        00022505
Select                                                                  00022614
   When activity = 'START' Then Do                                      00022714
      "OPER 'S DLF,SUB=MSTR'"                                           00022800
      End                                                               00022914
                                                                        00023000
   When activity = 'STOP' Then Do                                       00023114
      jobstep = jobstep('DLF')                                          00023200
      "WAIT WTO('COF536I DLF MODIFY COMMAND PROCESSING COMPLETED*')",   00023300
           "JOBNAME(DLF)",                                              00023400
           "AFTER('OPER ''F "jobstep",MODE=QUIESCE''')",                00023500
           "SYSID('"aosysid"')",                                        00023606
           "SECONDS(20)"                                                00023700
      RC=GLBVGET('AOCASE')                                              00023814
      Select                                                            00023914
         When AOCASE=1 Then Do                                          00024014
            "OPER 'P "jobstep"'"                                        00025000
            End                                                         00028014
         When AOCASE=11 Then Do   /* time out */                        00028114
            Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00028214
            End                                                         00028414
         Otherwise Nop                                                  00028514
         End                                                            00028614
      End                                                               00028714
                                                                        00028803
   Otherwise                                                            00028914
/*%INCLUDE AO$EVENT */                                                  00029013
   End                                                                  00029214
                                                                        00029303
Return                                                                  00029414
                                                                        00029500
/*%INCLUDE AO$ERROR */                                                  00030009
                                                                        00040000
