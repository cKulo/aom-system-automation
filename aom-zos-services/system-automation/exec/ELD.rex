/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020109
/*%Copyright All Rights Reserved.  */                                   00020200
                                                                        00020300
/*%INCLUDE AO$EXC */                                                    00020509
/*%INCLUDE AO$TRACE */                                                  00020611
/*%INCLUDE AO$ARG */                                                    00020709
                                                                        00020800
Parse Upper Var Arg arg1 arg2 .                                         00020920
                                                                        00021000
If arg2 = '.' Then arg2 = ''                                            00021120
activity = space(arg1 arg2)                                             00021220
                                                                        00021300
Call SYSVGET 'AOSYSID'                                                  00021720
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00021820
                                                                        00022013
If AOTTYPE = 'WTO' Then Do                                              00022120
                                                                        00022213
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00022720
                         Else Parse Var AOTEXT msgid .                  00022820
   Select                                                               00022920
      When msgid = 'LOD1053' Then Call ReplyYES                         00023020
      Otherwise                                                         00024020
      End                                                               00024120
   End                                                                  00024220
                                                                        00024313
If AOTTYPE = 'CMD',                                                     00024420
 ! AOTTYPE = 'TOD' Then Do                                              00024520
                                                                        00024800
   Select                                                               00024920
      When activity = 'START' Then Do                                   00025020
         "TRAP DEL("Src.TrapId"*)"                                      00025119
/*                                                                      00025213
*52 LOD1053  REPLY 'Y' TO CONTINUE, 'R' TO REPEAT DISPLAY               00025313
*/                                                                      00025413
         "TRAP ADD("Src.TrapId"LOD1053)",                               00025519
          "WTO('## LOD1053 *')",                                        00025613
          "ACTION('EX "Src.Exec"')",                                    00025713
          "LOG",                                                        00025813
          "ENABLE"                                                      00025913
                                                                        00026013
         "OPER 'S ELD,MEM=&&CPCN.0'"                                    00026113
         End                                                            00026220
                                                                        00026313
      When activity = 'STOP' Then Do                                    00026420
         jobstep = jobstep('ELD')                                       00026513
         "WAIT WTO('LOD0620 PROSMS * HAS BEEN STOPPED*',",              00026613
                  "'LOD0250 PROSMS HAS NOT BEEN STARTED*')",            00026713
              "AFTER('OPER ''F "jobstep",P PROSMS''')",                 00026813
              "SYSID('"aosysid"')",                                     00026913
              "SECONDS(120)"                                            00027013
         RC=GLBVGET('AOCASE')                                           00027120
         Select                                                         00027220
            When AOCASE=1 ! AOCASE = 2 Then Do                          00027320
               "OPER 'P "jobstep"'"                                     00027413
               Return 0                                                 00027520
               End                                                      00027620
            When AOCASE=11 Then Do   /* time out */                     00027720
               Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"     00027820
               End                                                      00027920
            Otherwise Nop                                               00028020
            End                                                         00028120
         End                                                            00028220
                                                                        00028313
      When activity = 'INFO' Then Do                                    00028420
         "OPER 'F ELD,STATUS'"                                          00028513
         End                                                            00028620
                                                                        00028713
      When activity = 'CANCEL' Then Do                                  00028820
         "OPER 'C ELD'"                                                 00028913
         End                                                            00029020
                                                                        00029113
      Otherwise                                                         00029220
/*%INCLUDE AO$EVENT */                                                  00029318
      End                                                               00029420
                                                                        00029513
   End                                                                  00029620
Return                                                                  00029720
                                                                        00029813
                                                                        00029913
ReplyYES: Procedure                                                     00030020
/*                                                                      00030113
   52 LOD1053  REPLY 'Y' TO CONTINUE, 'R' TO REPEAT DISPLAY             00030213
*/                                                                      00030313
   Call GLBVGET 'AOREPID'                                               00030820
   Call ZREPLY AOREPID, 'Y', 20                                         00030920
   Return                                                               00031020
                                                                        00031113
                                                                        00031213
/*%INCLUDE AO$ERROR */                                                  00032013
                                                                        00040013
