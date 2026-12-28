/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.14  2008.09.22   08:52:16.258276 */             00003113
/*                                                                      00003208
<help>                                                                  00003308
                                                                        00003408
   Provides automation options for Tivoli Storage Manager               00003509
                                                                        00003608
   Available activities                                                 00003708
      START                                                             00003808
      STOP                                                              00003908
                                                                        00004008
</help>                                                                 00004108
*/                                                                      00004408
                                                                        00004500
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009005
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009205
activity = space(arg1 arg2)                                             00009305
                                                                        00009400
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00009505
                                                                        00009600
If AOTTYPE = 'WTO' Then Do                                              00009705
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00010009
                         Else Parse Var AOTEXT msgid .                  00010109
                                                                        00010209
   Select                                                               00010309
      When msgid = 'ANR2578W' Then Call SendMail                        00010409
      When msgid = 'ANR2580E' Then Call SendMail                        00010509
      When msgid = 'ANR2716E' Then Call SendMail                        00010609
      Otherwise                                                         00010709
      mlwto = GLBVGET('AOTXT#')                                         00010809
      If mlwto = 1 Then Do i = 1 to AOTXT#                              00010909
         ret = GLBVGET('AOTXT'i)                                        00011009
         Say '>>'value('AOTXT'i)'<<' i                                  00011109
         End                                                            00011209
      Else Say '>>'AOTEXT'<<'                                           00011309
      End                                                               00011409
   End                                                                  00018005
                                                                        00019000
If AOTTYPE = 'CMD',                                                     00020005
 ! AOTTYPE = 'TOD' Then Do                                              00020105
   Select                                                               00021005
/*%INCLUDE AO$HELP */                                                   00021108
      When activity = 'START' Then Do                                   00022005
         "TRAP DEL("Src.TrapId"*)"                                      00023004
                                                                        00024000
/*       "TRAP ADD("Src.TrapId"ANR)",                                   00024508
          "WTO('ANR*')",                                                00024603
          "ACTION('EX "Src.Exec"')",                                    00024700
          "LOG",                                                        00024800
          "ENABLE"*/                                                    00024908
                                                                        00025007
/*                                                                      00025108
   Add routing code 1,3,5 and descriptor code 2 to WTOR issued by       00025208
   Tivoli Storage Manager.                                              00025308
*/                                                                      00025408
         "TRAP ADD("Src.TrapId"WTOR)",                                  00025509
          "WTO('## ANR*')",                                             00025607
          "ADDROUT(1,3,5)",                                             00025708
          "ADDDESC(2)",                                                 00025808
          "ATTRIBUTE(COLOR(RED),HIGH(NONE),INTEN(HIGH))",               00025910
          "LOG",                                                        00026008
          "ENABLE"                                                      00026108
/*                                                                      00026208
   ANR2578W Schedule ...... in domain ..... for node ..... has          00026308
   missed its scheduled start up window.                                00027003
*/                                                                      00028003
         "TRAP ADD("Src.TrapId"ANR2578W)",                              00029004
          "WTO('ANR2578W *')",                                          00030003
          "ACTION('EX "Src.Exec"')",                                    00030103
          "LOG",                                                        00030203
          "DISABLE"                                                     00030303
                                                                        00030700
/*                                                                      00030802
   ANR2580E Schedule ... in domain ... for node ... failed.             00030902
*/                                                                      00031102
         "TRAP ADD("Src.TrapId"ANR2580E)",                              00031204
          "WTO('ANR2580E *')",                                          00031302
          "ACTION('EX "Src.Exec"')",                                    00031402
          "LOG",                                                        00031502
          "DISABLE"                                                     00031603
                                                                        00031702
/*                                                                      00031802
   ANR2716E Schedule prompter was not able to contact client ... using  00031902
   type ...                                                             00032002
*/                                                                      00032102
         "TRAP ADD("Src.TrapId"ANR2716E)",                              00032204
          "WTO('ANR2716E *')",                                          00032302
          "ACTION('EX "Src.Exec"')",                                    00032402
          "LOG",                                                        00032502
          "DISABLE"                                                     00032603
                                                                        00032702
         End                                                            00032805
                                                                        00032902
      When activity = 'STOP' Then Do                                    00033005
         "TRAP DEL("Src.TrapId"*)"                                      00033104
         End                                                            00033205
                                                                        00033302
      Otherwise                                                         00033505
      End                                                               00033605
   End                                                                  00033705
                                                                        00033809
/*%INCLUDE AO$INFO */                                                   00033909
Return                                                                  00034009
                                                                        00034102
                                                                        00035002
SendMail:                                                               00036009
                                                                        00037009
   Call GLBVGET 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID'              00038009
                                                                        00039009
   Tt = "eMail(KUL,ONCALL-MVS)"                                         00040013
   Cc = ""                                                              00050009
                                                                        00060009
   Queue 'Trapped by 'AOTRAP                                            00060109
   Queue 'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             00060209
   Queue ' '                                                            00060309
   Queue AOTEXT                                                         00060409
                                                                        00060509
   mlwto = GLBVGET('AOTXT#')                                            00060609
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 00060709
      ret = GLBVGET('AOTXT'i)                                           00060809
      Queue value('AOTXT'i)                                             00060909
      End                                                               00061009
                                                                        00061109
   Call aom$smtp '',,                                                   00061209
                 Tt,,                                                   00061309
                 Cc,,                                                   00061409
                 '',,                                                   00061512
                 AOTEXT,,                                               00061611
                 'QUEUE'                                                00061711
   Return                                                               00061811
                                                                        00061911
                                                                        00062011
                                                                        00062111
/*%INCLUDE AO$ERROR */                                                  00062200
                                                                        00062300
