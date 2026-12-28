/* Rexx */                                                              00001002
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002002
/*%Copyright All Rights Reserved.  */                                   00003002
                                                                        00004002
/*%INCLUDE AO$EXC */                                                    00005002
/*%INCLUDE AO$TRACE */                                                  00006002
/*%INCLUDE AO$ARG */                                                    00007002
                                                                        00008002
Parse Upper Var Arg arg1 arg2 .                                         00009020
                                                                        00009102
If arg2 = '.' Then arg2 = ''                                            00009220
activity = space(arg1 arg2)                                             00009320
                                                                        00009402
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00009520
                                                                        00009602
If AOTTYPE = 'WTO' Then Do                                              00009720
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009920
                         Else Parse Var AOTEXT msgid .                  00010020
   Select                                                               00010120
      When msgid = 'MSGID' Then Call AnyProc                            00010220
      Otherwise                                                         00010820
      End                                                               00010920
   End                                                                  00011020
                                                                        00011102
If AOTTYPE = 'CMD',                                                     00011220
 ! AOTTYPE = 'TOD' Then Do                                              00011320
   Select                                                               00011520
                                                                        00011614
      When activity = 'PROMPT' Then Do                                  00020220
         Call PromptOperator                                            00020320
         End                                                            00020520
                                                                        00020614
      When activity = 'START' Then Do                                   00020720
         RC = SHARVGET("SYSTEM","AOM.IPL.")                             00020820
         If value('AOM.IPL.Request') = "PROMPT" Then Do                 00020920
            Call PromptOperator                                         00021220
            End                                                         00022020
         "WTO 'Resource AUTOIPL  START completed'",                     00022209
          "MSGID(!AOM0000)",                                            00022309
          "ROUT(11)"                                                    00022409
         End                                                            00022520
                                                                        00022614
      When activity = 'STARTED' Then Do                                 00022720
         RC = value("AOM.Resource."Src.Exec".Status",activity)          00022820
         RC = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")               00022920
         End                                                            00023120
                                                                        00023214
      When activity = 'START FAILED' Then Do                            00023320
         RC = value("AOM.Resource."Src.Exec".Status",activity)          00023420
         RC = SHARVPUT("SYSTEM", "AOM.Resource.", "CKPT")               00023520
         End                                                            00023620
                                                                        00023714
      When activity = 'STOP' Then Do                                    00023820
         "TRAP DEL(AUTOIPL*)"                                           00023914
         End                                                            00024020
                                                                        00024114
      Otherwise                                                         00024220
      End                                                               00024320
   End                                                                  00024420
                                                                        00024514
Return                                                                  00024620
                                                                        00025014
                                                                        00090000
PromptOperator: Procedure                                               00091020
                                                                        00092002
   autoipl = '?'                                                        00100002
                                                                        00110002
   Do Until autoipl.status = 'ok'                                       00120020
      "WTOR 'Request AUTOIPL ''Y'' or ''N'';",                          00130002
            "Default = ''Y'' after 30 secs'",                           00140002
            "MSGID(!AOM000A)",                                          00150002
            "ROUT(1)",                                                  00160002
            "DESC(2)",                                                  00170002
            "REPLY(REPLY)",                                             00180002
            "TIMEOUT(30,'Y')"                                           00190002
                                                                        00200002
      Call GLBVGET('REPLY')                                             00210020
      Upper REPLY                                                       00220020
                                                                        00230002
      Select                                                            00240020
         When REPLY = 'Y' Then Do                                       00250020
            autoipl.status = 'ok'                                       00260002
            AOM.IPL.Request = 'AUTO'                                    00270002
            End                                                         00280020
         When REPLY = 'N' Then Do                                       00290020
            autoipl.status = 'ok'                                       00300002
            AOM.IPL.Request = 'OPER'                                    00310002
            End                                                         00320020
         Otherwise                                                      00330020
            "WTO 'Invalid Reply'",                                      00340002
                 "MSGID(!AOM000I)",                                     00350002
                 "ROUT(1)"                                              00360002
         End                                                            00370020
      End                                                               00380020
                                                                        00390002
   RC = SHARVPUT('SYSTEM','AOM.IPL.','CKPT');                           00400020
   "WTO 'IPL Mode "AOM.IPL.Request" selected'",                         00410002
        "MSGID(!AOM000I)",                                              00420002
        "ROUT(1)"                                                       00430002
                                                                        00440002
   Return AOM.IPL.Request                                               00450020
                                                                        00460000
/*%INCLUDE AO$ERROR */                                                  00470000
                                                                        00480000
