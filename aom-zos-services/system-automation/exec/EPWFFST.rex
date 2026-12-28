/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021008
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021408
/*%INCLUDE AO$TRACE */                                                  00021510
/*%INCLUDE AO$ARG */                                                    00021608
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021813
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022013
activity = space(arg1 arg2)                                             00022113
                                                                        00022200
Call SYSVGET 'AOSYSID'                                                  00022313
                                                                        00022504
Select                                                                  00022613
   When activity = 'START' Then Do                                      00022713
      "OPER 'S EPWFFST.FFST,SUB=MSTR'"                                  00022800
      End                                                               00022913
                                                                        00023000
   When activity = 'STOP' Then Do                                       00023113
      "WAIT WTO('* EPW0309I *')",                                       00023200
           "AFTER('OPER ''P "jobstep('EPWFFST')"''')",                  00023300
           "SYSID('"aosysid"')",                                        00023405
           "SECONDS(20)"                                                00023500
      RC=GLBVGET('AOCASE')                                              00023613
      Select                                                            00023713
         When AOCASE=1 Then Do                                          00023813
            replyid = repid("EPWFFST")                                  00023900
            If replyid <> '' Then "OPER 'R "replyid",YES'"              00024013
               Return 0                                                 00024113
            End                                                         00024213
         When AOCASE=11 Then Do   /* time out */                        00024313
            Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00024413
            End                                                         00024513
         Otherwise Nop                                                  00024613
         End                                                            00024713
      End                                                               00025013
                                                                        00025103
   Otherwise                                                            00026013
/*%INCLUDE AO$EVENT */                                                  00026112
   End                                                                  00027013
Return                                                                  00028013
                                                                        00029000
/*%INCLUDE AO$ERROR */                                                  00030008
                                                                        00040000
