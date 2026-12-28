/* Rexx */                                                              00001100
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00001200
/*%Copyright All Rights Reserved.  */                                   00001300
/*                                                                      00001400
                                                                        00001500
   ZCICS:                                                               00001600
                                                                        00001700
   Retrieves information about CICS subsystems.                         00001800
                                                                        00002100
   Input:                                                               00002200
     arg1: Id                                                           00002300
                                                                        00002400
           The string "CICS" is removed from the supplied Id            00002500
           if necessary to build the local nickname.                    00002600
                                                                        00002700
           e.g.  TCICS2 --> T2                                          00002800
                 CICST2 --> T2                                          00002900
                                                                        00003000
   Output:                                                              00003100
     RC Id JobName SysName MbrStat ApplName                             00003200
                                                                        00003300
     RC           ReturnCode from PLXQUERY function                     00003400
     Id           Local NickName for CICS Subsystem                     00003500
     JobName      Jobname for CICS Subsystem                            00003600
     SysName      SYSNAME of system where CICS is active                00003700
     MbrStat      Status of XCF member in Group DFHIR000                00003800
     ApplName     Cics APPLID                                           00003900
                                                                        00004100
*/                                                                      00004200
                                                                        00004300
/*%INCLUDE AO$EXC */                                                    00004400
/*%INCLUDE AO$TRACE */                                                  00004500
                                                                        00004600
Parse Arg Environment                                                   00004800
                                                                        00005200
i = pos('CICS',Environment)                                             00005300
If i > 0 Then Id = delstr(Environment,i,4)                              00005400
         Else Id = Environment                                          00005500
If Id = '' Then Id = '.'                                                00005601
MbrName = 'CICS'Id                                                      00005700
ApplName = 'CICS'Id                                                     00005800
                                                                        00005900
RC = PLXQUERY('GROUP', 'DFHIR000', MbrName)                             00006000
If RC = 0 Then Do                                                       00006100
   Do p = 1 To PLXQUERY.0                                               00006200
      Parse Var PLXQUERY.p xcfmbr MbrStat SysName JobName .             00006300
      If xcfmbr = MbrName Then Leave                                    00006400
      End                                                               00006500
   End                                                                  00006600
Else Do                                                                 00006700
   JobName = left(Id,1)'CICS'substr(Id,2)                               00006800
   SysName = 'n/a'                                                      00006900
   MbrStat = 'INACTIVE'                                                 00007000
   End                                                                  00007100
                                                                        00007200
Return RC Id JobName SysName MbrStat ApplName                           00008000
                                                                        00009000
/*%INCLUDE AO$ERROR */                                                  00010000
                                                                        00020000
