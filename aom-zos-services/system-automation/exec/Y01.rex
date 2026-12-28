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
Parse Upper Var Arg arg1 arg2 arg3                                      00083000
                                                                        00084000
If arg2 = '.' Then arg2 = ''                                            00085000
activity = space(arg1 arg2)                                             00086000
                                                                        00087000
Select                                                                  00088000
   When activity = 'START' Then Do                                      00089000
      "OPER 'S Y01CI'"                                                  00090000
      End                                                               00100000
                                                                        00110000
   When activity = 'STOP' Then Do                                       00120000
      "OPER 'S Y01STOP'"                                                00130000
      End                                                               00140000
                                                                        00150000
   When activity = 'TERM' Then Do                                       00160000
      RC = VerifyPid(arg3)                                              00170000
      If RC >< '' Then Do                                               00180000
         Parse Var RC User JobName ASID pid                             00190000
         "OPER 'F BPXOINIT,TERM="pid"'"                                 00200000
         End                                                            00210000
      End                                                               00220000
                                                                        00221000
   When activity = 'FORCE' Then Do                                      00222000
      RC =  VerifyPid(arg3)                                             00223000
      If RC >< '' Then Do                                               00224000
         Parse Var RC User JobName ASID pid                             00225000
         "OPER 'F BPXOINIT,FORCE="pid"'"                                00225100
         End                                                            00225200
      End                                                               00225300
                                                                        00225400
   When activity = 'CANCEL' Then Do                                     00225500
      RC = VerifyPid(arg3)                                              00225600
      If RC >< '' Then Do                                               00225700
         Parse Var RC User JobName ASID pid                             00225800
         "OPER 'CANCEL "JobName",A="ASID"'"                             00225900
         End                                                            00226000
      End                                                               00227000
                                                                        00228000
   Otherwise                                                            00229000
/*%INCLUDE AO$EVENT */                                                  00230001
   End                                                                  00240000
Return                                                                  00250000
                                                                        00260000
VerifyPid: Procedure expose AOM.                                        00270000
                                                                        00270100
   Parse arg pid                                                        00270200
                                                                        00270300
   rc = REDIRECT("line.", "*")                                          00270400
   "OPER 'D OMVS,PID="pid"' RESP"                                       00270500
/*                                                                      00270600
                                                                        00270700
D OMVS,PID=196871                                                       00270800
BPXO040I 08.35.31 DISPLAY OMVS 221                                      00270900
OMVS     000E ACTIVE          OMVS=(R3,XX)............................  00271000
USER     JOBNAME  ASID        PID       PPID STATE   START     CT_SECS  00271100
Y01ADM   Y01CI6   0092     196871   33751304 1FI   02.36.10      3.219  00271200
  LATCHWAITPID=         0 CMD=co.sapX01_DVEBMGS00 -F pf=/usr/sap/X01/S  00271300
 THREAD_ID        TCBõ     PRI_JOB  USERNAME   ACC_TIME SC  STATE       00271400
 188CA40000000001 008EE130 OMVS                   3.070 SEL .F...  .    00271500
                                                                        00271600
*/                                                                      00271700
   Do i = 1 To line.0 By 1                                              00271800
      Parse Var line.i lUser lJobName lAsid lPid .                      00271900
      If lPid = pid Then,                                               00272000
      If left(lJobName,5) = 'Y01CI' Then,                               00272100
      If lUser = 'Y01ADM' Then RETURN lUser lJobName lAsid lPid         00272200
      End                                                               00272300
                                                                        00272400
   msgid = AOM.Wto.MsgPrefix'0000'                                      00272500
   msgtext = 'Invalid pid, command execution denied !!'                 00272600
   Say msgid"  "msgtext                                                 00272700
   "WTO ' "msgtext"'",                                                  00272800
        "MSGID("msgid")",                                               00272900
        "ROUT("AOM.Wto.Rout")",                                         00273000
        "DESC("AOM.Wto.Desc")"                                          00274000
   Return ''                                                            00275000
                                                                        00276000
                                                                        00277000
/*%INCLUDE AO$ERROR */                                                  00278000
                                                                        00279000
