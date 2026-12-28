/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.28  2004.09.16   09:31:47.253452 */             00030128
/*                                                                      00030227
<help>                                                                  00030327
                                                                        00032009
   Make a predefined response to WTOR messages With a specified delay.  00032126
   To add a trap for a new WTOR message, insert the following           00032213
   statement in the "START" activity section and reinit the Exec:       00032313
                                                                        00032413
      Call AddWTOR 'pattern', 'delay', 'response'                       00032526
                                                                        00032613
           pattern .... WTOR message text pattern                       00032713
           delay ...... delay in seconds                                00032813
           response ... response that will be issued after              00032913
                        the specified delay.                            00033013
                                                                        00033109
</help>                                                                 00033227
*/                                                                      00034009
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00090026
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00100026
                                                                        00110000
If AOTTYPE = 'WTO' Then Do                                              00120026
   Parse Var Arg delay reply                                            00130026
                                                                        00131018
   Call GLBVGET 'AOREPID'                                               00131126
   Call ZREPLY AOREPID, reply, delay                                    00132026
   Return                                                               00133026
   End                                                                  00133126
                                                                        00134018
If AOTTYPE = 'CMD',                                                     00135026
 ! AOTTYPE = 'TOD' Then Do                                              00136026
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00310026
   If arg2 = '.' Then arg2 = ''                                         00320026
   activity = space(arg1 arg2)                                          00330026
                                                                        00340000
   Select                                                               00350026
      When activity = 'START' Then Do                                   00360026
         "TRAP DEL("Src.TrapId"*)"                                      00370025
         id = 0                                                         00380000
/*                                                                      00380207
94 IEFTMS0 REPLY 'U' FOR CA-1 Version-5.2 INITIALIZATION OR 'HELP'      00380326
*/                                                                      00380507
         Call AddWTOR 'IEFTMS0 *', '15', 'U'                            00380626
                                                                        00380713
/*                                                                      00380821
94 ICK003D REPLY U TO ALTER VOLUME 3*                                   00380921
*/                                                                      00381021
/*       Call AddWTOR 'ICK003D REPLY U TO ALTER VOLUME 3*',,            00381126
           '60', 'U'*/                                                  00381221
                                                                        00381321
/*                                                                      00381421
20 CSV233D UNKNOWN LIBRARY LOOKASIDE MODIFY OPTION "REFRESHL  ". ENTER  00381621
"REFRESH" OR "UPDATE=xx"; OR ENTER "U" TO CANCEL                        00381721
*/                                                                      00381821
         Call AddWTOR 'CSV233D UNKNOWN LIBRARY LOOKASIDE MODIFY *',,    00381926
           '10', 'U'                                                    00382021
                                                                        00382121
/*                                                                      00382220
   IEFTMS2 DATE MAY BE INCORRECT                                        00382320
   IEFTMS3 PREVIOUS IPL DATE = 1998/257                                 00382420
89 IEFTMS4 VERIFY DATE = 1998/264   OR 'HELP'                           00382520
*/                                                                      00382620
         Call AddWTOR 'IEFTMS4 *', '15', 'U'                            00382726
                                                                        00382820
/*                                                                      00389307
    IEFTMS7 IPL DATE MORE THAN 8 DAYS FROM LAST IPL                     00389407
    IEFTMS3 PREVIOUS IPL DATE = 1998/188                                00389507
 95 IEFTMS8 VERIFY DATE = 1998/229   OR 'HELP'                          00389607
*/                                                                      00389807
         Call AddWTOR 'IEFTMS8 *', '15', 'HIGHDATE'                     00389926
                                                                        00390013
/*                                                                      00391004
ARC0380A RECALL WAITING FOR VOLUME volser IN USE BY HOST procid, FUNCTIO00400004
         function.  REPLY WAIT, CANCEL, OR MOUNT                        00410004
*/                                                                      00490004
         Call AddWTOR 'ARC0380A *', '30', 'WAIT'                        00490126
                                                                        00490213
/*                                                                      00500004
ARC0381A ALLOCATION REQUEST FAILED FOR volser FOR {MIGRATION | RECALL | 00510004
         BACKUP | RECOVER | CDSBACKUP | RECYCLE | DUMP | AUDIT | TAPECOP00520004
         | UNKNOWN} REPLY WAIT OR CANCEL                                00530004
         Call AddWTOR 'ARC0381A *', '30', 'WAIT'                        00590126
*/                                                                      00590222
                                                                        00590313
/*                                                                      00640105
20 IKT010D 00011 USER(S) ACTIVE, REPLY 'SIC' OR 'FSTOP'                 00640205
         Call AddWTOR 'IKT010D *', '20', 'SIC'                          00640426
*/                                                                      00640523
                                                                        00640613
/*                                                                      00641204
IKT012D  TCAS TERMINATION IN PROGRESS -- SPECIFY 'U' OR 'DUMP'          00642004
*/                                                                      00645004
         Call AddWTOR 'IKT012D *', '10', 'U'                            00645126
                                                                        00649104
/*                                                                      00649210
IEA793A NO DUMP DATA SETS AVAILABLE FOR DUMPID=015 BY JOB (YCICS2  ).   00649310
        USE THE DUMPDS COMMAND OR REPLY D TO DELETE THE DUMP            00649410
*/                                                                      00649510
         Call AddWTOR 'IEA793A *', '60', 'D'                            00649626
                                                                        00660010
         Call AddWTOR 'KAO08011 *', '0', 'N'                            00670026
                                                                        00680019
/*                                                                      00690028
 *08 IGD070D SMS COMMUNICATION ERROR, REPLY 'U' TO RETRY, 'C' TO CANCEL,00700028
   'S' TO SUSPEND, 'T' TO TERMINATE                                     00710028
*/                                                                      00720028
         Call AddWTOR 'IGD070D *', '30', 'U'                            00721028
         End                                                            00730026
                                                                        00740000
      When activity = 'ENABLE' Then Do                                  00750026
         "TRAP CHANGE("Src.TrapId"*) ENABLE"                            00760025
         End                                                            00770026
                                                                        00770104
      When activity = 'DISABLE' Then Do                                 00770226
         "TRAP CHANGE("Src.TrapId"*) DISABLE"                           00770325
         End                                                            00770426
                                                                        00770504
      When activity = 'STOP' Then Do                                    00771026
         "TRAP DEL("Src.TrapId"*)"                                      00772025
         End                                                            00773026
                                                                        00780000
      Otherwise                                                         00790026
         Call INFO "Exec" Src.Exec "does not support activity" activity 00800026
      End                                                               00810026
   End                                                                  00820026
                                                                        00830000
Return                                                                  00840026
                                                                        00840112
/* Returns an unique TRAP Identifier */                                 00842012
                                                                        00845113
AddWTOR:                                                                00845213
                                                                        00845313
   Parse Arg MsgText, Delay, Response                                   00845426
                                                                        00845513
   "TRAP ADD("TrapId()")",                                              00846013
              "WTO('## "MsgText"')",                                    00847018
              "SYSID("AOSYSID")",                                       00848013
              "ENABLE AOTRAP NOLOG NORETAIN",                           00849024
              "ACTION('EX "Src.Exec" ''"Delay Response"'' ')"           00849117
   Return                                                               00849226
                                                                        00849313
TrapId:                                                                 00849413
   Return Src.TrapId''right(value('id',id+1),8,'0')                     00849526
                                                                        00849613
                                                                        00850000
/*%INCLUDE AO$ERROR */                                                  00860000
                                                                        00870000
