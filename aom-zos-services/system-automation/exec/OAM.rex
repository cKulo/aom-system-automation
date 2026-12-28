/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021005
/*%Copyright All Rights Reserved.  */                                   00021100
/*%Copyright Version 01.12  2005.01.19   10:07:33.586699 */             00021212
/*                                                                      00021312
<help>                                                                  00021412
                                                                        00021512
   Use OAM to handle Object Access Method (OAM). A DFSMSdfp component   00021612
   used in the support of tape libraries.                               00021712
                                                                        00022012
   Available activities                                                 00022112
                                                                        00022212
      START         Start OAM                                           00022312
      STOP          Stop OAM                                            00022412
      RESTART       Restart OAM after changes in SMS Configuration      00022512
                                                                        00022712
 mfg Kulovits/ITSOC                                                     00022813
                                                                        00022912
</help>                                                                 00023012
*/                                                                      00023112
                                                                        00023200
/*%INCLUDE AO$EXC */                                                    00023305
/*%INCLUDE AO$TRACE */                                                  00023407
/*%INCLUDE AO$ARG */                                                    00023505
                                                                        00023600
Parse Upper Var Arg arg1 arg2 .                                         00023708
                                                                        00023800
If arg2 = '.' Then arg2 = ''                                            00023908
activity = space(arg1 arg2)                                             00024008
                                                                        00024100
jobname = "OAM"                                                         00024203
                                                                        00024303
Select                                                                  00024408
/*%INCLUDE AO$HELP */                                                   00024512
   When activity = 'START' Then Do                                      00024708
      "OPER 'S "jobname"'"                                              00024803
      End                                                               00025008
                                                                        00025103
   When activity = 'STOP' Then Do                                       00026008
      "OPER 'P "jobstep(jobname)"'"                                     00027003
      End                                                               00028008
                                                                        00028103
   When activity = 'RESTART' Then Do                                    00028211
      "OPER 'F "jobstep(jobname)",RESTART'"                             00028311
      End                                                               00028411
                                                                        00028511
   Otherwise                                                            00028611
/*%INCLUDE AO$EVENT */                                                  00028711
   End                                                                  00028811
                                                                        00028912
/*%INCLUDE AO$INFO */                                                   00029012
Return                                                                  00029111
                                                                        00029211
/*%INCLUDE AO$ERROR */                                                  00029311
                                                                        00030011
