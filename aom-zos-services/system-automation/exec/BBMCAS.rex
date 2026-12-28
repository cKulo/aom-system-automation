/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00020100
/*                                                                      00020200
<help>                                                                  00020300
                                                                        00020400
BBMCAS                                                                  00020500
                                                                        00020600
Introduction                                                            00020700
                                                                        00020800
   BMC MAINVIEW Coordinating Address Space.  One of the address         00020900
   spaces used by then MAINVIEW windows environment architecture.       00021000
   The CAS supplies common services and enables communication           00021100
   between linked systems. Each OS/390 image requires a seperate        00021200
   CAS. Cross-system communication is established through the CAS       00021300
   using VTAM and XCF communication links.                              00021400
                                                                        00021600
Available activities                                                    00021701
                                                                        00021800
   START                                                                00021900
   STOP                                                                 00022000
                                                                        00022200
 Kulovits/ITSOC                                                         00022302
                                                                        00022400
</help>                                                                 00022500
*/                                                                      00022600
/*%INCLUDE AO$EXC */                                                    00022700
/*%INCLUDE AO$TRACE */                                                  00022800
/*%INCLUDE AO$ARG */                                                    00022900
                                                                        00023000
Parse Upper Var Arg arg1 arg2 .                                         00023100
                                                                        00023200
If arg2 = '.' Then arg2 = ''                                            00023300
activity = space(arg1 arg2)                                             00023400
                                                                        00023500
Call SYSVGET 'AOSYSID'                                                  00023600
                                                                        00023700
Select                                                                  00023800
/*%INCLUDE AO$HELP */                                                   00023900
   When activity = 'START' Then Do                                      00024000
      "OPER 'S BBMCAS,SUB=MSTR'"                                        00025000
      End                                                               00026000
                                                                        00027000
   When activity = 'STOP' Then Do                                       00028000
      "OPER 'P "jobstep('BBMCAS')"'"                                    00029000
      End                                                               00030000
                                                                        00030100
   Otherwise                                                            00033000
/*%INCLUDE AO$EVENT */                                                  00033100
   End                                                                  00033200
                                                                        00033300
/*%INCLUDE AO$INFO */                                                   00033400
Return                                                                  00033500
                                                                        00033600
                                                                        00033700
/*%INCLUDE AO$ERROR */                                                  00033800
                                                                        00033900
