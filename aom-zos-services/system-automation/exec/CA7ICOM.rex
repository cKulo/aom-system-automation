/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021006
/*%Copyright All Rights Reserved.  */                                   00021100
/*%Copyright Version 01.15  2006.01.31   23:57:57.356215 */             00021214
/*                                                                      00021311
<help>                                                                  00021411
   The Independent Communications Manager (ICOM) must run on each       00021511
   computer where CA-7 controlled jobs execute. ICOM communicates       00021611
   SMF information to CA-7 concerning jobs submitted by CA-7 as         00021711
   well as other commands that result from the execution of a           00021811
   CA-7 Trailer Step.  It is also used to submit jobs if the            00021911
   Submit data set option is used.                                      00022011
                                                                        00022111
   Should the CA-7 Central Control System become inactive, ICOM         00022211
   continues to record activity associated with CA-7 controlled         00022311
   jobs.  This allows processing of data to be resumed by CA-7          00022411
   when it is reactivated.                                              00022511
                                                                        00022613
   AOM EX CA7ICOM 'activity qualifier instance'                         00022713
                                                                        00022813
                   activity     requested activity                      00022913
                   qualifier    enter a dot(.) if not needed            00023013
                   instance     CA7 instance, valid:                    00023113
                                  CA71, or PROD                         00023213
                                  CA72, or TEST                         00023313
                                  CA7 (only for r3.3)                   00023413
                                                                        00023513
   Available Activities                                                 00023613
                                                                        00023713
     START                                                              00023813
     STOP                                                               00024013
                                                                        00024313
     mfg Kulovits/ITSOC                                                 00024413
                                                                        00024513
</help>                                                                 00024711
*/                                                                      00024811
                                                                        00024911
/*%INCLUDE AO$EXC */                                                    00025006
/*%INCLUDE AO$TRACE */                                                  00025108
/*%INCLUDE AO$ARG */                                                    00025206
                                                                        00025300
Parse Upper Var Arg arg1 arg2 arg3 .                                    00025412
                                                                        00025500
If arg2 = '.' Then arg2 = ''                                            00025611
activity = space(arg1 arg2)                                             00025711
                                                                        00025800
CA7I = RXCA7I(arg3)                                                     00025912
jobname = CA7I"ICOM"                                                    00026112
Src.Resource = jobname                                                  00026214
                                                                        00026304
Select                                                                  00026411
/*%INCLUDE AO$HELP */                                                   00026511
   When activity = 'START' Then Do                                      00026611
      "OPER 'S "jobname"'"                                              00026704
      End                                                               00026811
                                                                        00026903
   When activity = 'STOP' Then Do                                       00027011
      "OPER 'P "jobstep(jobname)"'"                                     00027104
      End                                                               00028011
                                                                        00028103
   Otherwise                                                            00028211
/*%INCLUDE AO$EVENT */                                                  00028310
   End                                                                  00028511
/*%INCLUDE AO$INFO */                                                   00028611
Return                                                                  00028711
                                                                        00028800
/*%INCLUDE AO$ERROR */                                                  00028906
                                                                        00029000
