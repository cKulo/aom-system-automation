/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00020100
/*                                                                      00020200
<help>                                                                  00020300
                                                                        00020400
BBMXP                                                                   00020500
                                                                        00020600
Introduction                                                            00020700
                                                                        00020800
   BMC MAINVIEW Explorer.                                               00020900
   Product that provide access to MAINVIEW products from a Web browser  00021000
   running under Windows.                                               00021100
                                                                        00021600
Available activities                                                    00021701
                                                                        00021800
   START                                                                00021900
   STOP                                                                 00022000
                                                                        00022100
 Kulovits/ITSOC                                                         00022202
                                                                        00022300
</help>                                                                 00022400
*/                                                                      00022500
/*%INCLUDE AO$EXC */                                                    00022600
/*%INCLUDE AO$TRACE */                                                  00022700
/*%INCLUDE AO$ARG */                                                    00022800
                                                                        00022900
Parse Upper Var Arg arg1 arg2 .                                         00023000
                                                                        00023100
If arg2 = '.' Then arg2 = ''                                            00023200
activity = space(arg1 arg2)                                             00023300
                                                                        00023400
Call SYSVGET 'AOSYSID'                                                  00023500
                                                                        00023600
Select                                                                  00023700
/*%INCLUDE AO$HELP */                                                   00023800
   When activity = 'START' Then Do                                      00023900
      "OPER 'S BBMXP'"                                                  00024000
      End                                                               00024100
                                                                        00025000
   When activity = 'STOP' Then Do                                       00026000
      "OPER 'P "jobstep('BBMXP')"'"                                     00027000
      End                                                               00028000
                                                                        00029000
   Otherwise                                                            00030000
/*%INCLUDE AO$EVENT */                                                  00031000
   End                                                                  00032000
                                                                        00033000
/*%INCLUDE AO$INFO */                                                   00033100
Return                                                                  00033200
                                                                        00033300
                                                                        00033400
/*%INCLUDE AO$ERROR */                                                  00033500
                                                                        00033600
