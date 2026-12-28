/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021004
/*%Copyright All Rights Reserved.  */                                   00021100
/*%Copyright Version 01.19  2007.06.12   10:16:21.262893 */             00021218
                                                                        00021300
/*%INCLUDE AO$EXC */                                                    00021404
/*%INCLUDE AO$TRACE */                                                  00021506
/*%INCLUDE AO$ARG */                                                    00021604
                                                                        00021700
Parse Upper Var Arg arg1 arg2 .                                         00021812
                                                                        00021900
If arg2 = '.' Then arg2 = ''                                            00022012
activity = space(arg1 arg2)                                             00022112
                                                                        00022200
Call SYSVGET 'AOSYSID'                                                  00022312
                                                                        00022409
Call SYSVGET 'AOSYSID'                                                  00022516
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00022616
Call SHARVGET "SYSTEM","SYS."                                           00022716
                                                                        00022916
If AOTTYPE = 'WTO' Then Do                                              00023016
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00023616
                         Else Parse Var AOTEXT msgid .                  00023716
   Select                                                               00024716
      When msgid = 'IST127I' Then Call StopVtamAppl                     00025016
      Otherwise                                                         00025316
      End                                                               00025416
   End                                                                  00025716
                                                                        00025816
If AOTTYPE = 'CMD',                                                     00026016
 ! AOTTYPE = 'TOD' Then Do                                              00026116
   Select                                                               00026216
   /*%INCLUDE AO$HELP */                                                00026316
                                                                        00026416
      When activity = 'START' Then Do                                   00026516
         "OPER 'S NET,,,(LIST=&&SYSCLONE.)'"                            00026618
         End                                                            00026716
                                                                        00026816
      When activity = 'START SUCCESS' Then Do                           00026916
         call AOM$AOM 'START NET'                                       00027016
         End                                                            00027116
                                                                        00027216
      When activity = 'START FAILURE' Then Do                           00027316
         AOM.VTAM.AOSYSID.Status = 'FAILED'                             00027416
         RC = SHARVPUT("SYSTEM","AOM.VTAM.")                            00027516
         End                                                            00027616
                                                                        00027716
      When activity = 'STOP' Then Do                                    00027816
/*                                                                      00027916
         IST127I OAMBAA STILL ACTIVE - VTAM TERMINATION WAITING FOR     00028016
                                 JOB= AOMAA STEP= AOMAA                 00028116
*/                                                                      00028216
         "TRAP ADD("Src.TrapId"STOPIST127I)",                           00028316
          "WTO('## IST127I *')",                                        00028416
          "ACTION('EX "Src.Exec"')",                                    00028516
          "LOG",                                                        00028616
          "ENABLE"                                                      00028716
                                                                        00028816
   /*    "OPER 'V NET,INACT,ID=NC0DOS,I'"*/                             00028916
         "OPER 'Z NET,QUICK'"                                           00029016
         End                                                            00029116
                                                                        00029216
      When activity = 'STOP SUCCESS' Then Do                            00029316
         "TRAP DEL("Src.TrapId"STOP*)"                                  00029416
         AOM.VTAM.AOSYSID.Status = 'STOPPED'                            00029516
         RC = SHARVPUT("SYSTEM","AOM.VTAM.")                            00029616
         End                                                            00029716
                                                                        00029816
      When activity = 'STOP FAILURE' Then Do                            00029916
         "TRAP DEL("Src.TrapId"STOP*)"                                  00030016
         AOM.VTAM.AOSYSID.Status = 'FAILED'                             00030116
         RC = SHARVPUT("SYSTEM","AOM.VTAM.")                            00030216
         End                                                            00030316
                                                                        00030416
      Otherwise                                                         00030516
   /*%INCLUDE AO$EVENT */                                               00030616
      End                                                               00030716
   End                                                                  00030816
Return                                                                  00030916
                                                                        00031016
                                                                        00031116
StopVtamAppl: Procedure Expose AOTEXT AOSYSID Src.                      00031216
                                                                        00031316
/*                                                                      00031416
   IST127I OAMBAA STILL ACTIVE - VTAM TERMINATION WAITING FOR           00031516
                                 JOB= AOMAA STEP= AOMAA                 00031616
   IST804I CLOSE IN PROGRESS FOR OAMBAA OPENED BY AOMAA                 00032216
   IST400I TERMINATION IN PROGRESS FOR APPLID OAMBAA                    00032316
   IST805I VTAM CLOSE COMPLETE FOR OAMBAA                               00032416
*/                                                                      00032516
                                                                        00032616
   Parse Var AOTEXT msgid appl . 'JOB=' job 'STEP=' step                00032716
                                                                        00032816
   job=strip(job,'B')                                                   00032916
   step=strip(step,'B')                                                 00033016
                                                                        00033116
   "WAIT WTO('IEF404I" job " - ENDED *')",                              00033216
        "SECONDS(20)",                                                  00033416
        "AFTER('OPER ''P "job"."step"''')"                              00033516
                                                                        00033616
   RC=GLBVGET('AOCASE')                                                 00033716
   Select                                                               00033816
      When AOCASE=1 Then Nop                                            00033916
      When AOCASE=11 Then Do   /* time out */                           00034516
         "OPER 'C "job"."step"'"                                        00034616
         End                                                            00034716
      Otherwise Nop                                                     00034816
      End                                                               00034916
                                                                        00035116
   Return 0                                                             00036916
                                                                        00037016
                                                                        00037116
/*%INCLUDE AO$ERROR */                                                  00038009
                                                                        00040000
