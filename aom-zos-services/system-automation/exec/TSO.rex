/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021009
/*%Copyright All Rights Reserved.  */                                   00021100
                                                                        00021200
/*%INCLUDE AO$EXC */                                                    00021409
/*%INCLUDE AO$TRACE */                                                  00021511
/*%INCLUDE AO$ARG */                                                    00021609
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021812
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022012
activity = space(arg1 arg2)                                             00022112
                                                                        00022200
Call SYSVGET 'AOSYSID'                                                  00022312
                                                                        00022507
jobname = "TSO"                                                         00022607
                                                                        00022707
Select                                                                  00022812
   When activity = 'START' Then Do                                      00022912
      "OPER 'S "jobname"'"                                              00023007
      End                                                               00023112
                                                                        00023207
   When activity = 'STOP' Then Do                                       00023312
      "WAIT WTO('IKT006I TCAS ENDED*',",                                00023603
               "'* IKT010D * USER(S) ACTIVE, *')",                      00023703
           "AFTER('OPER ''P "jobstep(jobname)"''')",                    00023805
           "JOBNAME("jobname") JOBTYPE(STC)",                           00023905
           "SYSID('"aosysid"')",                                        00024006
           "SECONDS(120)"                                               00024103
      RC=GLBVGET('AOCASE')                                              00025012
      Select                                                            00026012
         When AOCASE=1 Then Nop                                         00026112
         When AOCASE=2 Then Do                                          00026512
            replyid = repid(jobname)                                    00026605
            If replyid <> '' Then "OPER 'R "replyid",SIC'"              00026712
            End                                                         00027012
         When AOCASE=11 Then Do   /* time out */                        00027112
            Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00027212
            End                                                         00027312
         Otherwise Nop                                                  00027412
         End                                                            00027512
      End                                                               00027612
                                                                        00027703
   Otherwise                                                            00027812
/*%INCLUDE AO$EVENT */                                                  00027913
   End                                                                  00028012
Return                                                                  00028112
                                                                        00028203
/*%INCLUDE AO$ERROR */                                                  00028309
                                                                        00029003
