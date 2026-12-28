/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.1  2008.03.03   22:13:23.487105 */              00021100
/*                                                                      00021200
<help>                                                                  00021300
                                                                        00021400
TCPTNSRV                                                                00021500
                                                                        00021600
Introduction                                                            00021700
                                                                        00021800
   ...                                                                  00021900
                                                                        00022400
Activities and Qualifiers                                               00022500
                                                                        00022600
   START                                                                00022700
   STOP                                                                 00022800
                                                                        00024000
 mfg Kulovits / ITSOC                                                   00026900
                                                                        00027000
</help>                                                                 00027100
*/                                                                      00027200
/*%INCLUDE AO$EXC */                                                    00027300
/*%INCLUDE AO$TRACE */                                                  00027400
/*%INCLUDE AO$ARG */                                                    00027500
                                                                        00027600
Parse Upper Var Arg arg1 arg2 .                                         00027700
                                                                        00027800
If arg2 = '.' Then arg2 = ''                                            00027900
activity = space(arg1 arg2)                                             00028000
                                                                        00028100
Call SYSVGET 'AOSYSID'                                                  00028200
                                                                        00028300
Select                                                                  00028600
/*%INCLUDE AO$HELP */                                                   00028700
   When activity = 'START' Then Do                                      00028800
      "OPER 'S TCPTNSRV'"                                               00028900
      End                                                               00029000
   When activity = 'STOP' Then Do                                       00029100
      "OPER 'P TCPTNSRV'"                                               00029200
      End                                                               00030000
                                                                        00031000
   Otherwise                                                            00032000
/*%INCLUDE AO$EVENT */                                                  00033000
   End                                                                  00034000
/*%INCLUDE AO$INFO */                                                   00034100
Return                                                                  00034200
                                                                        00034300
                                                                        00034400
/*%INCLUDE AO$ERROR */                                                  00034500
