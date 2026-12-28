/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.8  2009.05.20   13:12:03.715803 */              00021107
/*                                                                      00021202
<help>                                                                  00021302
                                                                        00021402
   This script handles START and STOP request for the CISCO 7505        00026502
   router CIPA.                                                         00026602
                                                                        00026702
   Available activities                                                 00026902
      DISPLAY                                                           00027002
      START                                                             00027202
      STOP                                                              00027302
                                                                        00027402
 mfg Kulovits / ITSOC                                                   00027502
                                                                        00027602
</help>                                                                 00027702
*/                                                                      00027802
                                                                        00027902
/*%INCLUDE AO$EXC */                                                    00028002
/*%INCLUDE AO$TRACE */                                                  00028102
/*%INCLUDE AO$ARG */                                                    00028202
                                                                        00028302
Parse Upper Var Arg arg1 arg2 .                                         00028402
                                                                        00028502
If arg2 = '.' Then arg2 = ''                                            00028602
activity = space(arg1 arg2)                                             00028702
                                                                        00028802
Select                                                                  00028902
/*%INCLUDE AO$HELP */                                                   00029002
   When activity = 'START' Then Do                                      00029102
      "OPER 'V NET,ACT,ID=XCACIPA'"                                     00029206
/*    "OPER 'V NET,ACT,ID=XCA6SCIA'"*/                                  00029306
      "OPER 'V NET,ACT,ID=SWDLURA'"                                     00029402
      End                                                               00029502
   When activity = 'DISPLAY' Then Do                                    00029602
      RC = REDIRECT("line.", "*")                                       00029704
/*    "OPER 'D NET,ID=XCA6SCIA' RESP"                                   00030006
      "OPER 'D NET,ID=XCA6SGRA,E' RESP"*/                               00030106
      "OPER 'D NET,ID=XCACIPA' RESP"                                    00030206
      "OPER 'D NET,ID=CIPAGRP,E' RESP"                                  00030306
      "OPER 'D NET,ID=CIPDLURA' RESP"                                   00030405
      "OPER 'D NET,ID=PUDLURA,E' RESP"                                  00030505
      "OPER 'D NET,ID=PTR1003,E' RESP"                                  00030605
      "OPER 'D NET,ID=PTRGT00,E' RESP"                                  00030705
      "OPER 'D NET,ID=PTRGU40,E' RESP"                                  00030805
      "OPER 'D NET,ID=PTRGT01,E' RESP"                                  00030905
      "OPER 'D NET,ID=PUAIRT1,E' RESP"                                  00031005
      "OPER 'D NET,ID=PUAREA2,E' RESP"                                  00031105
      "OPER 'D NET,ID=PUAREB2,E' RESP"                                  00031205
      "OPER 'D NET,ID=PUAREC2,E' RESP"                                  00031305
      "OPER 'D NET,ID=PUBENTOR,E' RESP"                                 00031405
      "OPER 'D NET,ID=PUBOM00,E' RESP"                                  00031505
      "OPER 'D NET,ID=PUBONVIA,E' RESP"                                 00031605
      "OPER 'D NET,ID=PUDLUR1,E' RESP"                                  00031705
      "OPER 'D NET,ID=PUDLUR2,E' RESP"                                  00031805
      "OPER 'D NET,ID=PUGTT01,E' RESP"                                  00031905
      "OPER 'D NET,ID=PUGTT02,E' RESP"                                  00032005
      "OPER 'D NET,ID=PUOEVB1,E' RESP"                                  00032105
      "OPER 'D NET,ID=PUOEVB2,E' RESP"                                  00032205
      "OPER 'D NET,ID=PUOSAP1,E' RESP"                                  00032305
      "OPER 'D NET,ID=PUOSAP2,E' RESP"                                  00032405
      "OPER 'D NET,ID=PUOSAP3,E' RESP"                                  00032505
      "OPER 'D NET,ID=PUOSAP4,E' RESP"                                  00032605
      "OPER 'D NET,ID=PUOSHB1,E' RESP"                                  00032705
      "OPER 'D NET,ID=PUOSHB2,E' RESP"                                  00032805
      "OPER 'D NET,ID=PUOSHB3,E' RESP"                                  00032905
      "OPER 'D NET,ID=PUOSHB4,E' RESP"                                  00033005
      "OPER 'D NET,ID=PURUEFA,E' RESP"                                  00033105
      "OPER 'D NET,ID=PUTAUR1,E' RESP"                                  00033205
      "OPER 'D NET,ID=PUTAUR2,E' RESP"                                  00033305
      "OPER 'D NET,ID=PUTRAVAC,E' RESP"                                 00033405
      "OPER 'D NET,ID=PUTRAVI1,E' RESP"                                 00033505
      "OPER 'D NET,ID=PUTRAVI2,E' RESP"                                 00033605
      "OPER 'D NET,ID=PUTRAVI3,E' RESP"                                 00033705
      "OPER 'D NET,ID=PUTUI1,E' RESP"                                   00033805
      "OPER 'D NET,ID=PUTUI2,E' RESP"                                   00033905
      "OPER 'D NET,ID=PUTUI3,E' RESP"                                   00034005
      "OPER 'D NET,ID=PUTUI4,E' RESP"                                   00034105
      "OPER 'D NET,ID=PUTUI5,E' RESP"                                   00034205
      RC = REDIRECT("OFF")                                              00034305
      End                                                               00034405
   When activity = 'STATUS' Then Do                                     00034507
      "OPER 'D NET,ID=XCACIPA' RESP"                                    00034607
      "OPER 'D NET,ID=CIPAGRP,E' RESP"                                  00034707
      "OPER 'D NET,ID=CIPDLURA' RESP"                                   00034807
      "OPER 'D NET,ID=PUDLURA,E' RESP"                                  00034907
      End                                                               00035305
   When activity = 'STOP' Then Do                                       00035407
      "OPER 'V NET,INACT,ID=SWDLURA,I'"                                 00035507
/*    "OPER 'V NET,INACT,ID=XCA6SCIA,I'"*/                              00035607
      "OPER 'V NET,INACT,ID=XCACIPA,I'"                                 00035707
      End                                                               00035807
   Otherwise                                                            00035907
/*%INCLUDE AO$EVENT */                                                  00036007
   End                                                                  00036107
/*%INCLUDE AO$INFO */                                                   00036207
Return                                                                  00036307
                                                                        00036407
/*%INCLUDE AO$ERROR */                                                  00037007
                                                                        00040000
