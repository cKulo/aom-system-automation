/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
RC = SHARVGET("SYSTEM","AOM.WTO.")                                      00081000
                                                                        00082000
Parse Upper Var Arg arg1 arg2 arg3                                      00090000
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00130000
Select                                                                  00140000
   When activity = 'START' Then Do                                      00150000
      "OPER 'S X01CI'"                                                  00160000
      End                                                               00170000
                                                                        00180000
   When activity = 'STOP' Then Do                                       00190000
      "OPER 'S X01STOP'"                                                00200000
      End                                                               00210000
                                                                        00220000
   When activity = 'TERM' Then Do                                       00221000
      RC = VerifyPid(arg3)                                              00221100
      If RC >< '' Then Do                                               00221200
         Parse Var RC User JobName ASID pid                             00221300
         "OPER 'F BPXOINIT,TERM="pid"'"                                 00222000
         End                                                            00222100
      End                                                               00222200
                                                                        00224000
   When activity = 'FORCE' Then Do                                      00225000
      RC =  VerifyPid(arg3)                                             00225100
      If RC >< '' Then Do                                               00225200
         Parse Var RC User JobName ASID pid                             00225400
         "OPER 'F BPXOINIT,FORCE="pid"'"                                00225500
         End                                                            00225600
      End                                                               00227000
                                                                        00228000
   When activity = 'CANCEL' Then Do                                     00229000
      RC = VerifyPid(arg3)                                              00229100
      If RC >< '' Then Do                                               00229200
         Parse Var RC User JobName ASID pid                             00229400
         "OPER 'CANCEL "JobName",A="ASID"'"                             00229500
         End                                                            00229600
      End                                                               00229700
                                                                        00230200
   Otherwise                                                            00231000
/*%INCLUDE AO$EVENT */                                                  00232001
   End                                                                  00250000
Return                                                                  00260000
                                                                        00270000
VerifyPid: Procedure expose AOM.                                        00270100
                                                                        00270200
   Parse arg pid                                                        00270300
                                                                        00270400
   rc = REDIRECT("line.", "*")                                          00271100
   "OPER 'D OMVS,PID="pid"' RESP"                                       00271200
/*                                                                      00271300
                                                                        00271400
D OMVS,PID=196871                                                       00271500
BPXO040I 08.35.31 DISPLAY OMVS 221                                      00271600
OMVS     000E ACTIVE          OMVS=(R3,XX)............................  00271700
USER     JOBNAME  ASID        PID       PPID STATE   START     CT_SECS  00271800
X01ADM   X01CI6   0092     196871   33751304 1FI   02.36.10      3.219  00271900
  LATCHWAITPID=         0 CMD=co.sapX01_DVEBMGS00 -F pf=/usr/sap/X01/S  00272000
 THREAD_ID        TCBõ     PRI_JOB  USERNAME   ACC_TIME SC  STATE       00272100
 188CA40000000001 008EE130 OMVS                   3.070 SEL .F...  .    00272200
                                                                        00272300
*/                                                                      00272400
   Do i = 1 To line.0 By 1                                              00272500
      Parse Var line.i lUser lJobName lAsid lPid .                      00272600
      If lPid = pid Then,                                               00272700
      If left(lJobName,5) = 'X01CI' Then,                               00272800
      If lUser = 'X01ADM' Then RETURN lUser lJobName lAsid lPid         00272900
      End                                                               00273000
                                                                        00274000
   msgid = AOM.Wto.MsgPrefix'0000'                                      00274100
   msgtext = 'Invalid pid, command execution denied !!'                 00274200
   Say msgid"  "msgtext                                                 00274300
   "WTO ' "msgtext"'",                                                  00274400
        "MSGID("msgid")",                                               00274500
        "ROUT("AOM.Wto.Rout")",                                         00275000
        "DESC("AOM.Wto.Desc")"                                          00276000
   Return ''                                                            00276100
                                                                        00277000
                                                                        00279000
/*%INCLUDE AO$ERROR */                                                  00280000
                                                                        00290000
