/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
                                                                        00021100
/*%INCLUDE AO$EXC */                                                    00021200
/*%INCLUDE AO$TRACE */                                                  00021300
/*%INCLUDE AO$ARG */                                                    00021400
                                                                        00021500
Parse Upper Var Arg arg1 arg2 .                                         00021601
                                                                        00021700
If arg2 = '.' Then arg2 = ''                                            00021801
activity = space(arg1 arg2)                                             00021901
                                                                        00022000
call SYSVGET 'AOSYSID'                                                  00022101
jobname = "NMDSP"                                                       00023000
                                                                        00023100
Select                                                                  00023201
   When activity = 'START' Then Do                                      00023301
      "OPER 'S "jobname"'"                                              00023400
      End                                                               00023501
   When activity = 'STOP' Then Do                                       00023601
      "OPER 'P "jobstep(jobname)"'"                                     00023700
/*                                                                      00023801
   P NMDSP                                                              00023901
  *23 N6DQ02 Confirm STOP command. Reply Y to confirm                   00024001
*/                                                                      00024301
      "WAIT WTO('## N6DQ02 Confirm STOP *')",                           00024401
           "AFTER('OPER ''P "jobstep(jobname)"''')",                    00024501
           "SYSID('"AOSYSID"')",                                        00024601
           "SECONDS(20)"                                                00024701
      RC=GLBVGET('AOCASE')                                              00024801
      Select                                                            00024901
         When AOCASE=1 Then Do                                          00025001
            replyid = repid(jobname)                                    00025101
            If replyid <> '' Then "OPER 'R "replyid",Y'"                00025201
               Return 0                                                 00025301
            End                                                         00025401
         When AOCASE=11 Then Do   /* time out */                        00025501
            Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00025601
            End                                                         00025701
         Otherwise Nop                                                  00025801
         End                                                            00025901
      End                                                               00026001
   Otherwise                                                            00026201
/*%INCLUDE AO$EVENT */                                                  00026300
   End                                                                  00026401
Return                                                                  00026501
                                                                        00026600
/*%INCLUDE AO$ERROR */                                                  00026700
                                                                        00027000
