/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   Setup trap environment for exception issued by an OMEGAMON for       00005100
   MVS session.                                                         00005200
                                                                        00005300
*/                                                                      00005400
                                                                        00005500
/*%INCLUDE AO$EXC */                                                    00005600
/*%INCLUDE AO$TRACE */                                                  00005700
/*%INCLUDE AO$ARG */                                                    00005800
                                                                        00005900
Parse Upper Var Arg arg1 arg2 arg3                                      00006005
                                                                        00006100
If arg2 = '.' Then arg2 = ''                                            00006205
activity = space(arg1 arg2)                                             00006305
                                                                        00006400
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00006505
                                                                        00006700
Select                                                                  00006805
   When activity = 'START' Then Do                                      00006905
      Select                                                            00007005
         When AOSYSID = "SY1" Then Do                                   00008005
            End                                                         00009005
         When AOSYSID = "SY2" Then Do                                   00009105
            End                                                         00009205
         When AOSYSID = "SY3" Then Do                                   00009305
            RC = AOM$ENV("SY1")                                         00009405
/*          RC = AOM$ENV("SY2")*/                                       00009505
                                                                        00012900
            Call XOM$XXXX 'ADD'                                         00013005
                                                                        00013300
            End                                                         00013405
         When AOSYSID = "SY4" Then Do                                   00013505
            End                                                         00013605
         Otherwise                                                      00013705
         End                                                            00013805
      End                                                               00013905
                                                                        00014000
   When activity = 'STOP' Then Do                                       00014105
      RC = TerminateSession("OMMVS")                                    00014205
      "TRAP DELETE(XOM$*)"                                              00014300
      End                                                               00014405
                                                                        00014500
   When activity = 'LOGOFF' Then Do                                     00014605
      RC = TerminateSession("OMMVS" arg3)                               00014705
      End                                                               00014805
                                                                        00014900
   Otherwise                                                            00015005
      Call INFO "Exec" Src.Exec "does not support activity" activity    00016005
   End                                                                  00017005
                                                                        00017100
Return                                                                  00017205
                                                                        00017300
                                                                        00017400
TerminateSession:                                                       00017500
                                                                        00017600
   Parse Upper Arg Type Env .                                           00017705
                                                                        00017800
   If Env = "" Then Do                                                  00017905
      Env = "*APPLNAME"                                                 00018000
      pattern = "*.AOP0292 Environment("Env") * Type("Type") *"         00018100
      RC = REDIRECT("line.", "*")                                       00018205
      "WAIT WTO('*.AOP0294 * Environments logged on*',",                00018300
               "'*.AOP0291 No AF/OPERATOR environments *')",            00018400
           "AFTER('OPER ''"AOSUBSYS" SHOW LOGONS'' RESP TIMEOUT(5)')",  00018500
           "SYSID('"aosysid"')"                                         00018600
      RC = REDIRECT("OFF")                                              00018705
                                                                        00018800
      Do j = 1 to line.0 by 1                                           00018905
         If match(line.j,pattern) Then Do                               00019005
            If Env = "*APPLNAME" Then Do                                00019105
               RC = GLBVGET("APPLNAME")                                 00019205
               "LOGOFF "applname                                        00019300
               End                                                      00019405
            Else "LOGOFF "Env                                           00019505
            End                                                         00019605
         End                                                            00019705
      End                                                               00019805
   Else Do                                                              00019905
      "AFADDR "Env                                                      00020000
      If RC = 0 Then "LOGOFF "Env                                       00020105
      End                                                               00020205
                                                                        00020300
   Return RC                                                            00020405
                                                                        00020500
/*%INCLUDE AO$ERROR */                                                  00020600
                                                                        00020700
