/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010101
/*%Copyright All Rights Reserved.  */                                   00010201
/*%Copyright Version 01.7  2006.08.22   20:37:59.015613 */              00010306
/*                                                                      00010401
<help>                                                                  00010500
                                                                        00010600
CADCOM   Advantage CA-Datacom/DB                                        00010701
                                                                        00010800
Introduction                                                            00010900
                                                                        00011000
   CA-Datacom/DB is a full service relational database management       00011101
   system. It provides for the storage, maintenance, and retrieval of   00011201
   your data.                                                           00011301
                                                                        00011402
   Note:   CADCOM is required for CA11 r3.                              00011505
                                                                        00011900
Activities and Qualifiers                                               00012000
                                                                        00012100
   HELP                                                                 00012201
   START                                                                00012301
   STOP                                                                 00012401
                                                                        00012501
Commands                                                                00012701
                                                                        00012801
   Console commands can be used for the following functions:            00012901
      ACCESS                                                            00013001
      FLEXPOOL                                                          00014001
      SECURITY                                                          00014101
   Console commands can be used for the following ACCT function options:00014201
      ACCT CLOSE                                                        00014301
      ACCT OPEN                                                         00014401
      ACCT SPILL                                                        00014501
   Console commands can be used for the following COMM options:         00014601
      CANCEL                                                            00014701
      CLRPXX                                                            00014801
      EOJ                                                               00014901
      EOJOFF                                                            00015001
      EOJFREE                                                           00015201
      EOJKEEP                                                           00015301
      NEWRXX                                                            00015401
      REQABORT nnnnnn                                                   00015501
      REQCOMIT nnnnn                                                    00015601
      REQROLBK nnnnn                                                    00015801
      STATUS                                                            00016001
      SNAP [BUFFERS]                                                    00016101
                                                                        00016201
      IOTASK                                                            00016301
      LOGSPL1 through LOGSPL5                                           00016401
      SMPTASK                                                           00016501
      SMPTASKR                                                          00016601
                                                                        00016701
      MAXSTEN                                                           00016801
      MAXSTIO                                                           00016901
      CBS MAX                                                           00017001
      CBS BFR                                                           00017101
      CBS OLD                                                           00017201
      CBS AGE                                                           00017301
                                                                        00017401
    To shutdown CADCOM all CA11 STCs on any Lpar must be suspended:     00017505
                                                                        00017805
      =SUSPEND                                                          00017905
      U11D-8000-5  SUSPENDING DATABASE ACTIVITY                         00018005
      U11D-8000-6  ENTER 'RESUME' COMMAND WHEN READY                    00018105
                                                                        00019005
    After restart of CADCOM, any suspended CA11 STC must be resumed:    00019105
                                                                        00019205
      =RESUME                                                           00020005
      U11D-8000-7  RESUMING DATABASE ACTIVITY                           00021005
      DB00101I - STARTED JOB-CA11     NUMBER--2040 CXX=ADCXX            00022005
      DB00118I - XCF TOGROUP=ADXGRP01  TOMUF=ADMUF01                    00022105
      DB00101I - STARTED JOB-CA11     NUMBER--2041 CXX=ADCXX            00022205
      DB00118I - XCF TOGROUP=ADXGRP01  TOMUF=ADMUF01                    00022305
      DB00101I - STARTED JOB-CA11     NUMBER--2042 CXX=ADCXX            00022405
      DB00101I - STARTED JOB-CA11     NUMBER--2043 CXX=ADCXX            00022505
                                                                        00022701
 mfg Kulovits / ITSOC                                                   00022801
                                                                        00022901
</help>                                                                 00023001
*/                                                                      00023101
                                                                        00023201
/*%INCLUDE AO$EXC */                                                    00023301
/*%INCLUDE AO$TRACE */                                                  00023401
/*%INCLUDE AO$ARG */                                                    00023501
                                                                        00023601
Parse Upper Var Arg arg1 arg2 .                                         00023701
                                                                        00023801
If arg2 = '.' Then arg2 = ''                                            00023901
activity = space(arg1 arg2)                                             00024001
                                                                        00024101
Select                                                                  00024201
/*%INCLUDE AO$HELP */                                                   00024301
   When activity = 'START' Then Do                                      00024401
      PLXQUERY.0 = 0                                                    00024506
      RC = PLXQUERY('GROUP', 'ADXGRP01', 'ADMUF01')                     00025603
      If RC = 0 && PLXQUERY.0 > 1 Then Do                               00025706
         Parse Var PLXQUERY.1 member status system jobname .            00025803
         Say "Resource" Src.Resource "is" status "on system" system,    00025904
             "as" jobname                                               00026003
         activity = 'EVENT START'                                       00026104
         End                                                            00026203
      Else Do                                                           00026403
         "OPER 'S CADCOM'"                                              00026503
         End                                                            00026603
      End                                                               00026703
                                                                        00026803
   When activity = 'START SUCCESS' Then Do                              00026905
      "OPER 'RO *ALL,=RESUME'"                                          00027007
      End                                                               00027105
                                                                        00027205
   When activity = 'STOP' Then Do                                       00027305
      If active('CADCOM') Then Do                                       00028005
         "OPER 'RO *ALL,=SUSPEND'"                                      00030007
         "OPER 'F CADCOM."jobstep('CADCOM')",EOJ'"                      00030105
         End                                                            00030205
      Else Do                                                           00030305
         activity = 'EVENT STOP'                                        00030405
         End                                                            00030505
      End                                                               00030605
                                                                        00032803
   Otherwise                                                            00032903
/*%INCLUDE AO$EVENT */                                                  00033003
   End                                                                  00033103
/*%INCLUDE AO$INFO */                                                   00033203
Return                                                                  00033303
                                                                        00033403
/*%INCLUDE AO$ERROR */                                                  00034001
