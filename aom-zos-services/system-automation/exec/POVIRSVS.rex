/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.06  2005.03.21   12:00:43.115507 */             00003106
/*                                                                      00004000
                                                                        00005000
   POVIRSVS:                                                            00006000
                                                                        00006100
   Get POVI REXX shared variables from SYSTEM or SYSPLEX pool.          00006202
                                                                        00006300
   Input:                                                               00006400
     arg1     POOL Identifier                                           00006500
     arg2     POVI Variable Suffix                                      00006707
          or                                                            00006901
     arg1     POOL Identifier                                           00007001
     arg2     POVI Environment Name                                     00007101
     arg3     POVI Varibale Suffix                                      00007201
                                                                        00007301
   Output:                                                              00007401
     Value of POVI environment variable or                              00008000
        if undefined POVI variable                                      00008100
                                                                        00009000
*/                                                                      00010000
                                                                        00010100
/*%INCLUDE AO$TRACE */                                                  00010200
                                                                        00010300
If arg() = 2 Then Do                                                    00011101
   Parse Upper Arg PoolId, VarSuffix                                    00011201
   EnvName = ''                                                         00011301
   End                                                                  00011401
Else Do                                                                 00011505
   Parse Upper Arg PoolId, EnvName, VarSuffix, Option                   00011605
   Option = left(Option,1)                                              00011705
   If Option = '' Then Option = 'M'   /* 'Match'*/                      00011805
   Else If Option = 'N' Then Nop                                        00011905
   Else If Option = 'M' Then Nop                                        00012005
   Else Option = 'M'                                                    00012105
   End                                                                  00012305
                                                                        00012405
If EnvName = '' Then Do                                                 00012505
   Parse Upper Arg PoolId, VarSuffix                                    00012605
   RC = SHARVGET(PoolId, "AOM.ENV.AFGATE."VarSuffix)                    00012705
   If RC = 0 Then VarValue = value("AOM.ENV.AFGATE."VarSuffix)          00012805
   Else Do                                                              00012905
      Select                                                            00013005
         When VarSuffix = 'APPLID' Then VarValue = 'OVIOA'              00013105
         When VarSuffix = 'DLM' Then VarValue = d2c(255)                00013205
         When VarSuffix = 'TRACE' Then VarValue = ''                    00013305
         When VarSuffix = 'DIAGNOSELEVEL' Then VarValue = 100           00013405
         When VarSuffix = 'RETURNONERROR' Then VarValue = 0             00013505
         When VarSuffix = 'USERID' Then VarValue = 'AOM'                00013605
         When VarSuffix = 'PASSWORD' Then VarValue = 'AOM'              00013705
         Otherwise                                                      00013805
         VarValue = ''                                                  00013905
         End                                                            00014005
      End                                                               00014105
   End                                                                  00014205
Else Do                                                                 00014305
   RC = SHARVGET(PoolId, "AOM.ENV."EnvName"."VarSuffix)                 00014405
   If RC = 0 Then VarValue = value("AOM.ENV."EnvName"."VarSuffix)       00014505
   Else Do                                                              00014606
      If Option = 'M' Then Do                                           00014706
         RC = SHARVGET(PoolId, "AOM.ENV.AFGATE."VarSuffix)              00014806
         If RC = 0 Then VarValue = value("AOM.ENV.AFGATE."VarSuffix)    00014906
                   Else VarValue = ''                                   00015006
         End                                                            00015106
      Else VarValue = ''                                                00015206
      End                                                               00015306
   End                                                                  00015406
                                                                        00016000
Return VarValue                                                         00060000
