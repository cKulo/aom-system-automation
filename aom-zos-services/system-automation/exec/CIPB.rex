/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00021001
/*%Copyright Version 01.3  2006.04.27   09:19:12.611870 */              00021102
/*                                                                      00021201
<help>                                                                  00021301
                                                                        00021401
   This script handles START and STOP request for the CISCO 7505        00021501
   router CIPB.                                                         00021601
                                                                        00021701
   Available activities                                                 00021801
      DISPLAY                                                           00021901
      START                                                             00022001
      STOP                                                              00023001
                                                                        00024001
 mfg Kulovits / ITSOC                                                   00025001
                                                                        00026001
</help>                                                                 00027001
*/                                                                      00027101
                                                                        00027201
/*%INCLUDE AO$EXC */                                                    00027301
/*%INCLUDE AO$TRACE */                                                  00027401
/*%INCLUDE AO$ARG */                                                    00027501
                                                                        00027601
Parse Upper Var Arg arg1 arg2 .                                         00027701
                                                                        00027801
If arg2 = '.' Then arg2 = ''                                            00027901
activity = space(arg1 arg2)                                             00028001
                                                                        00028101
Select                                                                  00028201
/*%INCLUDE AO$HELP */                                                   00028301
   When activity = 'START' Then Do                                      00028401
      "OPER 'V NET,ACT,ID=XCA6TCIB'"                                    00028501
      "OPER 'V NET,ACT,ID=XCA6SCIB'"                                    00028601
      "OPER 'V NET,ACT,ID=SWDLURB'"                                     00028701
      End                                                               00028801
   When activity = 'DISPLAY' Then Do                                    00028901
      "OPER 'D NET,E,ID=XCA6TGRB'"                                      00029001
      "OPER 'D NET,E,ID=XCA6SGRB'"                                      00029101
      "OPER 'D NET,E,ID=CIPDLURB'"                                      00029201
      End                                                               00029301
   When activity = 'STOP' Then Do                                       00029401
      "OPER 'V NET,INACT,ID=SWDLURB,I'"                                 00029501
      "OPER 'V NET,INACT,ID=XCA6SCIB,I'"                                00029601
      "OPER 'V NET,INACT,ID=XCA6TCIB,I'"                                00029701
      End                                                               00029801
   Otherwise                                                            00029901
/*%INCLUDE AO$EVENT */                                                  00030001
   End                                                                  00030101
/*%INCLUDE AO$INFO */                                                   00030202
Return                                                                  00030301
                                                                        00030401
/*%INCLUDE AO$ERROR */                                                  00030501
                                                                        00030601
