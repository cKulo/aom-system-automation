/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
                                                                        00040001
/*%INCLUDE AO$EXC */                                                    00050001
/*%INCLUDE AO$TRACE */                                                  00060001
/*%INCLUDE AO$ARG */                                                    00070001
                                                                        00080001
Parse Upper Var Arg arg1 arg2 .                                         00090011
                                                                        00100001
If arg2 = '.' Then arg2 = ''                                            00110011
activity = space(arg1 arg2)                                             00120011
                                                                        00130001
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00140015
                                                                        00150001
If AOTTYPE = 'WTO' Then Do                                              00160019
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00180011
                         Else Parse Var AOTEXT msgid .                  00190011
   Select                                                               00200011
      When msgid = 'IEFTMS0' Then Call CA1ReplyU                        00210011
      When msgid = 'IEFTMS4' Then Call CA1ReplyU                        00211011
      When msgid = 'IEFTMS8' Then Call CA1ReplyHighDate                 00220011
      Otherwise                                                         00243011
      End                                                               00244011
   End                                                                  00245011
                                                                        00246001
If AOTTYPE = 'CMD',                                                     00247019
 ! AOTTYPE = 'TOD' Then Do                                              00248019
   Select                                                               00249011
      When activity = 'START' Then Do                                   00250011
         RC = SHARVGET("SYSTEM","AOM.Resource."Src.Exec".INFO")         00251018
         if RC = 0 Then Do                                              00251118
            activity = 'EVENT START'                                    00252018
            End                                                         00253018
         Else Do                                                        00254018
                                                                        00258018
/*                                                                      00390001
  94 IEFTMS0 REPLY 'U' FOR CA-1 Version-5.2 INITIALIZATION OR 'HELP'    00400011
     IEE600I REPLY TO 94 IS;SUPPRESSED                                  00410001
                                                                        00410101
     IEFTMS2 DATE MAY BE INCORRECT                                      00410202
     IEFTMS3 PREVIOUS IPL DATE = 1998/257                               00410302
  89 IEFTMS4 VERIFY DATE = 1998/264   OR 'HELP'                         00410402
                                                                        00410502
     IEFTMS7 IPL DATE MORE THAN 8 DAYS FROM LAST IPL                    00410902
     IEFTMS3 PREVIOUS IPL DATE = 1998/188                               00411002
  95 IEFTMS8 VERIFY DATE = 1998/229   OR 'HELP'                         00411102
     IEE600I REPLY TO 95 IS;HIGHDATE                                    00411202
                                                                        00411302
     +IEFTMS1 CA-1(TMS) IS  ACTIVE                                      00412002
*/                                                                      00420001
            id = 0                                                      00421003
            "TRAP DEL(TMSINIT*)"                                        00430003
                                                                        00440003
            "TRAP ADD(TMSINIT"right(value('id',id+1),8,'0')")",         00441011
             "WTO('## IEFTMS0 *')",                                     00450003
             "ACTION('EX TMSINIT')",                                    00460003
             "LOG",                                                     00470003
             "ENABLE"                                                   00480003
                                                                        01077003
            "TRAP ADD(TMSINIT"right(value('id',id+1),8,'0')")",         01077111
             "WTO('## IEFTMS4 *')",                                     01077203
             "ACTION('EX TMSINIT')",                                    01077303
             "LOG",                                                     01077403
             "ENABLE"                                                   01077503
                                                                        01077603
            "TRAP ADD(TMSINIT"right(value('id',id+1),8,'0')")",         01077711
             "WTO('## IEFTMS8 *')",                                     01077803
             "ACTION('EX TMSINIT')",                                    01077903
             "LOG",                                                     01078003
             "ENABLE"                                                   01078103
                                                                        01078203
            "TRAP ADD(TMSINIT"right(value('id',id+1),8,'0')")",         01078911
             "WTO('+IEFTMS1 *')",                                       01079003
             "ACTION('TRAP DEL(TMSINIT*)')",                            01079103
             "LOG",                                                     01079203
             "ENABLE"                                                   01079303
                                                                        01079603
            "OPER 'S TMSINIT'"                                          01080118
            End                                                         01080218
         End                                                            01080318
                                                                        01080406
      When activity = 'START SUCCESS' Then Do                           01088018
         RC = value("AOM.Resource."Src.Exec".Info",date('S') time())    01088118
         RC = value("AOM.Resource."Src.Exec".Status",activity)          01088218
         RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                 01088318
         End                                                            01088418
                                                                        01088518
      When activity = 'START FAILURE' Then Do                           01088618
         RC = value("AOM.Resource."Src.Exec".Status",activity)          01088718
         RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                 01088818
         RC = SHARVDEL("SYSTEM","AOM.Resource."Src.Exec".Info")         01088918
         End                                                            01089018
                                                                        01089118
      When activity = 'STOP' Then Do                                    01089218
         RC = value("AOM.Resource."Src.Exec".Status",activity)          01089318
         RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                 01089418
         activity = 'EVENT STOP'                                        01089518
         End                                                            01089618
                                                                        01100008
      Otherwise                                                         01120011
/*%INCLUDE AO$EVENT */                                                  01121016
      End                                                               01130011
   End                                                                  01140011
                                                                        01150001
Return                                                                  01160011
                                                                        01290001
                                                                        01300001
CA1ReplyU: Procedure                                                    01310011
                                                                        01320001
/*                                                                      01330001
94 IEFTMS0 REPLY 'U' FOR CA-1 Version-5.2 INITIALIZATION OR 'HELP'      01340011
   IEE600I REPLY TO 94 IS;SUPPRESSED                                    01342001
                                                                        01343002
   IEFTMS2 DATE MAY BE INCORRECT                                        01344002
   IEFTMS3 PREVIOUS IPL DATE = 1998/257                                 01345002
89 IEFTMS4 VERIFY DATE = 1998/264   OR 'HELP'                           01346002
                                                                        01347002
*/                                                                      01350001
                                                                        01360001
   Call GLBVGET 'AOREPID'                                               01370011
   "OPER 'R "AOREPID",U'"                                               01380001
   Return                                                               01390011
                                                                        01400001
                                                                        01410001
CA1ReplyHighDate: Procedure                                             01420011
                                                                        01430001
/*                                                                      01440001
   IEFTMS7 IPL DATE MORE THAN 8 DAYS FROM LAST IPL                      01441001
   IEFTMS3 PREVIOUS IPL DATE = 1998/188                                 01442001
95 IEFTMS8 VERIFY DATE = 1998/229   OR 'HELP'                           01443001
   IEE600I REPLY TO 95 IS;HIGHDATE                                      01444001
*/                                                                      01490001
                                                                        01500001
   Call GLBVGET 'AOREPID'                                               01510011
   "OPER 'R "AOREPID",HIGHDATE'"                                        01520001
   Return                                                               01530011
                                                                        01540001
                                                                        02160601
/*%INCLUDE AO$ERROR */                                                  02160701
                                                                        02160801
