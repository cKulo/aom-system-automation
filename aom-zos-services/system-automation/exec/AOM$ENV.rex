/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*%Copyright Version 01.24  2004.12.02   17:52:16.465012 */             00003124
                                                                        00003202
/*%INCLUDE AO$EXC */                                                    00005001
/*%INCLUDE AO$TRACE */                                                  00005101
/*%INCLUDE AO$ARG */                                                    00005201
                                                                        00005301
Parse Upper Var Arg arg1 arg2 arg3 .                                    00005419
                                                                        00005501
If Src.Mode = "FUNCTION" Then Do                                        00005619
   Call SetEnvironment(arg1)                                            00005719
   Return RC                                                            00005819
   End                                                                  00005919
                                                                        00006001
If Src.Mode = "SUBROUTINE" Then Do                                      00006119
   Call SetEnvironment(arg1)                                            00006219
   Return                                                               00006319
   End                                                                  00006419
                                                                        00006501
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00006919
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00007019
                                                                        00007101
If AOTTYPE = 'WTO' Then Do                                              00008019
   Parse Var AOTEXT . 2 msgid .                                         00009019
   Select                                                               00010019
                                                                        00011001
/* !AOP0505 NAME(TCICS5) APPLID(OCACI) logoff complete */               00012001
      When msgid = 'AOP0505' Then Do                                    00013019
         Parse Var AOTEXT . "NAME(" name ")" .                          00013119
         RC = SHARVGET("SYSTEM","AOM.ENV."name".Status")                00013225
         Select                                                         00013319
            When RC = 0 Then Do                                         00013619
               old = value("AOM.ENV."name".Status","LOGOFF")            00013725
              RC = SHARVPUT("SYSTEM","AOM.ENV."name".Status")           00013825
               Say "AOM$ENV: AOM.ENV."name".Status changed from",       00014025
                    old "to LOGOFF"                                     00014104
               End                                                      00014219
            When RC = 8 Then Do                                         00014319
               Say "AOM$ENV: Environment" name "is undefined"           00014419
               End                                                      00014619
            Otherwise                                                   00014719
               Say "++ AOM$ENV: Error during SHARVGET, RC =" RC         00014822
            End                                                         00014919
         End /* AOP0505 */                                              00017019
                                                                        00017112
/* +OC1019 OCOMEG OMEGAMON FOR CICS/ESA INITIALIZATION IS COMPLETED */  00017212
      When msgid = 'OC1019' Then Do                                     00017319
         Call GLBVGET 'AOJNAME'                                         00017419
         RC = SHARVGET("SYSTEM","AOM.ENV."aojname".")                   00017525
         If RC = 0 Then Do                                              00017619
            If value("AOM.ENV."aojname".Type") = "OMCICS" Then Do       00017725
               Call AOM$ENV(aojname)                                    00017819
               End                                                      00017919
            End                                                         00018019
         End /* OC1019 */                                               00019519
                                                                        00020012
      Otherwise                                                         00020319
      End                                                               00020419
   End                                                                  00020519
                                                                        00020601
If AOTTYPE = 'CMD',                                                     00020719
 ! AOTTYPE = 'TOD' Then Do                                              00020819
   If arg2 = '.' Then arg2 = ''                                         00021019
   activity = space(arg1 arg2)                                          00021119
                                                                        00021202
   Select                                                               00021319
      When activity = 'START' Then Do                                   00021419
         "TRAP DEL(AOM$ENV*)"                                           00021501
                                                                        00021801
         "TRAP ADD(AOM$ENVAOP0505)",                                    00021902
          "WTO('?.AOP0505 *')",                                         00022103
          "JOBNAME(&AOTASK)",                                           00022423
          "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)",                     00023320
          "ACTION('EX AOM$ENV')",                                       00023404
          "ENABLE"                                                      00023503
                                                                        00023612
         "TRAP ADD(AOM$ENVOC1019)",                                     00023712
          "WTO('?.OC1019 *')",                                          00023812
          "ACTION('EX AOM$ENV')",                                       00024412
          "ENABLE"                                                      00024512
/*                                                                      00024612
         "TRAP ADD(AOM$ENVLOGON)",                                      00024712
          "CMD('AOM LOGON *ENV *')",                                    00024812
          "ACTION('EX AOM$ENV ''LOGON''')",                             00024912
          "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)",                     00025020
          "ENABLE"*/                                                    00025112
         End                                                            00025219
                                                                        00025312
      When activity = 'LOGON' Then Do                                   00025419
/*       Parse Var aotext . "LOGON " name .*/                           00025519
         name = arg3                                                    00025613
         Call SetEnvironment(name)                                      00025719
         End                                                            00025819
                                                                        00025912
      When activity = 'STOP' Then Do                                    00026019
         "TRAP DEL(AOM$ENV*)"                                           00026112
         End                                                            00026219
                                                                        00026312
      Otherwise                                                         00026419
         Call INFO "Exec" Src.Exec "does not support activity" activity 00026519
      End                                                               00026619
   End                                                                  00026719
                                                                        00026812
Return                                                                  00026919
                                                                        00027001
                                                                        00044401
SetEnvironment:                                                         00044501
                                                                        00044601
   Parse Upper Arg name .                                               00044719
                                                                        00045201
   Signal off Error                                                     00045319
                                                                        00045401
   RC = SHARVGET("SYSTEM","AOM.ENV."name".Status")                      00045525
   If RC = 0 Then Do                                                    00045619
      If AOM.ENV.name.Status >< "LOGON" Then Do                         00045725
         RC = LogonSession(name)                                        00046419
         End                                                            00046719
      "AFADDR" name                                                     00046813
      If RC > 0 Then Do                                                 00046919
         RC = LogonSession(name)                                        00047019
         If RC = 0 Then "AFADDR" name                                   00047119
         End                                                            00047219
      End                                                               00047319
   Else Do                                                              00047419
      Say "++ AOM$ENV:" name": Required Setup in RSV missing"           00047522
      End                                                               00047619
                                                                        00047709
/*%INCLUDE AO$EXCE */                                                   00047816
                                                                        00048009
   Return                                                               00048119
                                                                        00048209
                                                                        00048309
LogonSession:                                                           00048409
                                                                        00048509
   Parse Upper Arg name                                                 00048619
                                                                        00048709
   v = SHARVGET("SYSTEM","AOM.ENV."name".")                             00048825
   If v = 0 Then Do                                                     00048919
      "LOGON " AOM.ENV.name.Type,                                       00049025
            "APPLID("AOM.ENV.name.Applid")",                            00049125
            "NAME("name")",                                             00049209
            "INTERVAL("AOM.ENV.name.Interval")",                        00049325
            "DATA('"AOM.ENV.name.UserData"')",                          00049425
            "USERID("AOM.ENV.name.Userid"/"AOM.ENV.name.Password")"     00049525
      If RC = 0 Then old = value("AOM.ENV."name".Status","LOGON")       00049625
      Else Do                                                           00049719
         "AFADDR" name                                                  00049811
         If RC = 0 Then old = value("AOM.ENV."name".Status,"LOGON")     00049925
                   Else old = value("AOM.ENV."name".Status,"FAILED")    00050025
         End                                                            00050119
      RC = SHARVPUT("SYSTEM","AOM.ENV."name".Status")                   00050225
      Say "AOM$ENV: AOM.ENV."name".Status changed from" old "to",       00050325
          AOM.ENV.name.Status                                           00050425
      End                                                               00050519
   Else Do                                                              00050619
      Say "++ AOM$ENV:" name ": Required Setup in RSV missing"          00050722
      End                                                               00050819
                                                                        00050905
   Return v                                                             00051019
/*%INCLUDE AO$ERROR */                                                  00052005
                                                                        00060001
