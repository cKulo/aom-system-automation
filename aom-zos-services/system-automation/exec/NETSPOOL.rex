/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*                                                                      00010305
<help>                                                                  00010405
                                                                        00010505
Valid Netspool Commands:                                                00010605
                                                                        00010705
  S jobname[.id]                                                        00010805
                                                                        00010905
                                                                        00011805
    F jobname[.id],LUNAME=lu-name,ADD                                   00011907
                                                                        00012005
    F jobname[.id],LUNAME=lu-name,DEL                                   00012107
                                                                        00012207
    F jobname[.id],LUNAME=lu-name,PURGE                                 00012307
                                                                        00012407
    F jobname.id,DISPLAY { LUNAME=luname                                00012507
                           SELECTED                                     00012607
                           STARTED                                      00012707
                           WAITING                                      00012807
                           TRACE          }                             00012907
                                                                        00013007
  F jobname[.id],QUIT                                                   00013107
                                                                        00013207
  F jobname[.id],QUIT FORCE                                             00013307
                                                                        00013407
  F jobname[.id],KILL                                                   00013507
  P jobname[.id]                                                        00013607
                                                                        00013707
                                                                        00013805
</help>                                                                 00013905
*/                                                                      00014005
/*%INCLUDE AO$EXC */                                                    00014105
/*%INCLUDE AO$TRACE */                                                  00014205
/*%INCLUDE AO$ARG */                                                    00014305
                                                                        00014405
Parse Upper Var Arg arg1 arg2 arg3 .                                    00014505
                                                                        00014605
If arg2 = '.' Then arg2 = ''                                            00014705
activity = space(arg1 arg2)                                             00014805
                                                                        00014905
Select                                                                  00015005
/*%INCLUDE AO$HELP */                                                   00015105
   When activity = 'START' Then Do                                      00015205
      "OPER 'S NETSPOOL'"                                               00015305
      End                                                               00015405
                                                                        00015505
   When activity = 'STOP' Then Do                                       00015605
      "OPER 'F NETSPOOL,QUIT'"                                          00015705
      End                                                               00015805
                                                                        00015905
   When activity = 'ADD' Then Do                                        00016005
      "OPER 'F NETSPOOL,LUNAME="arg3",ADD'"                             00016105
      End                                                               00016205
                                                                        00016305
   When activity = 'CHECK' Then Do                                      00016405
      Call CheckAppls                                                   00017005
      End                                                               00019803
                                                                        00019903
   Otherwise                                                            00020003
/*%INCLUDE AO$EVENT */                                                  00020103
   End                                                                  00020203
/*%INCLUDE AO$INFO */                                                   00020306
Return                                                                  00020403
                                                                        00020503
                                                                        00020603
CheckAppls:                                                             00020703
   RC = REDIRECT("Line.", "*")                                          00020803
                                                                        00020903
   "OPER 'D NET,ID=APPLNETS,E' RESP"                                    00021003
                                                                        00021103
   RC = GLBVGET('AOCASE')                                               00021203
                                                                        00021303
   Select                                                               00021403
      When AOCASE = 0 Then Do                                           00021503
         a = 0                                                          00021603
         Do l = 1 To Line.0                                             00021703
            Parse Var Line.l ISTxxx Line.l                              00021803
            If ISTxxx = 'IST080I' Then Do                               00021903
               Do Until Line.l = ''                                     00022003
                  Parse Var Line.l Appl State Line.l                    00022103
                  If verify(Appl, '*', 'M') = 0,                        00022203
                  &  State = 'CONCT' Then Do                            00022304
                     a = a + 1                                          00022403
                     Appl.a = Appl                                      00022503
                     End                                                00022603
                  End                                                   00022703
               End                                                      00022803
            End                                                         00022903
         Appl.0 = a                                                     00023003
/*                                                                      00023103
API1031E NETSPOOL.NETSPOOL LUNAME TTRARE* was not found in the printer  00023203
         inventory. ADD of LUNAME was rejected.                         00023303
API0824E NETSPOOL.NETSPOOL NP24 - VTAM does not recognize the LU.       00023403
API0842I NETSPOOL.NETSPOOL TTRA2B25 ADD succeeded.                      00023503
*/                                                                      00023603
         If Appl.0 > 0 Then Do                                          00023703
            Appls = ''                                                  00023803
            Do a = 1 To Appl.0                                          00023903
               "WAIT WTO('API0842I *',",                                00024003
                        "'API1031E *',",                                00024103
                        "'API0824E')",                                  00024203
               "AFTER('OPER ''F NETSPOOL,LUNAME="Appl.a",ADD''')",      00024303
               "JOBNAME(NETSPOOL)",                                     00024403
               "SECONDS(30)"                                            00024503
                                                                        00024603
               RC = GLBVGET('AOCASE')                                   00024703
               Select                                                   00024803
                  When AOCASE = 1 Then Do                               00024903
                     Appls = Appls Appl.a                               00025003
                     End                                                00025103
                  Otherwise                                             00025203
                  End                                                   00025303
               End                                                      00025403
            If Appls ^= '' Then Do                                      00025503
               Call GetCICSids                                          00025603
               Do c = 1 To CICSids.0                                    00025703
                  cAppls = space(Appls)                                 00025803
                  Do until cAppls = ''                                  00025903
                     iAppls = subword(cAppls, 1, 8)                     00026003
                     cAppls = substr(cAppls, length(iAppls)+1)          00026103
                     ModifyId = jobstep(CICSids.c.JobName)              00026203
                     "OPER 'F "ModifyId",CEMT SET NETNAME("iAppls")",   00026303
                           " INS CRE'"                                  00026403
                     End                                                00026503
                  End                                                   00026603
               End                                                      00026703
            End                                                         00026903
         End                                                            00027003
      Otherwise /* any kind of timeout has occured */                   00027103
      End                                                               00027203
   Return                                                               00027303
                                                                        00027403
                                                                        00027503
                                                                        00027603
GetCICSids:                                                             00027703
                                                                        00027803
   CICSid.0 = 0                                                         00027903
   c = 0                                                                00028003
   RC = afshow("SHOW RSVS(AOM.CICS.*.JOBNAME) PATTERN")                 00028103
   If RC = 0 Then Do n = 1 To AFSHOW.0                                  00028203
      v = n + 1                                                         00028303
      Parse Var AFSHOW.n 'šAOP0767 NAME =AOM.CICS.' CICSid '.JOBNAME'   00028403
      Parse Var AFSHOW.v 'šAOP0768 VALUE='JobName                       00028503
      If CICSid ^= '' Then Do                                           00028603
         c = c + 1                                                      00028703
         CICSid.c.!CICSID = CICSid                                      00028803
         CICSid.c.!JobName = JobName                                    00028903
         End                                                            00029003
      n = v                                                             00029103
      End                                                               00029203
   Return                                                               00029303
                                                                        00029403
/*%INCLUDE AO$ERROR */                                                  00029503
                                                                        00030002
