/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.10  2005.11.10   12:10:22.637218 */             00021110
/*                                                                      00021201
                                                                        00021301
   ZCANCEL:                                                             00021401
                                                                        00021501
   Cancel all STC/JOB/TSU with the specified name, entering one or      00021601
   more "CANCEL jobname,A=aaaa" commands.                               00021701
                                                                        00021801
   Input:                                                               00021901
     arg1: Name                                                         00022001
     arg2: Type (optional)                                              00022106
                                                                        00022206
   Output:                                                              00022306
     none                                                               00022406
*/                                                                      00022501
                                                                        00022601
/*%INCLUDE AO$EXC */                                                    00022700
/*%INCLUDE AO$TRACE */                                                  00022800
                                                                        00022900
If arg(1, 'Exists') Then                                                00023006
   Select                                                               00023106
   When arg(1) = '*' Then Do                                            00023207
      If arg(2, 'Omitted') Then Signal HandleException                  00023306
      End                                                               00023406
   Otherwise                                                            00023506
   End                                                                  00023606
Else Signal HandleException                                             00023706
                                                                        00023806
If arg(2, 'Exists') Then                                                00023906
   Select                                                               00024006
   When arg(2) = 'STC' Then nop                                         00024106
   When arg(2) = 'TSU' Then nop                                         00024206
   When arg(2) = 'BPX' Then nop                                         00024306
   When arg(2) = 'JOB' Then nop                                         00024406
   Otherwise                                                            00024506
   Signal HandleException                                               00024606
   End                                                                  00024706
Else Type = "*"                                                         00024806
                                                                        00024906
ASCB = RxASCB(arg(1), arg(2))                                           00025006
                                                                        00025106
If length(ASCB) > 1 Then Do                                             00025206
   Parse Var ASCB NL 2 ASCB                                             00025306
   Do Until length(ASCB) = 0                                            00025406
      Parse Var ASCB dlm 2 JobName,                                     00025506
                    (dlm)  StepName,                                    00025606
                    (dlm)  ProcStep,                                    00025706
                    (dlm)  JobType,                                     00025806
                    (dlm)  Asid,                                        00025906
                    (dlm)  aASCB (dlm) . (NL) ASCB                      00026010
      "OPER 'C "strip(JobName)",A="Asid"'"                              00026208
      End                                                               00026308
   End                                                                  00026408
Return                                                                  00026702
                                                                        00026800
/*%INCLUDE AO$ERROR */                                                  00026900
                                                                        00027000
