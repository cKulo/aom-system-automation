/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.03  2005.11.11   12:50:10.637088 */             00021103
/*                                                                      00021200
                                                                        00021300
   ZSTOP:                                                               00021400
                                                                        00021500
   Stops all STC/JOB/TSU with the specified name, entering one or       00021600
   more "STOP jobname(.identifier),A=aaaa" commands or                  00021700
   "F BPXOINIT,TERM=pid" commands                                       00021800
                                                                        00021900
   Input:                                                               00022000
     arg1: Jobname(.identifier)                                         00022100
     arg2: Type (optional)                                              00022200
                                                                        00022300
   Output:                                                              00022400
     none                                                               00022500
*/                                                                      00022600
                                                                        00022700
/*%INCLUDE AO$EXC */                                                    00022800
/*%INCLUDE AO$TRACE */                                                  00022900
                                                                        00023000
If arg(1, 'Exists') Then Do                                             00023101
   Parse Value arg(1) with Jobname '.' Identifier                       00023201
   Select                                                               00023300
      When Jobname = '*' Then Do                                        00023401
         If arg(2, 'Omitted') Then Signal HandleException               00023501
         End                                                            00023601
      Otherwise                                                         00023701
      End                                                               00023801
   End                                                                  00023901
Else Signal HandleException                                             00024001
                                                                        00024101
If arg(2, 'Exists') Then                                                00024201
   Select                                                               00024301
      When arg(2) = 'STC' Then nop                                      00024401
      When arg(2) = 'TSU' Then nop                                      00024501
      When arg(2) = 'BPX' Then nop                                      00024601
      When arg(2) = 'JOB' Then nop                                      00024701
      Otherwise                                                         00024801
      Signal HandleException                                            00024901
      End                                                               00025001
Else Type = "*"                                                         00025101
                                                                        00025201
ASCB = RxASCB(arg(1), arg(2))                                           00025301
                                                                        00025401
If length(ASCB) > 1 Then Do                                             00025501
   Parse Var ASCB NL 2 ASCB                                             00025601
   Do Until length(ASCB) = 0                                            00025701
      Parse Var ASCB dlm 2 JobName,                                     00025801
                    (dlm)  StepName,                                    00025901
                    (dlm)  ProcStep,                                    00026001
                    (dlm)  JobType,                                     00026101
                    (dlm)  Asid,                                        00026201
                    (dlm)  aASCB (dlm) . (NL) ASCB                      00026301
      "OPER 'P "strip(JobName)",A="Asid"'"                              00026402
/* IEE342I STOP     REJECTED-TASK BUSY*/                                00026503
/*    If JobType = 'BPX' Then Do*/                                      00026603
         pids = RxGetPid(Asid)                                          00026701
         Do i = 1 to words(pids)                                        00026801
            Do 3                                                        00026901
               "WAIT WTO('IEE342I * REJECTED-TASK BUSY',",              00027001
                        "'BPXM027I COMMAND ACCEPTED*')",                00027101
                    "AFTER('OPER ''F BPXOINIT,TERM="word(pids,i)"''')", 00027201
                    "SECONDS(5)"                                        00027301
               RC = GLBVGET('AOCASE')                                   00027401
               If AOCASE = 1 Then Iterate                               00027501
               Leave                                                    00027601
               End                                                      00027701
            End                                                         00027801
/*       End*/                                                          00027903
      End                                                               00028001
   End                                                                  00028101
Return                                                                  00028201
                                                                        00028301
/*%INCLUDE AO$ERROR */                                                  00028401
                                                                        00029000
