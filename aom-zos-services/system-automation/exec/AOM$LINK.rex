/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00003100
                                                                        00003200
   Define and activate all required APPC Links between AOMA, AOMB,      00003300
   AOMC, and AOMD.                                                      00003400
                                                                        00003500
   Activities:    START                                                 00003600
                  START COMM                                            00003700
                  START LINK                                            00003800
                  STOP LINK                                             00003900
                  STOP COMM                                             00004000
                                                                        00004100
*/                                                                      00004200
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
RC.OK                       = 0                                         00008102
RC.ServerAlreadyActive      = 2302                                      00008302
RC.LinkDuplicateEntry       = 1004                                      00008502
RC.LinkAlreadyActive        = 1102                                      00008602
                                                                        00008700
Parse Upper Var Arg arg1 arg2 arg3 .                                    00010602
                                                                        00010702
If arg2 = '.' Then arg2 = ''                                            00010802
activity = space(arg1 arg2)                                             00010902
                                                                        00011002
Call SYSVGET 'AOSYSID'                                                  00011102
Call GLBVGET 'AOSID'                                                    00011203
                                                                        00011302
Signal off Error                                                        00011402
                                                                        00012002
Select                                                                  00013702
   When activity = 'START' Then Do                                      00013802
      LocalId = SYSX()                                                  00014001
      "COMM START TPNAME(AOM"LocalId")",                                00014200
                 "LLUNAME(AOM"LocalId"I)"                               00014300
      If RC = RC.OK !,                                                  00014402
         RC = RC.ServerAlreadyActive,                                   00014502
      Then Do i = 1 to 5                                                00014602
         RemoteId = SYSX(i)                                             00014700
         If LocalId = RemoteId Then Iterate                             00014802
/*       "LINK DEFINE LINKID(SYS"RemoteId")",*/                         00014900
         "LINK DEFINE LINKID(SY"i")",                                   00015000
                     "TPNAME(AOM"RemoteId")",                           00015100
                     "MODENAME(AOLMODE)",                               00015200
                     "PLUNAME(AOM"RemoteId"I)"                          00015300
         If RC = RC.OK ! ,                                              00015402
            RC = RC.LinkDuplicateEntry ,                                00015502
         Then Do                                                        00015602
/*          "LINK START LINKID(SYS"RemoteId")"*/                        00015700
            "LINK START LINKID(SY"i")"                                  00015800
            If RC = 0 ! ,                                               00015902
               RC = RC.LinkAlreadyActive ,                              00016002
            Then Do                                                     00016102
               Say 'Link from SYS'LocalId 'to SYS'RemoteId,             00016202
                   'started successfully'                               00016300
/*             Data = "EX AOM$LINK 'START LINK "LocalId"'"*/            00016401
               Data = "EX "Src.Exec" 'START LINK "AOSID"'"              00016502
               RC = COMSDRCV('SY'i, Data, 'EXEC', 12)                   00016602
               If RC = 0 Then Do                                        00016702
                  If COMDATA.1 = 'OK' Then Do                           00016802
                     Say 'Link from SYS'RemoteId 'to SYS'LocalId,       00016902
                         'started successfully'                         00017001
                     End                                                00017102
                  Else Do                                               00017202
                     Say 'Link from SYS'RemoteId 'to SYS'LocalId,       00017302
                         'not started successfully' RC                  00017402
                     "LINK DELETE LINKID("AOSID")"                      00017502
                     End                                                00017602
                  End                                                   00017702
               Else Do                                                  00017802
                  Say 'Link from SYS'RemoteId 'to SYS'LocalId,          00017902
                      'cannot be initiated' RC                          00018002
                  End                                                   00018102
               End                                                      00018202
            Else Do                                                     00018302
               Say 'Link from SYS'LocalId 'to SYS'RemoteId,             00018902
                   'not started successfully' RC                        00019002
               End                                                      00019202
            End                                                         00019302
         End                                                            00019402
      End                                                               00019502
                                                                        00019600
   When activity = 'START COMM' Then Do                                 00019702
      LocalId = SYSX()                                                  00019800
      "COMM START TPNAME(AOM"LocalId")",                                00019900
                 "LLUNAME(AOM"LocalId"I)"                               00020000
      End                                                               00020102
                                                                        00020200
   When activity = 'START LINK' Then Do                                 00020302
      RC = GLBVGET('AOCLNTID')                                          00020502
      If RC = 0 Then RemoteResponse = (1 == 0)                          00020702
                Else RemoteResponse = (1 == 1)                          00020802
      LocalId = SYSX()                                                  00020900
      RemoteId = SYSX(arg3)                                             00021001
/*    "LINK DEFINE LINKID(SYS"RemoteId")",                              00021101
                  "TPNAME(AOM"RemoteId")",                              00021200
                  "MODENAME(AOLMODE)",                                  00021300
                  "PLUNAME(AOM"RemoteId"I)"*/                           00021401
      "LINK DEFINE LINKID("arg3")",                                     00021502
                  "TPNAME(AOM"RemoteId")",                              00021601
                  "MODENAME(AOLMODE)",                                  00021701
                  "PLUNAME(AOM"RemoteId"I)"                             00021801
      If RC = RC.OK ! ,                                                 00021902
         RC = RC.LinkDuplicateEntry ,                                   00022002
      Then Do                                                           00022102
         "LINK START LINKID("arg3")"                                    00022202
         If RC = 0 ! ,                                                  00022302
            RC = RC.LinkAlreadyActive ,                                 00022402
         Then Do                                                        00022502
            Say 'Link from SYS'LocalId 'to SYS'RemoteId,                00022602
                'started successfully'                                  00022701
            If RemoteResponse Then Do                                   00022802
               Data = 'OK'                                              00022901
               RC = COMSDRCV(,Data,'DATARPLY')                          00023002
               End                                                      00023102
            End                                                         00023202
         Else Do                                                        00023302
            Say 'Link from SYS'LocalId 'to SYS'RemoteId,                00023402
                'not started successfully' RC                           00023502
            If RemoteResponse Then Do                                   00023602
               Data = 'NOTOK'                                           00023701
               RC = COMSDRCV(,Data,'DATARPLY')                          00023802
               End                                                      00023902
            "LINK DELETE LINKID("arg3")"                                00024002
            End                                                         00024102
         End                                                            00024202
      End                                                               00024302
                                                                        00024401
   When activity = 'STOP' Then Do                                       00024502
      "LINK STOP"                                                       00024601
      "COMM STOP"                                                       00024702
      "LINK DELETE"                                                     00024802
      End                                                               00024902
                                                                        00025002
   When activity = 'STOP LINK' Then Do                                  00025102
      "LINK STOP"                                                       00025202
      End                                                               00025302
                                                                        00025402
   When activity = 'STOP COMM' Then Do                                  00025502
      "COMM STOP"                                                       00025602
      End                                                               00025702
                                                                        00025802
   Otherwise                                                            00025902
      Call INFO "Exec" Src.Exec "does not support activity" activity    00026002
   End                                                                  00026102
                                                                        00026202
Return                                                                  00026302
                                                                        00026402
                                                                        00026502
SYSX: Procedure Expose AOSYSID                                          00026602
                                                                        00026702
   Parse Arg a                                                          00026802
                                                                        00027002
   If arg() = 0 Then SYSID = AOSYSID                                    00027102
   Else Do                                                              00027202
      If left(a,2) = 'SY' Then SYSID = a                                00027302
                          Else SYSID = 'SY'a                            00027402
      End                                                               00027502
   Return translate(substr(SYSID,3,1),'ABCDEFGHI','123456789')          00027602
                                                                        00027702
/*%INCLUDE AO$ERROR */                                                  00028002
                                                                        00030000
