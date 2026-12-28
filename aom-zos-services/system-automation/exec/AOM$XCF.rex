/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00003100
                                                                        00003200
   Define and activate all required XCF Links for all systems in        00003300
   sysplex.                                                             00003400
                                                                        00003500
   Activities:    START                                                 00003600
                  STOP                                                  00004001
                                                                        00004100
*/                                                                      00004200
/*%INCLUDE AO$EXC */                                                    00004300
/*%INCLUDE AO$TRACE */                                                  00004400
/*%INCLUDE AO$ARG */                                                    00004500
                                                                        00004600
RC.OK                       = 0                                         00004701
RC.ServerAlreadyActive      = 2302                                      00004801
RC.LinkDuplicateEntry       = 1004                                      00004901
RC.LinkAlreadyActive        = 1102                                      00005001
                                                                        00006000
Parse Upper Var Arg arg1 arg2 arg3 arg4 .                               00007001
                                                                        00008000
If arg2 = '.' Then arg2 = ''                                            00009001
activity = space(arg1 arg2)                                             00009101
                                                                        00009200
Call SYSVGET 'AOSYSID', 'AOLINKID'                                      00009301
                                                                        00009400
RC = SHARVGET("SYSTEM","AOM.XCF.")                                      00010701
                                                                        00010801
Signal off Error                                                        00011101
                                                                        00011201
Select                                                                  00011301
   When activity = 'START' Then Do                                      00011401
                                                                        00011501
      Do i = 1 to AOM.XCF.0                                             00015001
         If AOM.XCF.i.SID = AOSYSID Then Do                             00016001
            "COMM START TYPE(XCF)",                                     00016101
               "GROUP("AOM.XCF.i.Group")",                              00016201
               "MEMBER(SERVER)"                                         00016301
            Iterate                                                     00016501
            End                                                         00016601
                                                                        00016701
         "LINK DEFINE TYPE(XCF)",                                       00017001
                     "LINKID("AOM.XCF.i.SID")",                         00018001
                     "GROUP("AOM.XCF.i.Group")",                        00018101
                     "MEMBER(SERVER)",                                  00018201
                     "RECOVERY"                                         00018301
                                                                        00018401
         "LINK START  TYPE(XCF)",                                       00018501
                     "LINKID("AOM.XCF.i.SID")"                          00018601
         End                                                            00018801
      End                                                               00018901
                                                                        00019000
   When activity = 'STOP' Then Do                                       00025101
      "LINK STOP TYPE(XCF)"                                             00025201
      "COMM STOP TYPE(XCF)"                                             00025301
      "LINK DELETE TYPE(XCF)"                                           00025401
      End                                                               00025501
                                                                        00025601
   Otherwise                                                            00025701
      Call INFO "Exec" Src.Exec "does not support activity" activity    00025801
   End                                                                  00025901
                                                                        00026001
Return                                                                  00026101
                                                                        00026201
                                                                        00026301
/*%INCLUDE AO$ERROR */                                                  00026401
                                                                        00026501
