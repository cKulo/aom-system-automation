/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00021001
/*                                                                      00021101
                                                                        00021201
   ZRSMRS:                                                              00021301
                                                                        00021401
   ...                                                                  00021501
                                                                        00021701
   Input:                                                               00021801
     arg1: Name                                                         00021901
                                                                        00022001
   Output:                                                              00022101
     none                                                               00022201
*/                                                                      00022301
                                                                        00022401
/*%INCLUDE AO$EXC */                                                    00022501
/*%INCLUDE AO$TRACE */                                                  00022601
                                                                        00022701
/*If arg(1) = '' Then Signal HandleException*/                          00022801
                                                                        00022901
PoolName = 'SYSTEM'                                                     00023000
RC = SHARVGET("SYSTEM","šAFY_POOLSYS")                                  00023101
sys = šAFY_POOLSYS                                                      00023301
                                                                        00023401
RC = SHARVGET("SYSTEM","šAFY_POOLPLX")                                  00023501
plx = šAFY_POOLPLX                                                      00023701
                                                                        00023801
RC = SHARVGET(sys,"šAFY_PROFILE")                                       00023901
                                                                        00024001
RC = SHARVGET(sys,"šAFY_INITIATED")                                     00024101
sid = strip(šAFY_INITIATED)                                             00024201
                                                                        00024301
RC = SHARVGET(plx,"šAFY_RS."sid".")                                     00024401
RsNameList = šAFY_RS.sid.šRESOURCE                                      00024501
                                                                        00024601
Parse Var RsNameList 1 dlm 2 RsNames (dlm) .                            00024701
                                                                        00025300
AOM.RS.0 = words(RsNames)                                               00025401
Do i = 1 To AOM.RS.0                                                    00025501
   RsName = word(RsNames,i)                                             00025601
   RsData = šAFY_RS.sid.RsName                                          00025701
   Parse Var RsData 1 dlm 2 . (dlm) . (dlm) . (dlm) . (dlm),            00025801
             RsTask (dlm) .                                             00025901
   AOM.RS.i.NAME = RsName                                               00026101
   AOM.RS.i.TASK.0 = 1                                                  00026201
   AOM.RS.i.TASK.1 = RsTask                                             00026301
   Select                                                               00026401
      When right(RsTask,4) = "MSTR" Then Do                             00026501
         parse var RsTask ssid "MSTR"                                   00026601
         Call AddTask(ssid"DBM1")                                       00026701
         Call AddTask(ssid"RLM")                                        00026801
         Call AddTask(ssid"DIST")                                       00026901
         Call AddTask(ssid"SPAS")                                       00027001
         End                                                            00027101
      When RsTask = "CADS" Then Do                                      00027202
         Call AddTask("CADSXTD1")                                       00027402
         Call AddTask("CADSXTD2")                                       00027502
         Call AddTask("CADSXTD3")                                       00027602
         Call AddTask("CADSXTD4")                                       00027702
         End                                                            00027802
      When RsTask = "CSMAGENT" Then Do                                  00027902
         Call AddTask("CSMSLAVE")                                       00028002
         Call AddTask("CSM$DATA")                                       00028102
         End                                                            00028402
      When RsTask = "FTPQH" Then Do                                     00028503
         Call AddTask("FTP01")                                          00028603
         End                                                            00028803
      When RsName = "X01" Then Do                                       00028903
         Call AddTask("X01CI1")                                         00029003
         Call AddTask("X01CI2")                                         00029103
         Call AddTask("X01CI3")                                         00029203
         Call AddTask("X01CI4")                                         00029303
         Call AddTask("X01CI5")                                         00029403
         Call AddTask("X01CI6")                                         00029503
         Call AddTask("X01CI7")                                         00029603
         Call AddTask("X01CI8")                                         00029703
         Call AddTask("X01CI9")                                         00029803
         End                                                            00029903
      When RsName = "Y01" Then Do                                       00030003
         Call AddTask("Y01CI1")                                         00030103
         Call AddTask("Y01CI2")                                         00030203
         Call AddTask("Y01CI3")                                         00030303
         Call AddTask("Y01CI4")                                         00030403
         Call AddTask("Y01CI5")                                         00030503
         Call AddTask("Y01CI6")                                         00030603
         Call AddTask("Y01CI7")                                         00030703
         Call AddTask("Y01CI8")                                         00030803
         Call AddTask("Y01CI9")                                         00030903
         End                                                            00031003
      Otherwise                                                         00031103
      End                                                               00031203
   End                                                                  00031303
                                                                        00031403
RC = SHARVDEL("SYSTEM","AOM.RS.")                                       00031503
RC = SHARVPUT("SYSTEM","AOM.RS.")                                       00031603
Return                                                                  00031703
                                                                        00031803
AddTask:                                                                00031903
   t = AOM.RS.i.TASK.0 + 1                                              00032003
   AOM.RS.i.TASK.t = arg(1)                                             00032103
   AOM.RS.i.TASK.0 = t                                                  00032203
   return AOM.RS.i.TASK.0                                               00032303
                                                                        00032403
                                                                        00034203
/*%INCLUDE AO$ERROR */                                                  00035003
                                                                        00040001
