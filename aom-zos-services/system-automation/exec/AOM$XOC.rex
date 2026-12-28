/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.24  2004.12.02   17:10:29.121491 */             00003124
/*                                                                      00004000
                                                                        00005000
   Setup trap environment for exception issued by an OMEGAMON for       00005102
   CICS session.                                                        00005202
                                                                        00005300
*/                                                                      00006000
                                                                        00006100
/*%INCLUDE AO$EXC */                                                    00006200
/*%INCLUDE AO$TRACE */                                                  00006300
/*%INCLUDE AO$ARG */                                                    00006400
                                                                        00006600
Parse Upper Var Arg arg1 arg2 arg3                                      00006721
                                                                        00006800
If arg2 = '.' Then arg2 = ''                                            00006921
activity = space(arg1 arg2)                                             00007021
                                                                        00007100
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00007221
                                                                        00007403
Select                                                                  00007821
   When activity = 'START' Then Do                                      00007921
/*    RC = AOM$ENV("ECICS5")  */                                        00008024
/*    RC = AOM$ENV("ECICS9")  */                                        00009024
/*    RC = AOM$ENV("PCICS1")  */                                        00010024
/*    RC = AOM$ENV("PCICS2")  */                                        00010124
/*    RC = AOM$ENV("PCICS3")  */                                        00010224
      RC = AOM$ENV("PCICS5")                                            00010324
      RC = AOM$ENV("PCICS9")                                            00010424
/*    RC = AOM$ENV("PCICS10") */                                        00010524
/*    RC = AOM$ENV("TCICS1")  */                                        00010624
/*    RC = AOM$ENV("TCICS2")  */                                        00010724
/*    RC = AOM$ENV("TCICS3")  */                                        00010824
      RC = AOM$ENV("TCICS4")                                            00010924
/*    RC = AOM$ENV("TCICS5")  */                                        00011024
/*    RC = AOM$ENV("TCICS9")  */                                        00011124
/*    RC = AOM$ENV("TCICS10") */                                        00011224
      Call XOC$     'ADD'                                               00011322
/*    Call XOC$XTOD 'ADD'                                               00011422
      Call XOC$AMXT 'ADD'                                               00011522
      Call XOC$OSCH 'ADD'*/                                             00011622
      End                                                               00012022
                                                                        00019109
   When activity = 'STOP' Then Do                                       00019221
      RC = TerminateSession("OMCICS")                                   00019321
      "TRAP DELETE(XOC$*)"                                              00019409
      End                                                               00019521
                                                                        00019609
   When activity = 'LOGOFF' Then Do                                     00019721
      RC = TerminateSession("OMCICS" arg3)                              00019821
      End                                                               00019921
                                                                        00020009
   When activity = 'LOGON' Then Do                                      00020121
      Call AOM$ENV(arg3)                                                00020221
      End                                                               00020321
                                                                        00020414
   Otherwise                                                            00020521
      Call INFO "Exec" Src.Exec "does not support activity" activity    00020621
   End                                                                  00020721
                                                                        00020814
Return                                                                  00020921
                                                                        00021014
                                                                        00021114
TerminateSession:                                                       00021214
                                                                        00021314
   Parse Upper Arg Type Env .                                           00021421
                                                                        00021514
   If Env = "" Then Do                                                  00021621
      Env = "*APPLNAME"                                                 00021714
      pattern = "?.AOP0292 Environment("Env") * Type("Type") *"         00021818
      RC = REDIRECT("line.", "*")                                       00021921
      "WAIT WTO('?.AOP0294 * Environments logged on*',",                00022018
               "'?.AOP0291 No AF/OPERATOR environments *')",            00022118
           "AFTER('OPER ''"AOSUBSYS" SHOW LOGONS'' RESP TIMEOUT(5)')",  00022214
           "SYSID('"aosysid"')"                                         00022314
      RC = REDIRECT("OFF")                                              00022421
                                                                        00022514
      Do j = 1 to line.0 by 1                                           00022621
         If match(strip(line.j),pattern) Then Do                        00022723
            If Env = "*APPLNAME" Then Do                                00022821
               RC = GLBVGET("APPLNAME")                                 00022921
               "LOGOFF "applname                                        00023014
               End                                                      00023121
            Else "LOGOFF "Env                                           00023221
            End                                                         00023321
         End                                                            00023421
      End                                                               00023521
   Else Do                                                              00023621
      "AFADDR "Env                                                      00023714
      If RC = 0 Then "LOGOFF "Env                                       00023821
      End                                                               00023921
                                                                        00024014
   Return RC                                                            00024121
                                                                        00024214
/*%INCLUDE AO$ERROR */                                                  00029009
                                                                        00030000
