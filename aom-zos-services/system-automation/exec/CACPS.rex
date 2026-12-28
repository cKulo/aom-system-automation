/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.2  2006.01.24   21:18:54.254192 */              00010301
/*                                                                      00010400
<help>                                                                  00010500
                                                                        00010600
CACPS    CA Common Product Services                                     00010701
                                                                        00010800
Introduction                                                            00010900
                                                                        00011000
   CA CPS is a common component that provides Computer Associates       00011101
   products the ability to communicate with products running on z/OS and00011201
   OS/390 platforms from a Windows or Distributed platform, all within  00011301
   the framework of Unicenter TNG.                                      00011401
                                                                        00011501
What CA products use CA CPS?                                            00013801
                                                                        00013901
   The following is a list of CA products that currently use CA CPS:    00014001
     + Unicenter CA-7 Webstation Component                              00014101
     + Unicenter CA-Scheduler Webstation Component (Beta)               00014201
     + Unicenter Enterprise Job Management (Beta)                       00014301
     + eTrust Admin                                                     00014401
                                                                        00014501
                                                                        00014600
Activities and Qualifiers                                               00014700
                                                                        00014800
   HELP                                                                 00014900
   START                                                                00015000
   STOP                                                                 00015100
                                                                        00015200
                                                                        00018900
 mfg Kulovits / ITSOC                                                   00019000
                                                                        00019100
</help>                                                                 00019200
*/                                                                      00019300
                                                                        00020000
/*%INCLUDE AO$EXC */                                                    00021000
/*%INCLUDE AO$TRACE */                                                  00022000
/*%INCLUDE AO$ARG */                                                    00023000
                                                                        00023100
Parse Upper Var Arg arg1 arg2 .                                         00023200
                                                                        00023300
If arg2 = '.' Then arg2 = ''                                            00023400
activity = space(arg1 arg2)                                             00023500
                                                                        00023600
jobname = Src.Exec                                                      00023701
                                                                        00023801
Select                                                                  00023901
/*%INCLUDE AO$HELP */                                                   00024001
   When activity = 'START' Then Do                                      00024101
      "OPER 'S "jobname"'"                                              00024201
      End                                                               00024301
                                                                        00024401
   When activity = 'STOP' Then Do                                       00024501
      "OPER 'P "jobstep(jobname)"'"                                     00024601
      End                                                               00024701
                                                                        00024801
   Otherwise                                                            00024901
/*%INCLUDE AO$EVENT */                                                  00025001
   End                                                                  00025101
Return                                                                  00025201
                                                                        00026000
/*%INCLUDE AO$ERROR */                                                  00027000
