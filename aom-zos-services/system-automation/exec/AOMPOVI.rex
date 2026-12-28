/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00012002
/*%Copyright All Rights Reserved.  */                                   00013000
/*%Copyright Version 01.12  2006.05.30   13:47:40.470404 */             00013111
                                                                        00014000
/*%INCLUDE AO$EXC */                                                    00015002
/*%INCLUDE AO$TRACE */                                                  00015104
/*%INCLUDE AO$ARG */                                                    00016002
                                                                        00017000
Parse Upper Var Arg arg1 arg2 .                                         00018005
                                                                        00019000
If arg2 = '.' Then arg2 = ''                                            00019105
activity = space(arg1 arg2)                                             00019205
                                                                        00019300
Call SYSVGET 'AOSYSID','AOSUBSYS'                                       00019409
                                                                        00019509
jobname = "AOMPOVI"                                                     00019610
                                                                        00019700
Select                                                                  00019805
   When activity = 'START' Then Do                                      00019905
      "OPER 'S "jobname"'"                                              00020000
      End                                                               00020105
                                                                        00020209
/* When activity = 'START SUCCESS' Then Do                              00020311
      DelTrap = "TRAP DEL("Src.TrapId"MODIFY"Src.Exec")"                00020409
      AddTrap = "TRAP ADD("Src.TrapId"MODIFY"Src.Exec")",               00020509
                  "CMD('F "Src.Exec",*CMD')",                           00020809
                  "ACTION('RO "AOSYSID",F "Src.Exec",&&CMD')",          00020909
                  "SUPPRESS LOG",                                       00021009
                  "ENABLE"                                              00021109
      Signal Off Error                                                  00021209
      Do i = 1 To 5                                                     00021309
         SYSID = "SY"i                                                  00021409
         If SYSID >< AOSYSID Then Do                                    00021509
            "OPER '"AOSUBSYS zquote(DelTrap)"' SYSID("SYSID")"          00021609
            "OPER '"AOSUBSYS zquote(AddTrap)"' SYSID("SYSID")"          00021709
            End                                                         00021809
         End                                                            00021909
      End */                                                            00022011
                                                                        00022109
   When activity = 'STOP' Then Do                                       00022209
      "WAIT WTO('KLVOP022 SHUTDOWN MUST BE CONFIRMED*')",               00022309
           "AFTER('OPER ''P "jobstep(jobname)"''')",                    00022409
           "SECONDS(15)"                                                00022509
                                                                        00022609
      RC = GLBVGET('AOCASE')                                            00022709
                                                                        00022809
      Select                                                            00022909
         When AOCASE = 1 Then Do                                        00023009
            "OPER 'P "jobstep(jobname)"'"                               00023109
            End                                                         00023209
         When AOCASE = 11 Then Do   /* time out */                      00023309
            End                                                         00023409
         Otherwise                                                      00023509
         End                                                            00023609
                                                                        00023709
      End                                                               00023809
   Otherwise                                                            00023909
/*%INCLUDE AO$EVENT */                                                  00024009
   End                                                                  00024109
Return                                                                  00024209
                                                                        00024309
/*%INCLUDE AO$ERROR */                                                  00024409
                                                                        00025009
